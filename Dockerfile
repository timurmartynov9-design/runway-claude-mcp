FROM node:20-alpine

WORKDIR /app

RUN apk add --no-cache git

RUN git clone https://github.com/runwayml/runway-api-mcp-server.git .

RUN npm install
RUN npm run build

EXPOSE 8000

CMD npx -y supergateway \
  --stdio "node /app/build/index.js" \
  --outputTransport streamableHttp \
  --port ${PORT:-8000}
