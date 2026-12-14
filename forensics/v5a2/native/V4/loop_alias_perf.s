	.text
	.file	"loop_alias_perf.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, (%rsp)                    # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$5, 76(%rax)
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jge	.LBB0_2
# %bb.1:                                # %while.body.0
	movl	(%rsp), %eax                    # 4-byte Reload
	subl	$0, %eax
	imull	$5, %eax, %eax
	addl	$0, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
.LBB0_2:                                # %while.end.1
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.data,@object         # @spl.global.data
	.bss
	.globl	spl.global.data
	.p2align	4, 0x0
spl.global.data:
	.zero	128
	.size	spl.global.data, 128

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.data
