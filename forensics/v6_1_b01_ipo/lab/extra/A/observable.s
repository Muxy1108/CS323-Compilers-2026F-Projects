	.text
	.file	"observable.ll"
	.globl	spl.fn.visitor                  # -- Begin function spl.fn.visitor
	.p2align	4, 0x90
	.type	spl.fn.visitor,@function
spl.fn.visitor:                         # @spl.fn.visitor
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%edi, (%rsp)                    # 4-byte Spill
	movq	spl.global.ticks@GOTPCREL(%rip), %rax
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.ticks@GOTPCREL(%rip), %rax
	movl	%ecx, (%rax)
	cmpl	$0, %edi
	jne	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	movl	$17, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.LBB0_2:                                # %if.end.1
	.cfi_def_cfa_offset 16
	movl	(%rsp), %eax                    # 4-byte Reload
	imull	$10, %eax, %edi
	callq	write@PLT
	callq	read@PLT
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	spl.fn.visitor, .Lfunc_end0-spl.fn.visitor
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	read@PLT
	movl	%eax, %edi
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	callq	spl.fn.visitor@PLT
	xorl	%edi, %edi
	callq	spl.fn.visitor@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	spl.fn.visitor@PLT
	movl	%eax, %edi
	callq	write@PLT
	movq	spl.global.ticks@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.ticks,@object        # @spl.global.ticks
	.bss
	.globl	spl.global.ticks
	.p2align	2, 0x0
spl.global.ticks:
	.long	0                               # 0x0
	.size	spl.global.ticks, 4

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.visitor
	.addrsig_sym spl.global.ticks
