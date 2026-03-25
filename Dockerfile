FROM ubuntu:22.04

RUN apt-get update && apt-get install -y curl unzip && \
    curl -L https://github.com/v2fly/v2ray-core/releases/latest/download/v2ray-linux-64.zip -o /tmp/v2ray.zip && \
    unzip /tmp/v2ray.zip -d /tmp/v2ray && \
    mv /tmp/v2ray/v2ray /usr/local/bin/v2ray && \
    chmod +x /usr/local/bin/v2ray && \
    rm -rf /tmp/v2ray*

COPY config.json /etc/v2ray/config.json

EXPOSE 8080

CMD ["v2ray", "run", "-config", "/etc/v2ray/config.json"]
