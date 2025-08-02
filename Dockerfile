FROM node:22-slim

WORKDIR /usr/src/app

COPY package.json ./

RUN npm config set registry https://registry.npmmirror.com/
RUN npm cache clean --force && npm install

RUN npm install -g pnpm

COPY . .

EXPOSE 3000

# Run the app
CMD ["pnpm", "run", "start:dev"]