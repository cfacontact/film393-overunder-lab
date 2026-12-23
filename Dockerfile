FROM node:22-alpine
WORKDIR /app
COPY index.html guide.html version.txt ./
COPY sync-server ./sync-server
USER node
ENV PORT=8080
CMD ["node", "sync-server/server.js"]
