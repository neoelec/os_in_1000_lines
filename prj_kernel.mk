PRJ_KERNEL_MK_FILE	:= $(realpath $(lastword $(MAKEFILE_LIST)))
PRJ_KERNEL_MK_DIR	:= $(shell dirname $(PRJ_KERNEL_MK_FILE))

include $(PRJ_KERNEL_MK_DIR)/prj_os1000.mk

OS_IN_1000_LINES_DIR	:= $(PRJ_KERNEL_MK_DIR)/operating-system-in-1000-lines

TARGET			:= kernel
SHELL_OBJ		:= bin/shell.bin.o

CSRCS			:= $(TARGET).c
CSRCS			+= common.c

LDFLAGS			+= -Wl,-T$(OS_IN_1000_LINES_DIR)/kernel.ld
LDFLAGS			+= $(SHELL_OBJ)

include $(MK_RACCOON_DIR)/mk/base_cc.mk
include $(MK_RACCOON_DIR)/dbg/gdb.mk

all: $(OUTPUT)

$(OUTPUT): $(ELF_FILE)
	@$(COPY) $< $@
	@$(STRIP) $@
