
compile := cargo build --release

BUILD_CRATES := \
	initproc \
	shell2 \
	step1 \
	runtests\
	window_manager\
	shell\
	paint\
	editor\
	file_select\
	uitest\
	gui_simple\


build:
	@echo "Building apps"
	@$(foreach dir, $(BUILD_CRATES), (cd $(dir) && $(compile) && cd ..);)

all: build