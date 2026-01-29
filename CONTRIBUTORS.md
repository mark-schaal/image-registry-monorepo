# Contributor Guidelines
## The Problem 

## The Approach
Many systems can be used for orchestrating cascading, multi-container builds (see Bazel). This repo is an opinionated approach. It focuses on uses a minimal, platform agnostic toolchain to deliver maximum portability. I believe when developers can easily mirror production systems locally, updates flow more rapidly.

Here, I'm using Docker Engine and BuildX to orchestrate cascading builds on a nightly cadence. I use image inheritance to drive dependency management across container variants. Base images chain to derived images, ensuring both performance and security updates automatically flow to downstream systems.

On macOS, I user Colima VM's for local development. If you're running on Windows, simply substitute Colima for WSL2 VMs. If you're running on Linux, run Docker Engine + BuildX natively. If you're deploying this into a production container-based CI/CD system, use the official Docker Engine (DinD) image. 

In all cases, the underlying approach remains intact. The only change is in the CI/CD platform definition.

## Key Motivations
The primary driver behind using Docker versus Kaniko, Podman, or directly interacting with `buildctl` is BuildX. 

BuildX exposes a powerful integration layer with BuildKit, significantly reducing complexity. The most notable features are:
- Directed acyclic graphs for build dependencies/inheritance,
- Remote caching optimization, and 
- Declarative build system configuration. 

Recreating these features in custom scripting is significant work. Both in terms of upfront engineering investment, and in on-going maintenance.

Docker Engine / BuildX are well documented, adopted and supported in the majority of CI/CD platforms. This solution strikes the best blend of being feature robust, performant, and highly portable.

## Getting Started

### Prerequisites
This guide assumes a container registry has already been provisioned and is accessible.

The quickest way to get started locally is by using Homebrew:
```bash
brew install docker docker-buildx docker-credential-helper colima

cat <<EOF > ~/.docker/config.json
{
        "auths": {},
        "credsStore": "osxkeychain",
        "currentContext": "colima",
        "cliPluginsExtraDirs": [
                "/opt/homebrew/lib/docker/cli-plugins"
        ]
}
EOF

brew services start colima
colima list
colima start --runtime docker --cpu 4 --memory 4 --disk 100

docker context use colima 
```

Installation steps can be verified by pulling and running an image locally:
```bash
docker pull alpine:latest
docker run -it --rm --entrypoint=sh alpine:latest
docker ps
```

### Enable BuildKit
Export the following OS variables to ensure BuildKit is used:
```bash
export DOCKER_BUILDKIT=1
export COMPOSE_DOCKER_CLI_BUILD=1
```

### Executing Builds
BuildX includes a `build` and `bake` command. 

`build` behaves largely the same as `docker build`, accepting inline CLI arguments:

```bash
docker buildx build . -f Dockerfile --tag someregistry.io/repo/foo:latest
```

`bake` allows for triggering multiple builds from a directed graph, defined in a top-level HCL file. Builds are defined as targets and joined to groups, which may be run concurrently. Images which "inherit" from other builds will trigger sequentially:

```bash
docker buildx bake ubi-baseline
```

See https://docs.docker.com/build/bake/introduction/ for more information on variables, funtions, and other built-ins with BuildX bake.

### Local Command Helpers
Production builds should be primarily driven from a remote CI/CD system. To help with local development and testing, this repo contains a Makefile that emulates remote workflows. Use the following commands to get started:

```bash
# Build all container image variants.
make build

# Build and test all container image variants.
make test
```
