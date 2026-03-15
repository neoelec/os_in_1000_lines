KERNEL_ELF		:= bin/kernel.elf
SHELL_OBJ		:= bin/shell.elf.o

all: kernel shell

$(SHELL_OBJ):
	@$(MAKE) -f prj_shell.mk all

$(KERNEL_ELF): $(SHELL_OBJ)
	@$(MAKE) -f prj_kernel.mk all

shell: $(SHELL_OBJ)

kernel: $(KERNEL_ELF)

run: $(KERNEL_ELF)
	@$(MAKE) -f prj_qemu.mk run

debug: $(KERNEL_ELF)
	@$(MAKE) -f prj_qemu.mk debug

clean:
	@$(MAKE) -f prj_shell.mk clean
	@$(MAKE) -f prj_kernel.mk clean
	@$(MAKE) -f prj_qemu.mk clean
