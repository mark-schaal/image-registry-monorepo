ARG UPSTREAM_REGISTRY="registry.access.redhat.com"
ARG UPSTREAM_REPOSITORY
ARG UPSTREAM_DIGEST

FROM ${UPSTREAM_REGISTRY}/${UPSTREAM_REPOSITORY}@${UPSTREAM_DIGEST}

# Minimal Image: enforce distro pin and install minimal deps.
RUN if microdnf -v >/dev/null 2>&1; then \
        microdnf distro-sync -y && \
        microdnf install -y procps-ng && \
        microdnf clean all && \
        rm -rf /var/cache/yum; \
    fi

# Default Image: upgrade all packages and install minimal deps.
RUN if dnf -v >/dev/null 2>&1; then \
        dnf update -y && \
        dnf install -y procps-ng && \
        dnf clean all && \
        rm -rf /var/cache/yum; \
    fi