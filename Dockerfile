
FROM node:24-alpine

# Upgrade Alpine packages, since the node base image can lag behind Alpine's
# security fixes.
#
# The server needs only the node binary. Remove the package managers bundled
# with the base image (npm, npx, corepack, yarn), so they're not in the
# container and their bundled dependencies don't show up in vulnerability
# scans.
RUN apk upgrade --no-cache \
    && rm -rf /usr/local/lib/node_modules /opt/yarn-v* \
    /usr/local/bin/npm /usr/local/bin/npx /usr/local/bin/corepack \
    /usr/local/bin/yarn /usr/local/bin/yarnpkg

WORKDIR /app

COPY index.js .
COPY lipsum.txt .

# Run unprivileged. The node user comes with the base image; the app only
# reads its own (world-readable) files and listens on an unprivileged port.
USER node

EXPOSE 8080

CMD ["node", "index.js"]
