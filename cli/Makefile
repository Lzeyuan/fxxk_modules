# 编译器设置
CXX ?= gcc
CXXFLAGS := -std=c++23

BUILD_DIR :=
HEADER_UNITS := print 


ifeq ($(CXX),clang++)
	CXXFLAGS += -stdlib=libc++ -Wno-experimental-header-units
	STD_MODULE_FLAG := -Wno-reserved-module-identifier --precompile
	STD_HEADER_UNIT_FLAG := -xc++-system-header --precompile
	BUILD_DIR := build/clang
# gcc 无法指定header unit输出目录
	PREBUILT_MODULE_PATH := gcm.cache/clang
	PREBUILT_PATH_FLAG := -fprebuilt-module-path=$(PREBUILT_MODULE_PATH)
	HEADER_UNIT_FILES := $(foreach hdr,$(HEADER_UNITS),-fmodule-file=$(PREBUILT_MODULE_PATH)/$(hdr).pcm)
else ifeq ($(CXX),g++)
	CXXFLAGS += -fmodules
	STD_MODULE_FLAG := -fsearch-include-path bits/std.cc
	STD_HEADER_UNIT_FLAG := -fmodules-ts -x c++-system-header
	BUILD_DIR := build/gcc
	PREBUILT_MODULE_PATH := gcm.cache/usr/include/c++/15
endif


GCC_BUILD_DIR := build/gcc

HELLO_STD := hello_std
HELLO_PRINT := hello_print


all: $(HELLO_STD) $(HELLO_PRINT)


STD_PCM := ${PREBUILT_MODULE_PATH}/std.pcm
PRINT_PCM := ${PREBUILT_MODULE_PATH}/print.pcm

# std
$(STD_PCM): /usr/share/libc++/v1/std.cppm
	@mkdir -p $(PREBUILT_MODULE_PATH)
	$(CXX) $(CXXFLAGS) $(STD_MODULE_FLAG) $< -o $@ 

# hello_std
$(HELLO_STD): hello_std.cpp $(STD_PCM)
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) $(PREBUILT_PATH_FLAG) $< -o $(BUILD_DIR)/$@

# print
$(PRINT_PCM):
	@mkdir -p $(PREBUILT_MODULE_PATH)
	$(CXX) $(CXXFLAGS) $(STD_HEADER_UNIT_FLAG) print -o $@ 

# hello_print
$(HELLO_PRINT): hello_print.cpp $(PRINT_PCM)
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) $(PREBUILT_PATH_FLAG) $(HEADER_UNIT_FILES) $< -o $(BUILD_DIR)/$@

clean:
	rm -rf $(CLANG_BUILD_DIR) $(GCC_BUILD_DIR) $(CLANG_PREBUILT_MODULE_PATH)

.PHONY: all clean