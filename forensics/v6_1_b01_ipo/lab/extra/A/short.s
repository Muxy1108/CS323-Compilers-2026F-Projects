	.text
	.file	"short.ll"
	.globl	spl.fn.mark                     # -- Begin function spl.fn.mark
	.p2align	4, 0x90
	.type	spl.fn.mark,@function
spl.fn.mark:                            # @spl.fn.mark
	.cfi_startproc
# %bb.0:                                # %entry
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	(%rax), %ecx
	addl	$1, %ecx
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	%ecx, (%rax)
	cmpl	$3, %edi
	jge	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	$1, %eax
	retq
.LBB0_2:                                # %if.end.1
	xorl	%eax, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.mark, .Lfunc_end0-spl.fn.mark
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
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %eax
	jne	.LBB1_3
# %bb.1:                                # %logic.rhs.2
	xorl	%edi, %edi
	callq	spl.fn.mark@PLT
	cmpl	$0, %eax
	je	.LBB1_3
# %bb.2:                                # %if.then.0
	movl	$99, %edi
	callq	write@PLT
.LBB1_3:                                # %if.end.1
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$4, %eax
	je	.LBB1_5
# %bb.4:                                # %logic.rhs.5
	xorl	%edi, %edi
	callq	spl.fn.mark@PLT
	cmpl	$0, %eax
	je	.LBB1_6
.LBB1_5:                                # %if.then.3
	movl	$7, %edi
	callq	write@PLT
.LBB1_6:                                # %if.end.4
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$0, %eax
	jle	.LBB1_9
# %bb.7:                                # %logic.rhs.8
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	spl.fn.mark@PLT
	cmpl	$0, %eax
	je	.LBB1_9
# %bb.8:                                # %if.then.6
	movl	$8, %edi
	callq	write@PLT
.LBB1_9:                                # %if.end.7
	movq	spl.global.hits@GOTPCREL(%rip), %rax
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
	.type	spl.global.hits,@object         # @spl.global.hits
	.bss
	.globl	spl.global.hits
	.p2align	2, 0x0
spl.global.hits:
	.long	0                               # 0x0
	.size	spl.global.hits, 4

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.mark
	.addrsig_sym spl.global.hits
