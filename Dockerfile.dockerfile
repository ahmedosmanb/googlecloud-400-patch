FROM alpine:latest

# Install dependencies
RUN apk add --no-cache unzip wget curl && \
    mkdir -p /app /var/log/v2ray

# Download and install Xray (أحدث من V2Ray)
RUN wget -O /app/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && \
    unzip /app/xray.zip -d /app && \
    rm /app/xray.zip && \
    chmod +x /app/xray && \
    mv /app/xray /usr/local/bin/

# Create non-root user
RUN adduser -D -u 1000 xrayuser && \
    chown -R xrayuser:xrayuser /app /var/log/v2ray

WORKDIR /app
COPY config.json /app/

USER xrayuser

EXPOSE 443
ENTRYPOINT ["xray", "run", "-config", "/app/config.json"]