
FROM envoyproxy/envoy:v1.32.2

RUN apt-get update \
    && apt-get install -y --no-install-recommends gettext-base \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /etc/envoy

COPY --chown=envoy:envoy src/frontend-proxy/envoy.tmpl.yaml ./envoy.tmpl.yaml
COPY --chown=envoy:envoy src/frontend-proxy/entrypoint.sh ./entrypoint.sh

RUN chmod 0555 ./entrypoint.sh

ENV ENVOY_PORT=8080

EXPOSE 8080

USER envoy

ENTRYPOINT ["/etc/envoy/entrypoint.sh"]

