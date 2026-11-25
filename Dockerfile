
# Use a specific Node.js version
FROM node:24-slim

# Set working directory
WORKDIR /app

# Copy dependency files first
COPY package*.json ./

# Install dependencies
RUN npm ci

# Copy remaining project files
COPY . .

# Build NestJS application
RUN npm run build

# Expose application port
EXPOSE 3000

# Start application
CMD ["npm", "run", "start:prod"]
