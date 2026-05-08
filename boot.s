	.set MB_MAGIC, 0x1BADB002
	.set MB_FLAGS, 0
	.set MB_CHECKSUM, -(MB_MAGIC + MB_FLAGS)

	.section .multiboot
	.align 4
	.long MB_MAGIC
	.long MB_FLAGS
	.long MB_CHECKSUM

	.section .text
	.global _start

_start:
	cli
	call kmain

	.hang:
	hlt
	jmp .hang


