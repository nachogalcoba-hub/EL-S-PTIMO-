FROM node:22-alpine
WORKDIR /app
COPY --chown=node:node . .
RUN mkdir /data && chown node:node /data
USER node
ENV PORT=3000 SONARIA_DB=/data/rooms.json
VOLUME ["/data"]
EXPOSE 3000
CMD ["node","server.cjs"]
