# 🧩 Етап 1: Збірка Vue-додатку
FROM node:20 AS build-stage
WORKDIR /app

# Копіюємо package.json і встановлюємо залежності
COPY package*.json ./
RUN npm install

# Копіюємо увесь вихідний код у контейнер
COPY . .

# Збираємо Vue-додаток
RUN npm run build


# 🧱 Етап 2: Сервер Nginx для продакшну
FROM nginx:stable-alpine AS production-stage

# Копіюємо власну конфігурацію nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Видаляємо стандартну сторінку Nginx
RUN rm -rf /usr/share/nginx/html/*

# Копіюємо збірку з першого етапу в Nginx
COPY --from=build-stage /app/dist /usr/share/nginx/html

# Відкриваємо порт 80
EXPOSE 80

# Запускаємо сервер Nginx
CMD ["nginx", "-g", "daemon off;"]
