FROM alpine:latest
ADD https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip .
RUN unzip Xray-linux-64.zip && chmod +x xray
COPY config.json /etc/xray/config.json
CMD /xray -config /etc/xray/config.json
