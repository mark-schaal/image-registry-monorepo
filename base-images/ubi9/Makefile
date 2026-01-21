CONTAINER_REGISTRY := "schaal.io"
CONTAINER_REPOSITORY := "base-images/ubi9"
CONTAINER_IMAGE := "ubi9"
CONTAINER_CONTEXT := "."
CONTAINER_MANIFEST := "./Dockerfile"
CONTAINER_OS := "linux"
CONTAINER_ARCH := "amd64"

UPSTREAM_REGISTRY := "registry.access.redhat.com"
UPSTREAM_DIGEST_MINIMAL := $$(skopeo inspect --override-os ${CONTAINER_OS} --override-arch ${CONTAINER_ARCH} docker://${UPSTREAM_REGISTRY}/ubi9-minimal:latest | jq -r .Digest)
UPSTREAM_DIGEST_MICRO := $$(skopeo inspect --override-os ${CONTAINER_OS} --override-arch ${CONTAINER_ARCH} docker://${UPSTREAM_REGISTRY}/ubi9/ubi-micro:latest | jq -r .Digest)

all: build-minimal build-micro

clean:
	docker image rm ${CONTAINER_REGISTRY}/${CONTAINER_REPOSITORY}/${CONTAINER_IMAGE}:minimal && \
	docker image rm ${CONTAINER_REGISTRY}/${CONTAINER_REPOSITORY}/${CONTAINER_IMAGE}:micro

build:
	docker build ${CONTAINER_CONTEXT} \
		-f ${CONTAINER_MANIFEST} \
		--build-arg UPSTREAM_REPOSITORY=${UPSTREAM_REPOSITORY} \
		--build-arg UPSTREAM_DIGEST=${UPSTREAM_DIGEST} \
		-t "${CONTAINER_REGISTRY}/${CONTAINER_REPOSITORY}/${CONTAINER_IMAGE}:${LOCAL_TAG}"

build-minimal:
	$(MAKE) build \
		UPSTREAM_REPOSITORY=ubi9-minimal \
		UPSTREAM_DIGEST=${UPSTREAM_DIGEST_MINIMAL} \
		LOCAL_TAG=minimal

build-micro:
	$(MAKE) build \
		UPSTREAM_REPOSITORY=ubi9/ubi-micro \
		UPSTREAM_DIGEST=${UPSTREAM_DIGEST_MICRO} \
		LOCAL_TAG=micro
