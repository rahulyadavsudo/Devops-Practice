FROM node:24-alpine as builder
WORKDIR /app
COPY package*.jason ./
RUN npm ci
COPY . .
RUN npm build

FROM node:24-alpine as runner
WORKDIR /app
ENV NODE_ENV=production
COPY package*.json ./
RUN npm ci --only=production
COPY --from=builder /app/dist ./app
EXPOSE 3000
CMD ["node", "dist/main.js"]