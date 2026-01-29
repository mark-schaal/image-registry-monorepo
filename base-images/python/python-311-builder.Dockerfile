FROM builder-base 

# Core Python build packages.
RUN microdnf install -y python3.11 \ 
    python3.11-devel \ 
    python3.11-pip \ 
    python3.11-wheel \
    python3.11-setuptools 

# Update OS symlinks.
RUN ln -s /usr/bin/python3.11 /usr/local/bin/python && \
    ln -s /usr/bin/pip3.11 /usr/local/bin/pip

# Clean up final image layer.
RUN microdnf clean all \
    && rm -rf /var/cache/yum;

# Set working directory outside of root.
WORKDIR /app