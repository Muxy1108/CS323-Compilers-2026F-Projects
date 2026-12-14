	.text
	.file	"reordered.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	jmp	.LBB0_2
.LBB0_1:                                # %second
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movl	%ecx, (%rax)
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.LBB0_2:                                # %first
	.cfi_def_cfa_offset 16
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movl	$7, (%rax)
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movl	(%rax), %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB0_1
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.x,@object            # @spl.global.x
	.bss
	.globl	spl.global.x
	.p2align	2, 0x0
spl.global.x:
	.long	0                               # 0x0
	.size	spl.global.x, 4

	.type	spl.global.y,@object            # @spl.global.y
	.globl	spl.global.y
	.p2align	2, 0x0
spl.global.y:
	.long	0                               # 0x0
	.size	spl.global.y, 4

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym write
	.addrsig_sym spl.global.x
	.addrsig_sym spl.global.y
