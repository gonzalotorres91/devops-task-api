FROM node:22-alpine AS dependencies

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci


FROM node:22-alpine AS runtime

WORKDIR /app

COPY --from=dependencies /app/node_modules ./node_modules

COPY package.json ./
COPY src ./src

EXPOSE 3000

CMD ["node", "src/server.js"]
