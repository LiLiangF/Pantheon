
compile := cargo build --release

BUILD_CRATES := \
	initproc \
	shell \


build:
	@echo "Building apps"
	@$(foreach dir, $(BUILD_CRATES), (cd $(dir) && $(compile) && cd ..);)

all: build