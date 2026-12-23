# Stage 1: Build the Angular application
FROM node:24.23.0-alpine@sha256:c20202e30389495313c0525dea9595a486ff2b09dda6bdf40bf95706e2498a54 AS build

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

# Stage 2: Serve the application using "serve"
FROM node:24.23.0-alpine@sha256:c20202e30389495313c0525dea9595a486ff2b09dda6bdf40bf95706e2498a54

WORKDIR /app

RUN npm install -g --ignore-scripts serve@14.2.8

COPY --from=build /app/www /app

USER node

EXPOSE 3000

CMD ["serve", "-s", ".", "-l", "3000"]
