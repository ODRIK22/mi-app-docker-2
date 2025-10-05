FROM node:18-alpine

WORKDIR /app

# Copiar archivos de configuración
COPY package.json yarn.lock ./

# Instalar dependencias con npm (más confiable en Docker)
RUN npm install --production

# Copiar el resto de la aplicación
COPY . .

# Exponer el puerto
EXPOSE 3000

# Comando para iniciar
CMD ["npm", "start"]