FROM node:18-slim
WORKDIR /app
ENV PORT=4000
ENV APP_VERSION=2.0
COPY package*.json ./
RUN npm install
COPY . .
EXPOSE 4000
CMD ["npm", "start"]
