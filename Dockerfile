FROM node:22-alpine
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --no-audit --no-fund || npm install --omit=dev --no-audit --no-fund
COPY server.js preferred.js preferred-catalog.json ./
ARG UUID
ENV NODE_ENV=production PORT=3000 HOSTNAME=0.0.0.0 UUID=$UUID
EXPOSE 3000
CMD ["node", "server.js"]
