FROM builder-base 

# Core Python build packages.
RUN microdnf install -y python3.12 \ 
    python3.12-devel \ 
    python3.12-pip 

# Update OS symlinks.
RUN ln -s /usr/bin/python3.12 /usr/local/bin/python && \
    ln -s /usr/bin/pip3.12 /usr/local/bin/pip

# Optional Python build packages (Wheel integrity).
RUN microdnf install -y python3.12-flit-core \
    python3.12-packaging \
    python3.12-pip-wheel \
    python3.12-setuptools \
    python3.12-setuptools-wheel \
    python3.12-wheel 

# Clean up final image layer.
RUN microdnf clean all \
    && rm -rf /var/cache/yum;

# Set working directory outside of root.
WORKDIR /app