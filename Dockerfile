# syntax=docker/dockerfile:1.7

# ─── Stage 1: Build ─────────────────────────────────────────────────────────
FROM node:22.23.5-alpine3.24 AS builder
WORKDIR /app

# Install dependencies first (layer-cached unless package.json changes)
COPY package*.json ./
COPY scripts/install-git-hooks.mjs ./scripts/install-git-hooks.mjs
RUN --mount=type=secret,id=npm_token,dst=/etc/secrets/npm_token,required=false \
  set -eu; \
  if [ -s /etc/secrets/npm_token ]; then \
    printf '@caffeinebounce:registry=https://npm.pkg.github.com/\n//npm.pkg.github.com/:_authToken=%s\n' "$(cat /etc/secrets/npm_token)" > .npmrc; \
  fi; \
  npm ci; \
  rm -f .npmrc

# Copy source and build
COPY . .

# Public site URL is baked in at build time; override with --build-arg for production
ARG NUXT_PUBLIC_SITE_URL=http://localhost:3000
ENV NUXT_PUBLIC_SITE_URL=${NUXT_PUBLIC_SITE_URL}

# PostHog — the @posthog/nuxt module is conditionally loaded at build time.
# Pass your project API key so the module is included in the production bundle.
# Hosting platforms can pass service variables as Docker build args when needed.
ARG POSTHOG_PUBLIC_KEY
ENV POSTHOG_PUBLIC_KEY=${POSTHOG_PUBLIC_KEY}
ARG POSTHOG_HOST
ENV POSTHOG_HOST=${POSTHOG_HOST}

RUN npm run build

# ─── Stage 2: Run ────────────────────────────────────────────────────────────
FROM node:22.23.5-alpine3.24 AS runner
WORKDIR /app

ENV NODE_ENV=production

# PostgreSQL client tools for database backup via /api/updates/backup
RUN apk add --no-cache postgresql16-client

RUN addgroup -S reqcore && adduser -S reqcore -G reqcore

# .output is fully self-contained (server, public assets)
COPY --chown=reqcore:reqcore --from=builder /app/.output ./.output

# Drizzle migrations are loaded at runtime via a relative path ("./server/database/migrations")
# They must live alongside .output so the path resolves correctly inside the container
COPY --chown=reqcore:reqcore --from=builder /app/server/database/migrations ./server/database/migrations

# CHANGELOG.md is read at runtime by /api/updates/changelog
COPY --chown=reqcore:reqcore --from=builder /app/CHANGELOG.md ./CHANGELOG.md

# Seed script support — copies node_modules, package.json, and server source
# so `docker compose exec app npm run db:seed` works inside the container
COPY --chown=reqcore:reqcore --from=builder /app/package.json ./package.json
COPY --chown=reqcore:reqcore --from=builder /app/drizzle.config.ts ./drizzle.config.ts
COPY --chown=reqcore:reqcore --from=builder /app/node_modules ./node_modules
COPY --chown=reqcore:reqcore --from=builder /app/server ./server

USER reqcore

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=60s --retries=3 CMD node -e "fetch('http://127.0.0.1:3000/api/readyz',{signal:AbortSignal.timeout(4000)}).then((r)=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"

CMD ["node", ".output/server/index.mjs"]
