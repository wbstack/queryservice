ARG VERSION=wdqs0.3.165
FROM wikibase/wdqs:$VERSION
ARG VERSION

# Stopgap as upstream is non-root but our volume is root-owned (see T443565)
# hadolint ignore=DL3002
USER 0

ADD https://gitlab.wikimedia.org/api/v4/projects/2745/packages/maven/org/wikidata/query/rdf/service/0.3.167/service-0.3.167-dist.tar.gz /tmp/wdqs-dist.tar.gz
RUN rm -rf /wdqs/lib && \
    rm -f /wdqs/*.war && \
    tar -xzf /tmp/wdqs-dist.tar.gz -C /wdqs --strip-components=1 --no-same-owner --exclude='*/RWStore.properties' && \
    chown -R blazegraph:blazegraph /wdqs && \
    rm /tmp/wdqs-dist.tar.gz

LABEL org.opencontainers.image.source="https://github.com/wbstack/queryservice"

ENV USER_AGENT="Wikibase.Cloud Query Service (wdqs0.3.167); https://github.com/wbstack/queryservice"

COPY ./entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

CMD /wdqs/runBlazegraph.sh
