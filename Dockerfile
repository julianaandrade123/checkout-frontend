# ---- 1) build: gera os arquivos estáticos do Vite ----
FROM node:22-alpine AS build
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

# ---- 2) runtime: nginx serve o site e repassa /api para os backends ----
FROM nginx:1.27-alpine

# A imagem do nginx aplica envsubst nos arquivos de /etc/nginx/templates
# e grava o resultado em /etc/nginx/conf.d/default.conf ao iniciar.
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY --from=build /app/dist /usr/share/nginx/html

# URLs dos serviços (sobrescreva com -e ou no docker-compose)
ENV CARRINHO_URL=http://host.docker.internal:8080 \
    PEDIDOS_URL=http://host.docker.internal:8008

EXPOSE 80
