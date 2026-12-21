# Stage 1: 
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
COPY app.js ./

# Stage 2: 
FROM node:20-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production


COPY --from=builder /app/package*.json ./
COPY --from=builder /app/app.js ./

# Run 
USER node
EXPOSE 3000

CMD ["npm", "start"]
