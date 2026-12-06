# STAGE 1: BUILD REACT APPLICATION

FROM node:22-alpine AS build

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build


# STAGE 2: SERVE APPLICATION USING NGINX

FROM nginx:alpine

COPY --from=build /app/dist /usr/share/nginx/html

# Copy Nginx config template (Nginx automatically replaces ${PORT} on startup)
COPY nginx.conf.template /etc/nginx/templates/default.conf.template

# Default to 8080 (Cloud Run's standard port)
ENV PORT=8080
EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
