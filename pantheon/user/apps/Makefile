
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
	@echo "\e[49;34m\e[1m----------Build Apps-----------\e[0m"
	@$(foreach dir, $(BUILD_CRATES), (cd $(dir) && $(compile) && cd ..);)

all: build