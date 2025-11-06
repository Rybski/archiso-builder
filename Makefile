ISO_NAME := archlinux-custom-x86_64.iso
IMAGE_TAG := archiso-builder-iso-ready
OUTPUT_DIR := /iso_output
CURRENT_DIR := $(shell cmd /c cd)

all: run

.PHONY: build
build:
	@echo "--- Iso: $(IMAGE_TAG): Build: Started ---"
	podman build -f Dockerfile -t $(IMAGE_TAG) .
	@echo "--- Iso: $(IMAGE_TAG): Build: Completed ---"

.PHONY: run
run: build
	@echo "--- Iso: $(IMAGE_TAG): Generate: Started ---"
	@echo "path: $(CURRENT_DIR)"
	podman run --privileged \
		-v $(CURRENT_DIR):$(OUTPUT_DIR) \
		$(IMAGE_TAG)
	@echo "--- Iso: $(IMAGE_TAG): Generate: Completed ---"

.PHONY: clean
clean:
	@echo "--- ISO: $(IMAGE_TAG): Remove: Started ---"
	@rm -f $(ISO_NAME)
	@echo "--- ISO: $(IMAGE_TAG): Remove: Completed ---"
