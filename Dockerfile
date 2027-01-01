# Stage 1: Build the Angular application
FROM node:24.24.0-alpine@sha256:deb5d6677935319519001805859a80efb24b45a7e9e291f574809f3b938eba6f AS build

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

# Stage 2: Serve the application using "serve"
FROM node:24.24.0-alpine@sha256:deb5d6677935319519001805859a80efb24b45a7e9e291f574809f3b938eba6f

WORKDIR /app

RUN npm install -g --ignore-scripts serve@14.2.8

COPY --from=build /app/www /app

USER node

EXPOSE 3000

CMD ["serve", "-s", ".", "-l", "3000"]
