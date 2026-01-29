variable "BASE_REGISTRY" {
    default = "registry.schaal.io"
}

variable "BASE_PLATFORMS" {
    default = [
        "linux/amd64",
    ]
}

variable "BASE_ATTESTATIONS" {
    default = [
        "type=provenance,mode=max",
        "type=sbom",
    ]
}

target "_common" {
    context = "."
    platforms  = BASE_PLATFORMS
    attest = BASE_ATTESTATIONS
}

group "default" {
    targets = [ "ubi9", "python-builder-images" ]
}

group "test" {
    targets = [ "python-tester" ]
}