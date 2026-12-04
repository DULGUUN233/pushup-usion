# Image for the Usions game server (g2/g3), built by .github/workflows/image.yml.
FROM node:22-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev && npm cache clean --force
COPY . .

ENV NODE_ENV=production PORT=8080
USER node
EXPOSE 8080
CMD ["node","server/index.js"]
