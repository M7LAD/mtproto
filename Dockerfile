# Use a standard slim image (Debian-based), NOT Alpine, to avoid package bugs
FROM node:18-slim

# Install git safely
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

# Clone the MTProto repository
WORKDIR /app
RUN git clone https://github.com/MTProto/MTProtoProxy.git .

# Install dependencies
RUN npm install

# Fallback environment variables (Render Dashboard overrides these)
ENV PORT=10000
ENV SECRET="ee31fa6d0fbc8c1192e85a0c676f6f676c652e636f6d"

# Use an explicit Node command to pass the arguments perfectly
CMD ["node", "index.js", "--port", "$PORT", "--secret", "$SECRET"]
