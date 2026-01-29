FROM minimal-base

# Common OS utilities.
RUN microdnf install -y ca-certificates \
    git \
    wget

# Common supporting build libraries:
RUN microdnf install -y automake \
    cargo \
    gcc \
    gettext \
    libffi-devel \
    libjpeg-turbo-devel \
    libtool \
    libxml2-devel \
    libxslt-devel \
    make \
    openssl-devel \
    rust \
    zlib-devel

# Clean up final image layer.
RUN microdnf clean all && \
    rm -rf /var/cache/yum; \