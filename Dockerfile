FROM node:24

WORKDIR /app

COPY package*.json ./

RUN npm install

# Copy source code
COPY src ./src

# Deploy commands and start Nero
CMD ["sh", "-c", "node src/deploy-commands.js && node src/run.js"]