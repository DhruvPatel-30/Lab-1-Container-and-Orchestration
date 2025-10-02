# Stage 1: Build
FROM node:18 AS builder
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Stage 2: Run
FROM node:18-slim
WORKDIR /app
EXPOSE 3000
COPY --from=builder /app/dist ./dist
CMD ["node", "dist/index.js"]
