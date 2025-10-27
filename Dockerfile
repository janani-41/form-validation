FROM node:20-alpine

WORKDIR /app

# Add build dependencies for native modules
RUN apk add --no-cache python3 make g++

# Copy package files
COPY package*.json ./

# Print them (helps debugging)
RUN ls -al && cat package.json

# Install dependencies with verbose logging
RUN npm install --legacy-peer-deps --verbose

COPY . .

EXPOSE 3000

CMD ["npm", "start"]
