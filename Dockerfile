FROM alpine:latest
RUN apk add --no-cache curl python3
RUN curl -L https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 -o /usr/local/bin/cloudflared && chmod +x /usr/local/bin/cloudflared
CMD sh -c "cloudflared tunnel --no-autoupdate run --token $TUNNEL_TOKEN & python3 -m http.server ${PORT:-10000}"
