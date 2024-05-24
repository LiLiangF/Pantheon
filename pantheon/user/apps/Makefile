
compile := cargo build --release

BUILD_CRATES := \
	initproc \


build:
	@echo "Building apps"
	@$(foreach dir, $(BUILD_CRATES), (cd $(dir) && $(compile) && cd ..);)

all: build