# Static SPA served by nginx (unprivileged variant) — runs as a non-root user
# on port 8080, which is what the cluster's security policy requires. The
# Service in the deploy repo maps port 80 -> 8080.
FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

# Unprivileged variant: no root, listens on 8080. Same base as homesite.
FROM nginxinc/nginx-unprivileged:alpine
COPY --from=build /app/build /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -qO- http://localhost:8080/ >/dev/null 2>&1 || exit 1