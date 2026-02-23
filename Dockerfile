# ---------- Stage 1: Build ----------
FROM node:18 AS build

WORKDIR /app

COPY package*.json ./
RUN npm install --production

COPY . .


# ---------- Stage 2: Runtime ----------
FROM node:18-alpine

WORKDIR /app

COPY --from=build /app /app

EXPOSE 3000

CMD ["node", "todoServer.js"]
