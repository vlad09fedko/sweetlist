FROM node:24

WORKDIR /app

ENV NODE_ENV=development

# Install dependencies before copying the source to take advantage of Docker cache.
COPY package*.json ./
RUN npm ci

COPY . .

EXPOSE 5000

CMD ["npm", "run", "dev"]
