PRJ_OS1000_MK_FILE	:= $(realpath $(lastword $(MAKEFILE_LIST)))
PRJ_OS1000_MK_DIR	:= $(shell dirname $(PRJ_OS1000_MK_FILE))

I_HDD00			:= $(HOME)/iHDD00
MK_RACCOON_DIR		:= $(I_HDD00)/08.PROJECT/mk-raccoon

OS_IN_1000_LINES_DIR	:= $(PRJ_OS1000_MK_DIR)/operating-system-in-1000-lines

EXTRAINCDIRS		+= $(OS_IN_1000_LINES_DIR)
VPATH			+= $(OS_IN_1000_LINES_DIR)

TARGET_ARCH		:= riscv32
CLANG_ARCH		:= $(TARGET_ARCH)-unknown-elf

CC			:= clang
CXX			:= clang++
OBJCOPY			:= llvm-objcopy
OBJDUMP			:= llvm-objdump
SIZE			:= llvm-size
STRIP			:= llvm-strip
NM			:= llvm-nm

CFLAGS			:= -Wextra
CFLAGS			+= --target=$(CLANG_ARCH)
CFLAGS			+= -fno-stack-protector
CFLAGS			+= -ffreestanding

LDFLAGS			:= -nostdlib
LDFLAGS			+= -fuse-ld=lld
