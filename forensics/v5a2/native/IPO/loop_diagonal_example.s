	.text
	.file	"loop_diagonal_example.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, %edx
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movslq	%edx, %rsi
	shlq	$4, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	xorl	%ecx, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movq	%rax, %rcx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movl	20(%rsp), %r8d                  # 4-byte Reload
	movq	8(%rsp), %rsi                   # 8-byte Reload
	movl	%r8d, %edi
	addl	$10, %edi
	movslq	%r8d, %rdx
	movl	%edi, (%rcx,%rdx,4)
	movl	%r8d, %edx
	addl	$1, %edx
	addl	$20, %r8d
	movslq	%edx, %rdi
	movl	%r8d, (%rax,%rdi,4)
	addq	$16, %rcx
	addq	$16, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 20(%rsp)                  # 4-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jne	.LBB0_1
.LBB0_2:                                # %while.end.1
	movq	(%rsp), %rax                    # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	20(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	40(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	44(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	24(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.matrix,@object       # @spl.global.matrix
	.bss
	.globl	spl.global.matrix
	.p2align	4, 0x0
spl.global.matrix:
	.zero	64
	.size	spl.global.matrix, 64

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.matrix
