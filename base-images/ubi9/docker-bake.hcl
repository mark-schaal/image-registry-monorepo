variable "UPSTREAM_REGISTRY" {
    default = "registry.access.redhat.com"
}

group "ubi9" {
  targets = ["ubi9", "ubi9-minimal", "ubi9-micro"]
}

target "ubi9" {
  inherits = ["_common"]
  dockerfile = "./base-images/ubi9/Dockerfile"
  args = {
    UPSTREAM_REPOSITORY = "ubi9/ubi"
    UPSTREAM_DIGEST = "sha256:c8df11b65b18fcf384d5b7fa53e2a92f381a2d9ad78b9de41dc6f2aa161a0e04"
  }
  tags = [
    "${BASE_REGISTRY}/base-images/ubi9/ubi9:latest"
  ]
}

target "ubi9-minimal" {
  inherits = ["_common"]
  dockerfile = "./base-images/ubi9/Dockerfile"
  args = {
    UPSTREAM_REPOSITORY = "ubi9-minimal"
    UPSTREAM_DIGEST = "sha256:bb08f2300cb8d12a7eb91dddf28ea63692b3ec99e7f0fa71a1b300f2756ea829"
  }
  tags = [
    "${BASE_REGISTRY}/base-images/ubi9/ubi9:minimal"
  ]
}

target "ubi9-micro" {
  inherits = ["_common"]
  dockerfile = "./base-images/ubi9/Dockerfile"
  args = {
    UPSTREAM_REPOSITORY = "ubi9/ubi-micro"
    UPSTREAM_DIGEST = "sha256:e07e42e9fa650458e8a94d6ff19542a965e5036a8bdce72946e23e888e60201b"
  }
  tags = [
    "${BASE_REGISTRY}/base-images/ubi9/ubi9:micro"
  ]
}
