# Stage 1: install only production dependencies
FROM node:18-alpine AS deps
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev

# Stage 2: create lean runtime image
FROM node:18-alpine AS runtime
WORKDIR /app

# Copy resolved production dependencies from the deps stage
COPY --from=deps /app/node_modules ./node_modules

# Copy application source (node_modules is excluded by .dockerignore)
COPY . .

# Expose the port the app runs on
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD node -e "require('http').get('http://localhost:3000', (r) => {if (r.statusCode !== 200) throw new Error(r.statusCode)})"

# Start the application
CMD ["node", "todoServer.js"]
