# syntax=docker/dockerfile:1@sha256:572cebbc2b15e6f84c077742952674889cb63cd5e9b80abdffcbe587b6f19183

ARG PGVECTOR_IMAGE=1.0.0-pg19-bookworm
ARG PGVECTOR_DIGEST=sha256:986cfc0c9d6b25fd349053f44464ca2b0799593ceecadc47faf67c99059e8e61

ARG VECTORCHORD_IMAGE=pg18-v1.1.1
ARG VECTORCHORD_DIGEST=sha256:bdea43bed2a414e21bbf71767bf6f0739747ac480b267b51772dc214ac28dcb3

FROM tensorchord/vchord-scratch:${VECTORCHORD_IMAGE}@${VECTORCHORD_DIGEST} AS vectorchord

FROM pgvector/pgvector:${PGVECTOR_IMAGE}@${PGVECTOR_DIGEST}

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends pgbackrest; \
    rm -rf /var/lib/apt/lists/*

COPY --from=vectorchord / /
