# Use official Node.js 20 image
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package.json first (for better caching)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy all source code
COPY . .

# Expose port (we'll use 3000 later, but console app doesn't need it)
# Still good practice
EXPOSE 3000

# Run the app
CMD ["node", "main.js"]
