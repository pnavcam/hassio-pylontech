ARG BUILD_FROM=ghcr.io/home-assistant/base:latest
FROM $BUILD_FROM

ENV LANG C.UTF-8

RUN apk add --update --no-cache jq python3 py3-paho-mqtt

COPY run.sh monitor.py /

CMD ["/run.sh"]
