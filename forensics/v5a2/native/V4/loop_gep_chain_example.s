	.text
	.file	"loop_gep_chain_example.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rsi
	movq	spl.global.matrix@GOTPCREL(%rip), %rdx
	addq	$64, %rdx
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	addq	$128, %rax
	addq	$4, %rsi
	movq	%rsi, 16(%rsp)                  # 8-byte Spill
	addq	$12, %rdx
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	addq	$20, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	48(%rsp), %edx                  # 4-byte Reload
	movl	%edx, (%rsp)                    # 4-byte Spill
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_3
	jmp	.LBB0_4
.LBB0_2:                                # %while.end.1
	movl	52(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %partial.75
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 64
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movq	32(%rsp), %r8                   # 8-byte Reload
	movq	24(%rsp), %rdi                  # 8-byte Reload
	movq	16(%rsp), %rsi                  # 8-byte Reload
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	4(%rsp), %r10d                  # 4-byte Reload
	movl	%r10d, %edx
	addl	$0, %edx
	movl	%r10d, %r9d
	addl	$2, %r9d
	addl	$4, %r10d
	addl	%r10d, %eax
	addl	%r9d, %eax
	addl	%edx, %eax
	movl	%ecx, %edx
	addl	$0, %edx
	movl	%edx, (%rsi)
	movl	%ecx, %esi
	addl	$2, %esi
	movl	%esi, (%rdi)
	movl	%ecx, %edi
	addl	$4, %edi
	movl	%edi, (%r8)
	addl	%edi, %eax
	addl	%esi, %eax
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.76
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
# %bb.5:                                # %partial.77
	movl	(%rsp), %eax                    # 4-byte Reload
	movq	32(%rsp), %rdi                  # 8-byte Reload
	movl	4(%rsp), %esi                   # 4-byte Reload
	movq	24(%rsp), %r8                   # 8-byte Reload
	movq	16(%rsp), %rdx                  # 8-byte Reload
	movl	%esi, %ecx
	addl	$0, %ecx
	movl	%ecx, (%rdx)
	movl	%esi, %edx
	addl	$2, %edx
	movl	%edx, (%r8)
	addl	$4, %esi
	movl	%esi, (%rdi)
	addl	%esi, %eax
	addl	%edx, %eax
	addl	%ecx, %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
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
	.zero	256
	.size	spl.global.matrix, 256

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.matrix
