	.text
	.file	"fixed_unroll.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_3
	jmp	.LBB0_4
.LBB0_2:                                # %while.end.1
	movl	36(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	28(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %partial.88
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 48
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %r8d                  # 4-byte Reload
	movl	%r8d, %esi
	shrl	$31, %esi
	movl	%r8d, %edi
	addl	%esi, %edi
	andl	$-2, %edi
	movl	%r8d, %esi
	subl	%edi, %esi
	movq	spl.global.matrix@GOTPCREL(%rip), %rdi
	movslq	%esi, %rsi
	shlq	$4, %rsi
	addq	%rsi, %rdi
	movl	%edx, %esi
	addl	%r8d, %esi
	movl	%esi, %r8d
	addl	$0, %r8d
	movl	%r8d, (%rdi)
	addl	%r8d, %eax
	movl	%esi, %r8d
	addl	$1, %r8d
	movl	%r8d, 4(%rdi)
	addl	%r8d, %eax
	movl	%esi, %r8d
	addl	$2, %r8d
	movl	%r8d, 8(%rdi)
	addl	%r8d, %eax
	addl	$3, %esi
	movl	%esi, 12(%rdi)
	addl	%esi, %eax
	movl	%ecx, %edi
	shrl	$31, %edi
	movl	%ecx, %esi
	addl	%edi, %esi
	andl	$-2, %esi
	movl	%ecx, %edi
	subl	%esi, %edi
	movq	spl.global.matrix@GOTPCREL(%rip), %rsi
	movslq	%edi, %rdi
	shlq	$4, %rdi
	addq	%rdi, %rsi
	addl	%ecx, %edx
	movl	%edx, %edi
	addl	$0, %edi
	movl	%edi, (%rsi)
	addl	%edi, %eax
	movl	%edx, %edi
	addl	$1, %edi
	movl	%edi, 4(%rsi)
	addl	%edi, %eax
	movl	%edx, %edi
	addl	$2, %edi
	movl	%edi, 8(%rsi)
	addl	%edi, %eax
	addl	$3, %edx
	movl	%edx, 12(%rsi)
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.89
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
# %bb.5:                                # %partial.90
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %esi                  # 4-byte Reload
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	%esi, %edi
	shrl	$31, %edi
	movl	%esi, %edx
	addl	%edi, %edx
	andl	$-2, %edx
	movl	%esi, %edi
	subl	%edx, %edi
	movq	spl.global.matrix@GOTPCREL(%rip), %rdx
	movslq	%edi, %rdi
	shlq	$4, %rdi
	addq	%rdi, %rdx
	addl	%esi, %ecx
	movl	%ecx, %esi
	addl	$0, %esi
	movl	%esi, (%rdx)
	addl	%esi, %eax
	movl	%ecx, %esi
	addl	$1, %esi
	movl	%esi, 4(%rdx)
	addl	%esi, %eax
	movl	%ecx, %esi
	addl	$2, %esi
	movl	%esi, 8(%rdx)
	addl	%esi, %eax
	addl	$3, %ecx
	movl	%ecx, 12(%rdx)
	addl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB0_2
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
