FROM node:latest

WORKDIR /tmp/build

COPY . .

RUN npm ci
RUN npm run build
RUN mv /tmp/build/build /app
RUN cp -r /tmp/build/node_modules /app
RUN cp -r /tmp/build/package*.json /app
RUN cp -r /tmp/build/prisma /app
RUN cp -r /tmp/build/prisma.config.ts /app
RUN rm -rf /tmp/build

USER node:node
WORKDIR /app

CMD ["/bin/sh", "-c", "npx prisma migrate deploy && node index.js"]