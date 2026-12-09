
# Copyright The OpenTelemetry Authors
# SPDX-License-Identifier: Apache-2.0

FROM nginx:1.27.0-otel


# Install prerequisites and import official NGINX signing key
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        lsb-release \
        curl \
        gnupg2 \
        ca-certificates && \
    curl -fsSL https://nginx.org/keys/nginx_signing.key \
        | gpg --dearmor -o /usr/share/keyrings/nginx-archive-keyring.gpg && \
    rm -rf /var/lib/apt/lists/*

# Add official NGINX mainline repository
RUN echo "deb [signed-by=/usr/share/keyrings/nginx-archive-keyring.gpg] https://nginx.org/packages/mainline/debian $(lsb_release -cs) nginx" \
    > /etc/apt/sources.list.d/nginx.list

# Install OpenTelemetry NGINX module
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        nginx-module-otel && \
    rm -rf /var/lib/apt/lists/*


# Create static directory
RUN mkdir -p /static

# Copy static image assets
COPY src/image-provider/static/ /static/

# Copy NGINX configuration template
COPY src/image-provider/nginx.conf.template /nginx.conf.template

# Expose application port
EXPOSE 8081

# Graceful NGINX shutdown
STOPSIGNAL SIGQUIT

# Generate NGINX configuration and start server
CMD ["/bin/sh", "-c", "envsubst '$OTEL_COLLECTOR_HOST $IMAGE_PROVIDER_PORT $OTEL_COLLECTOR_PORT_GRPC $OTEL_SERVICE_NAME' < /nginx.conf.template > /etc/nginx/nginx.conf && cat /etc/nginx/nginx.conf && exec nginx -g 'daemon off;'"]

