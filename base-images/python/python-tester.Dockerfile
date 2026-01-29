ARG HOME_DIR=/app

FROM testing-base

WORKDIR ${HOME_DIR}

RUN python -m venv . && source ./bin/activate

# Assert: venv and wheel build path.
RUN pip install --no-binary :all: pyyaml

# Assert: C-bindings and SSL library build path.
RUN pip install --no-binary cryptography cryptography

# Assert: compression library build path
RUN pip install --no-binary Pillow Pillow