	.text
	.file	"fixed_unroll.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	callq	read@PLT
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movl	48(%rsp), %esi                  # 4-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	movl	%esi, 8(%rsp)                   # 4-byte Spill
	movl	%esi, %edi
	shrl	$31, %edi
	movl	%esi, %eax
	addl	%edi, %eax
	andl	$-2, %eax
	movl	%esi, %edi
	subl	%eax, %edi
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movslq	%edi, %rdi
	shlq	$4, %rdi
	addq	%rdi, %rax
	addl	%esi, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movq	%rax, %rcx
	addq	$16, %rcx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%edx, 24(%rsp)                  # 4-byte Spill
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	movq	16(%rsp), %rsi                  # 8-byte Reload
	movl	12(%rsp), %edi                  # 4-byte Reload
	addl	%ecx, %edi
	movl	%edi, (%rax)
	addl	%edi, %edx
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rsi, %rax
	movl	%edx, 24(%rsp)                  # 4-byte Spill
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jne	.LBB0_2
# %bb.3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	40(%rsp), %edx                  # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movl	52(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	28(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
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
	.zero	32
	.size	spl.global.matrix, 32

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.matrix
