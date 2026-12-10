# Stage 1: Build React application
FROM node:22-alpine AS builder

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .

ARG VITE_APP_TMDB_V3_API_KEY
ARG VITE_APP_API_ENDPOINT_URL=https://api.themoviedb.org/3

ENV VITE_APP_TMDB_V3_API_KEY=${VITE_APP_TMDB_V3_API_KEY}
ENV VITE_APP_API_ENDPOINT_URL=${VITE_APP_API_ENDPOINT_URL}

RUN npm run build

# Stage 2: Production Nginx server
FROM nginxinc/nginx-unprivileged:stable-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 8080

USER 101

CMD ["nginx", "-g", "daemon off;"]
