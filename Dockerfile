FROM node:18-alpine

# Install git to grab the proxy script
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

# Clone a Render-compatible Node.js MTProto implementation
WORKDIR /app
RUN git clone https://github.com/MTProto/MTProtoProxy.git .
RUN npm install

# Generate a fake TLS secret starting with 'ee' (required for HTTPS masking)
# This default secret maps to google.com camouflage 
ENV SECRET="ee00000000000000000000000000000000676f6f676c652e636f6d"

# Force the proxy to run on the port Render assigns dynamically
CMD node index.js --port $PORT --secret $SECRET
