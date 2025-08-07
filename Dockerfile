# Use official Node.js image
FROM node:20.11.1

# Set working directory
WORKDIR /app

# Copy essential files
COPY package*.json ./
COPY .env .
COPY index.html .
COPY vite.config.js .
# Copy source directories
COPY src/ ./src/

# Install dependencies
RUN npm install

# Expose and run
EXPOSE 5173
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0", "--port", "5173"]