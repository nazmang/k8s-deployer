FROM alpine:3.19

# Install base tools
RUN apk add --no-cache \
    curl \
    bash \
    git \
    kubectl \
    helm \
    kustomize \
    jq \
    yq \
    openssh-client \
    ca-certificates \
    docker-cli \
    docker-compose \
    gettext \
    make

# Set working directory
WORKDIR /workspace

ENTRYPOINT ["/bin/bash"]
