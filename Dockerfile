
FROM node:24-alpine

WORKDIR /app

COPY index.js .
COPY lipsum.txt .

# Run unprivileged. The node user comes with the base image; the app only
# reads its own (world-readable) files and listens on an unprivileged port.
USER node

EXPOSE 8080

CMD ["node", "index.js"]
