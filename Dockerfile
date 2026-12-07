FROM qdnas/flatnas:1.2.5dev5
COPY data.json /app/server/data/data.json
COPY icons.tar.gz /tmp/icons.tar.gz
RUN mkdir -p /app/server/data && chmod -R 777 /app/server/data && tar -xzf /tmp/icons.tar.gz -C /app/server/public/icons/ && chmod -R a+rX /app/server/public/icons
ENV HOST=0.0.0.0
ENV BASE_DIR=/app GIN_MODE=release TZ=Asia/Shanghai
