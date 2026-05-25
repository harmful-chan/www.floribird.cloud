FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="Flori Cloud Website"
LABEL org.opencontainers.image.description="Static landing page for Flori Cloud"
LABEL org.opencontainers.image.version="1.0.0"

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY src/ /usr/share/nginx/html/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD wget -qO- http://127.0.0.1/ >/dev/null || exit 1

CMD ["nginx", "-g", "daemon off;"]
