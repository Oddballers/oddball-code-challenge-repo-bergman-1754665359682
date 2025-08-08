FROM node:18-alpine

WORKDIR /app

# TODO: Copy package.json first for better caching
COPY . .
RUN npm install

# TODO: Don't run as root user (security issue)
# TODO: Add health check

EXPOSE 3000
CMD ["npm", "start"]