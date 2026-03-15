PRJ_QEMU_MK_FILE	:= $(realpath $(lastword $(MAKEFILE_LIST)))
PRJ_QEMU_MK_DIR		:= $(shell dirname $(PRJ_QEMU_MK_FILE))

include $(PRJ_QEMU_MK_DIR)/prj_os1000.mk

TARGET			:= kernel

QEMU			:= qemu-system-$(TARGET_ARCH)

GDB_REMOTE_PORT		:= 2331
TRACE32_MODE		:= embedded

QEMUFLAGS		:= -machine virt
QEMUFLAGS		+= -bios default
QEMUFLAGS		+= -nographic
QEMUFLAGS		+= -serial mon:stdio
QEMUFLAGS		+= --no-reboot
QEMUFLAGS		+= -D qemu.log
#QEMUFLAGS		+= -d unimp,guest_errors,int,cpu_reset
QEMUFLAGS		+= -drive id=drive0,file=disk.tar,format=raw,if=none
QEMUFLAGS		+= -device virtio-blk-device,drive=drive0,bus=virtio-mmio-bus.0

DISK_TAR		:= $(PRJ_QEMU_MK_DIR)/disk.tar

include $(MK_RACCOON_DIR)/mk/base_cc.mk
include $(MK_RACCOON_DIR)/dbg/gdb.mk

$(DISK_TAR): $(OS_IN_1000_LINES_DIR)/disk
	@cd $<; tar cf $@ --format=ustar *.txt

run: $(OUTPUT) $(DISK_TAR)
	$(QEMU) $(QEMUFLAGS) -kernel $<

debug: $(OUTPUT) $(DISK_TAR)
	$(QEMU) -gdb tcp::$(GDB_REMOTE_PORT) -S $(QEMUFLAGS) -kernel $<

debug: trace32_cmm

clean:
	rm -f $(DISK_TAR)
	rm -f qemu.log

.PHONY: run debug
