# syntax=docker/dockerfile:1
FROM node:20-alpine AS base
WORKDIR /app

FROM base AS deps
COPY server/package.json server/package-lock.json* ./
RUN npm install --production

FROM base AS build
COPY server/package.json server/package-lock.json* ./
RUN npm install
COPY server ./
RUN npm run build

FROM base AS runtime
ENV NODE_ENV=production
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY --from=build /app/dist ./dist
COPY server/package.json ./package.json
COPY sql ./sql
CMD ["node", "dist/index.js"]
