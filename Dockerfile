# ---- build ----
# node-sass 4.13 (locked) needs Node <= 13
FROM node:12-bullseye AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --unsafe-perm

COPY . .
# URL of the API *as seen from the admin's browser*
ARG VUE_APP_BASE_API_URL=http://localhost:8000/api/
ENV VUE_APP_BASE_API_URL=$VUE_APP_BASE_API_URL
RUN npm run build

# ---- serve ----
FROM nginx:alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
