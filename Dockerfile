# Sử dụng một base image nhỏ gọn như Alpine
FROM alpine:latest

# Đặt biến môi trường cho phiên bản node_exporter cần tải
ENV NODE_EXPORTER_VERSION=1.6.1

# Tải xuống và cài đặt node_exporter
RUN apk add --no-cache curl && \
    curl -L "https://github.com/prometheus/node_exporter/releases/download/v${NODE_EXPORTER_VERSION}/node_exporter-${NODE_EXPORTER_VERSION}.linux-amd64.tar.gz" -o /tmp/node_exporter.tar.gz && \
    tar -xzf /tmp/node_exporter.tar.gz -C /tmp && \
    mv /tmp/node_exporter-${NODE_EXPORTER_VERSION}.linux-amd64/node_exporter /usr/local/bin/ && \
    rm -rf /tmp/*

# Mở cổng mặc định của node_exporter
EXPOSE 9100

# Cấu hình entrypoint để chạy node_exporter
ENTRYPOINT ["/usr/local/bin/node_exporter"]

