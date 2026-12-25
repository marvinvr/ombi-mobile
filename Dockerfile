# Stage 1: Build the Angular application
FROM node:26.15.1-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33 AS build

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

# Stage 2: Serve the application using "serve"
FROM node:26.15.1-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

WORKDIR /app

RUN npm install -g --ignore-scripts serve@14.2.8

COPY --from=build /app/www /app

USER node

EXPOSE 3000

CMD ["serve", "-s", ".", "-l", "3000"]
