FROM node:18-alpine

WORKDIR /app

# Habilitar Corepack para Yarn
RUN corepack enable

# Copiar archivos de configuración
COPY package.json yarn.lock .yarnrc.yml ./

# Instalar dependencias (comando correcto para Yarn 4.x)
RUN yarn install --immutable

# Copiar el resto de la aplicación
COPY . .

# Exponer el puerto
EXPOSE 3000

# Comando para iniciar
CMD ["yarn", "start"]