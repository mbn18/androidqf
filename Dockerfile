FROM alpine:3.23

ARG VERSION=1.8.1

RUN apk add --no-cache gcompat libgcc \
        && wget -O /usr/local/bin/androidqf \
        "https://github.com/mvt-project/androidqf/releases/download/v${VERSION}/androidqf_v${VERSION}_linux_amd64" \
        && chmod +x /usr/local/bin/androidqf

WORKDIR /acquisition

ENTRYPOINT ["androidqf"]
CMD ["-output", "/output"]