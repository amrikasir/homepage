FROM caddy:alpine

# Copy konfig Caddy dan file statis ke dalam image
COPY Caddyfile /etc/caddy/Caddyfile
COPY index.html /usr/share/caddy/index.html

EXPOSE 8081

CMD ["caddy", "run", "--config", "/etc/caddy/Caddyfile", "--adapter", "caddyfile"]
