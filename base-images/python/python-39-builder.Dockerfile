FROM builder-base 

# Core Python build packages.
RUN microdnf install -y python3 \ 
    python3-devel \ 
    python3-pip \ 
    python3-wheel

# Clean up final image layer.
RUN microdnf clean all && \
    rm -rf /var/cache/yum;

# Set working directory outside of root.
WORKDIR /app