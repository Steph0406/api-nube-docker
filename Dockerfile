# Imagen base ligera de Node.js
FROM node:20-alpine

# Carpeta de trabajo dentro del contenedor
WORKDIR /app

# Copiar dependencias e instalarlas
COPY package*.json ./
RUN npm ci --omit=dev

# Copiar el resto del código
COPY . .

# Puerto que usa la API
EXPOSE 3000

# Comando para iniciar
CMD ["npm", "start"]