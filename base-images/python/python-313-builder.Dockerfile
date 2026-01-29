FROM builder-base 

# Enable RPM for leading edge Python through CRB.
RUN rpm -ivh https://dl.fedoraproject.org/pub/epel/epel-release-latest-9.noarch.rpm

# Core Python development packages.
RUN microdnf install -y python3.13 \ 
    python3.13-devel \ 
    python3.13-pip \
    --enablerepo=ubi-9-codeready-builder-rpms

# Update OS symlinks.
RUN ln -s /usr/bin/python3.13 /usr/local/bin/python && \
    ln -s /usr/bin/pip3.13 /usr/local/bin/pip

# Optional Python build packages (Wheel removed in favor of venv).
RUN microdnf install -y python3.13-flit-core \
    python3.13-packaging \
    python3.13-pip-wheel \
    python3.13-setuptools \
    python3.13-setuptools-wheel \
    --enablerepo=ubi-9-codeready-builder-rpms

# Clean up final image layer.
RUN microdnf clean all \
    && rm -rf /var/cache/yum;

# Set working directory outside of root.
WORKDIR /app