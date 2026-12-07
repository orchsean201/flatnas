FROM qdnas/flatnas:1.2.5dev5
COPY data.json /app/server/data/data.json
RUN mkdir -p /app/server/data && chmod -R 777 /app/server/data
ENV HOST=0.0.0.0
ENV BASE_DIR=/app GIN_MODE=release TZ=Asia/Shanghai
