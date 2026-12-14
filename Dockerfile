FROM node:22-bookworm
WORKDIR /app
ENV PLAYWRIGHT_BROWSERS_PATH=/ms-playwright
COPY package.json ./
RUN npm install --omit=dev && npx playwright install --with-deps chromium
COPY . .
ENV HOST=0.0.0.0 PORT=3030 DATA_DIR=/data
RUN mkdir -p /data && chown -R node:node /data /app /ms-playwright
USER node
EXPOSE 3030
CMD ["npm","start"]
