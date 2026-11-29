# Peluk: server Node tanpa dependensi. Kode dikemas di bundle.b64 (tar.gz base64).
FROM node:20-alpine
WORKDIR /app
COPY bundle.b64 .
RUN base64 -d bundle.b64 | tar xz && rm bundle.b64
ENV NODE_ENV=production
EXPOSE 3000
CMD ["node", "server.js"]
