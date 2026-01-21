ARG UPSTREAM_REGISTRY="registry.access.redhat.com"
ARG UPSTREAM_REPOSITORY
ARG UPSTREAM_DIGEST

FROM ${UPSTREAM_REGISTRY}/${UPSTREAM_REPOSITORY}@${UPSTREAM_DIGEST}

# Handles security updates and installs minimal packages.
RUN if microdnf -v >/dev/null 2>&1 ; then \
        microdnf update -y; \
        microdnf install -y procps-ngl; \
        microdnf clean all; \
    fi