# Image Registry (Monorepository)
This repository addresses a common set of container  images. They serve as baselines for managing consistent performance and security configuration across all projects in an organzation or team. In summary, it provides:
1. Universal, security hardened base images for all other containers to inherit from (RedHat UBI).
2. Language-specific images, preinstalled with common dependencies and optimized for build/runtime isolation (Go, Node, Python, Java).
3. OS-specific hardened images for off-the-shelf software implementations (NGINX, HAProxy).
4. A declarative graph for continuously rebuilding and cascading changes for nightly vulnerability scanning/remediation.

With this approach:
- Development teams benefit from not needing to reinvent the wheel.
- Security teams benefit from controls being enforced across the organization.
- The business benefits from being able to rapidly adapt to emerging changes.

Everybody wins.

## Current Images

### Universal Base Images

#### UBI 9
| Version | Tag | Digest |
| ------- | --- | ------ |
| Full | `/base-images/ubi9/ubi9:latest` | `sha256:736a6cf5a042bdda1aab09a1a0d188ff1330d649d31491e729e89829b263caa1`|
| Minimal | `/base-images/ubi9/ubi9:minimal` | `sha256:e08ab9fad580ff9cfe462648ae7ad40e2f4b78624502d0e126ab8aa64a8d5682`|
| Micro | `/base-images/ubi9/ubi9:micro` | `sha256:f46c2f3e184b0bf380631f180d108a6f55704ae14f17dcaccec3e9a02392e627`|

### Builder Images

#### Golang
| Version | Tag | Digest |
| ------- | --- | ------ |
| 1.25 | `/base-images/ubi9/golang-1.25-builder` | (Coming Soon) |
| 1.24 | `/base-images/ubi9/golang-1.24-builder` | (Coming Soon) |


#### Java / JDK
| Version | Tag | Digest |
| ------- | --- | ------ |
| 11 | `/base-images/ubi9/jdk-11-builder` | (Coming Soon) |
| 17 | `/base-images/ubi9/jdk-17-builder` | (Coming Soon) |
| 21 | `/base-images/ubi9/jdk-21-builder` | (Coming Soon) |
| 25 | `/base-images/ubi9/jdk-25-builder` | (Coming Soon) |
| LTS | `/base-images/ubi9/jdk-lts-builder` | (Coming Soon) |

#### Node.JS
| Version | Tag | Digest |
| ------- | --- | ------ |
| 20 | `/base-images/ubi9/node-20-builder` | (Coming Soon) |
| 22 | `/base-images/ubi9/node-22-builder` | (Coming Soon) |
| 24 | `/base-images/ubi9/node-24-builder` | (Coming Soon) |
| 25 | `/base-images/ubi9/node-25-builder` | (Coming Soon) |
| LTS | `/base-images/ubi9/node-lts-builder` | (Coming Soon) |

#### Python
| Version | Tag | Digest |
| ------- | --- | ------ |
| 3.9 | `/base-images/ubi9/python-3.9-builder` |
| 3.10 | `/base-images/ubi9/python-3.10-builder` |
| 3.13 | `/base-images/ubi9/python-3.13-builder` |
| LTS | `/base-images/ubi9/python-lts-builder` |

### Runtime Images

#### Go
| Version | Tag | Digest |
| ------- | --- | ------ |
| 1.25 | `/base-images/ubi9/golang-1.25-runtime` | (Coming Soon) |
| 1.24 | `/base-images/ubi9/golang-1.24-runtime` | (Coming Soon) |

#### Java / JDK
| Version | Tag | Digest |
| ------- | --- | ------ |
| 11 | `/base-images/ubi9/jdk-11-runtime` | (Coming Soon) |
| 17 | `/base-images/ubi9/jdk-17-runtime` | (Coming Soon) |
| 21 | `/base-images/ubi9/jdk-21-runtime` | (Coming Soon) |
| 25 | `/base-images/ubi9/jdk-25-runtime` | (Coming Soon) |
| LTS | `/base-images/ubi9/jdk-lts-runtime` | (Coming Soon) |

#### Node.JS
| Version | Tag | Digest |
| ------- | --- | ------ |
| 20 | `/base-images/ubi9/node-20-runtime` | (Coming Soon) |
| 22 | `/base-images/ubi9/node-22-runtime` | (Coming Soon) |
| 24 | `/base-images/ubi9/node-24-runtime` | (Coming Soon) |
| 25 | `/base-images/ubi9/node-25-runtime` | (Coming Soon) |
| LTS | `/base-images/ubi9/node-lts-runtime` | (Coming Soon) |

#### Python
| Version | Tag | Digest |
| ------- | --- | ------ |
| 3.9 | `/base-images/ubi9/python-3.9-runtime` | (Coming Soon) |
| 3.10 | `/base-images/ubi9/python-3.10-runtime` | (Coming Soon) |
| 3.13 | `/base-images/ubi9/python-3.13-runtime` | (Coming Soon) |
| LTS | `/base-images/ubi9/python-lts-runtime` | (Coming Soon) |

### Software Images

#### NGINX
| Version | Tag | Digest |
| ------- | --- | ------ |
| R35 | /os-images/nginx | (Coming Soon) |

#### HAProxy
| Version | Tag | Digest |
| ------- | --- | ------ |
| 3.3 | /os-images/haproxy | (Coming Soon) |


## Contributing
See the [CONTRIBUTORS.md](CONTRIBUTORS.md) for understanding the system design, how to build this project locally, and how to add new features.
