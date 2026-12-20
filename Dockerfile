# Use the official Node.js 16 image as the base image
FROM node:16

# Set the working directory inside the container
WORKDIR /app

# Copy package.json (and package-lock.json if present) first
# so Docker can cache the dependency install layer
COPY package*.json ./

# Install the project's dependencies
RUN npm install

# Copy the rest of the application files into the container
COPY . .

# Document that the app listens on port 3000
EXPOSE 3000

# Start the application when the container runs
CMD ["npm", "start"]