# Build stage
FROM node:22-alpine AS builder

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./
COPY tsconfig.json ./
COPY packages/shared/package*.json packages/shared/tsconfig.json ./packages/shared/
COPY packages/server/package*.json packages/server/tsconfig.json ./packages/server/

# Copy install script and run
COPY install-packages.sh ./
RUN chmod +x install-packages.sh && ./install-packages.sh

# Copy source code
COPY packages/shared/src ./packages/shared/src
COPY packages/server/src ./packages/server/src

# Build TypeScript to JavaScript (ES5)
RUN npm run build

# Production stage
FROM node:22-alpine

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./
COPY packages/shared/package*.json ./packages/shared/
COPY packages/server/package*.json ./packages/server/

# Copy install script and run (production only)
COPY install-packages.sh ./
RUN chmod +x install-packages.sh && NODE_ENV=production ./install-packages.sh

# Copy built files from builder stage
COPY --from=builder /app/packages/shared/dist ./packages/shared/dist
COPY --from=builder /app/packages/server/dist ./packages/server/dist

# Expose port
EXPOSE 3000

# Set environment variables
ENV NODE_ENV=production
ENV PORT=3000
ENV HOST=0.0.0.0

# Start the server
CMD ["npm", "start"]
