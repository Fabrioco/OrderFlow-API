# ─── Stage 1: Build ───────────────────────────────────────────────
FROM node:20-alpine AS builder

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
RUN npx prisma generate
RUN npm run build

# ─── Stage 2: Production ──────────────────────────────────────────
FROM node:20-alpine AS production

# Usuário não-root (boa prática de segurança)
RUN addgroup -g 1001 -S nodejs && \
    adduser -S nestjs -u 1001 -G nodejs

WORKDIR /app

# Instala apenas dependências de produção
COPY package*.json ./
RUN npm ci --omit=dev && npm cache clean --force

# Copia o build e o client gerado do Prisma
COPY --from=builder --chown=nestjs:nodejs /app/dist ./dist
# desativa quando rodar `docker compose -f docker-compose.prod.yml up -d --build`
COPY --from=builder --chown=nestjs:nodejs /app/src/generated ./src/generated

USER nestjs

EXPOSE 3333

CMD ["node", "dist/src/main"]