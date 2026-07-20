FROM node:20-alpine

RUN npm install --global serve@14.2.5

WORKDIR /app

COPY frontend/src ./frontend/src

ENV PORT=8080

EXPOSE 8080

CMD ["sh", "-c", "serve frontend/src --listen tcp://0.0.0.0:${PORT}"]
