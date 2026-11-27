# Use Node.js version 14 as the base image
FROM node:14

# Set the working directory inside the container
WORKDIR /app

# Copy application source code into the container
COPY . .

# Configure production environment and MongoDB service hostname
ENV NODE_ENV=production DB_HOST=item-db

# Install production dependencies and build application assets
RUN npm install --production --unsafe-perm && npm run build

# Expose application port
EXPOSE 8080

# Start the application
CMD ["npm", "start"]
