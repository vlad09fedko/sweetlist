FROM node:24

WORKDIR /app

# Install dependencies before copying the source to take advantage of Docker cache.
COPY package*.json ./
RUN npm ci

COPY . .

EXPOSE 3000

CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]