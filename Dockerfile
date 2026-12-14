FROM mcr.microsoft.com/playwright:v1.51.1-noble
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev
COPY server.js index.html performance.html tarsila.png ./
ENV NODE_ENV=production PORT=3030
EXPOSE 3030
CMD ["node","server.js"]
