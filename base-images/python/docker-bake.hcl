group "python-builder-images" {
    targets = [ 
        "python-39-builder",
        "python-311-builder",
        "python-312-builder",
        "python-313-builder",
        "python-lts-builder"
    ]
}

group "python-tester" {
    targets = [ 
        "python-39-tester",
    ]
}

target "_python-builder" {
    inherits = [ "_common" ]
    dockerfile = "./base-images/python/python-builder.Dockerfile"
    contexts = {
        minimal-base = "target:ubi9-minimal"
    }
}

target "_python-tester" {
    dockerfile = "./base-images/python/python-tester.Dockerfile"
}

target "python-39-builder" {
    inherits = [ "_common" ]
    dockerfile = "./base-images/python/python-39-builder.Dockerfile"
    tags = [
        "${BASE_REGISTRY}/base-images/ubi9/python-3.9-builder:latest"
    ]
    contexts = {
        builder-base = "target:_python-builder"
    }
}

target "python-39-tester" {
    inherits = [ "_python-tester"]
    contexts = {
        testing-base = "target:python-39-builder"
    }
}

target "python-311-builder" {
    inherits = [ "_common" ]
    dockerfile = "./base-images/python/python-311-builder.Dockerfile"
    tags = [
        "${BASE_REGISTRY}/base-images/ubi9/python-3.11-builder:latest"
    ]
    contexts = {
        builder-base = "target:_python-builder"
    }
}

target "python-312-builder" {
    inherits = [ "_common" ]
    dockerfile = "./base-images/python/python-312-builder.Dockerfile"
    tags = [
        "${BASE_REGISTRY}/base-images/ubi9/python-3.12-builder:latest"
    ]
    contexts = {
        builder-base = "target:_python-builder"
    }
}

target "python-313-builder" {
    inherits = [ "_common" ]
    dockerfile = "./base-images/python/python-313-builder.Dockerfile"
    tags = [
        "${BASE_REGISTRY}/base-images/ubi9/python-3.13-builder:latest"
    ]
    contexts = {
        builder-base = "target:_python-builder"
    }
}

target "python-lts-builder" {
    inherits = [ "python-313-builder" ]
    tags = [
        "${BASE_REGISTRY}/base-images/ubi9/python-lts-builder:latest"
    ]
}