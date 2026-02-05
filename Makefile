SHELL := /bin/bash

all: build

check-buildx:
	@echo "Checking if BuildX dependency is installed..."; \
	if ! docker buildx version >/dev/null 2>&1; then \
		echo "BuildX could not be found. Exiting..."; \
		exit 1; \
	else \
		echo "BuildX dependency installed!"; \
	fi

build: check-buildx
	docker buildx bake \
	--metadata-file build-metadata.json \
	-f vars.hcl \
	-f ./base-images/ubi9/docker-bake.hcl;
