#!/bin/sh
set -eu

REQUIRED_VARS="
ENVOY_PORT
OTEL_SERVICE_NAME
OTEL_COLLECTOR_HOST
OTEL_COLLECTOR_PORT_GRPC
OTEL_COLLECTOR_PORT_HTTP
FRONTEND_HOST
FRONTEND_PORT
IMAGE_PROVIDER_HOST
IMAGE_PROVIDER_PORT
"

SUBST_LIST=""

for var in $REQUIRED_VARS; do
    eval "val=\${$var:-}"

    if [ -z "$val" ]; then
        echo "missing required env var: $var" >&2
        exit 1
    fi

    SUBST_LIST="$SUBST_LIST \${$var}"
done

envsubst "$SUBST_LIST" \
    < /etc/envoy/envoy.tmpl.yaml \
    > /tmp/envoy.yaml

exec envoy -c /tmp/envoy.yaml

