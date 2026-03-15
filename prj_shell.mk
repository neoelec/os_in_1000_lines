PRJ_SHELL_MK_FILE	:= $(realpath $(lastword $(MAKEFILE_LIST)))
PRJ_SHELL_MK_DIR	:= $(shell dirname $(PRJ_SHELL_MK_FILE))

include $(PRJ_SHELL_MK_DIR)/prj_os1000.mk

TARGET			:= shell

CSRCS			:= $(TARGET).c
CSRCS			+= user.c
CSRCS			+= common.c

LDFLAGS			+= -Wl,-T$(OS_IN_1000_LINES_DIR)/user.ld

include $(MK_RACCOON_DIR)/mk/base_cc.mk

SHELL_BIN		:= $(ELF_FILE:.elf=.bin)
SHELL_OBJ		:= $(SHELL_BIN).o

all: $(SHELL_OBJ)

$(SHELL_BIN): $(ELF_FILE)
	@$(OBJCOPY) --set-section-flags .bss=alloc,contents -O binary \
		$< $@

$(SHELL_OBJ): $(SHELL_BIN)
	@cd $(BINDIR); \
		$(OBJCOPY) -Ibinary -Oelf32-littleriscv \
			`basename $<` `basename $@`
