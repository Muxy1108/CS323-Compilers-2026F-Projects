	.text
	.file	"micro_fields.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	leaq	32(%rsp), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movl	$0, 32(%rsp)
	leaq	32(%rsp), %rax
	addq	$4, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movl	$1, 36(%rsp)
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	4(%rsp), %edx                   # 4-byte Reload
	movq	16(%rsp), %rsi                  # 8-byte Reload
	movq	8(%rsp), %rdi                   # 8-byte Reload
	movl	(%rdi), %r8d
	addl	$1, %r8d
	movl	%r8d, (%rdi)
	movl	(%rsi), %r8d
	addl	$2, %r8d
	movl	%r8d, (%rsi)
	addl	(%rdi), %eax
	addl	(%rsi), %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	28(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
