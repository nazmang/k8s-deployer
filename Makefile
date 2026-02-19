.PHONY: help build push build-push buildx-push clean test

# Variables
IMAGE_NAME := nazman/k8s-deployer
VERSION ?= latest
DOCKERFILE := Dockerfile
PLATFORMS := linux/amd64,linux/arm64

# Default target
help:
	@echo "Available targets:"
	@echo "  build          - Build the Docker image locally"
	@echo "  push           - Push the Docker image to registry"
	@echo "  build-push     - Build and push the Docker image"
	@echo "  buildx-push    - Build multi-platform image and push (requires buildx)"
	@echo "  clean          - Remove local Docker image"
	@echo "  test           - Test the Docker image"
	@echo ""
	@echo "Variables:"
	@echo "  VERSION        - Image version/tag (default: latest)"
	@echo "  PLATFORMS      - Target platforms for buildx (default: linux/amd64,linux/arm64)"

# Build the Docker image locally
build:
	@echo "Building Docker image: $(IMAGE_NAME):$(VERSION)"
	docker build -t $(IMAGE_NAME):$(VERSION) -f $(DOCKERFILE) .
	@echo "Image built successfully: $(IMAGE_NAME):$(VERSION)"

# Push the Docker image to registry
push:
	@echo "Pushing Docker image: $(IMAGE_NAME):$(VERSION)"
	docker push $(IMAGE_NAME):$(VERSION)
	@echo "Image pushed successfully"

# Build and push in one step
build-push: build push

# Build multi-platform image using buildx and push
buildx-push:
	@echo "Building multi-platform image: $(IMAGE_NAME):$(VERSION)"
	@echo "Platforms: $(PLATFORMS)"
	docker buildx build \
		--platform $(PLATFORMS) \
		--tag $(IMAGE_NAME):$(VERSION) \
		--tag $(IMAGE_NAME):latest \
		--file $(DOCKERFILE) \
		--push \
		.
	@echo "Multi-platform image built and pushed successfully"

# Remove local Docker image
clean:
	@echo "Removing Docker image: $(IMAGE_NAME):$(VERSION)"
	-docker rmi $(IMAGE_NAME):$(VERSION) 2>/dev/null || true
	@echo "Cleanup completed"

# Test the Docker image
test:
	@echo "Testing Docker image: $(IMAGE_NAME):$(VERSION)"
	docker run --rm $(IMAGE_NAME):$(VERSION) kubectl version --client
	docker run --rm $(IMAGE_NAME):$(VERSION) helm version
	docker run --rm $(IMAGE_NAME):$(VERSION) kustomize version
	docker run --rm $(IMAGE_NAME):$(VERSION) jq --version
	docker run --rm $(IMAGE_NAME):$(VERSION) yq --version
	@echo "All tests passed"

