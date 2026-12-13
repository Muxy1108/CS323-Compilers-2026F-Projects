	.text
	.file	"final.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rsi
	movq	spl.global.matrix@GOTPCREL(%rip), %rdx
	addq	$64, %rdx
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	addq	$128, %rax
	addq	$4, %rsi
	movq	%rsi, 32(%rsp)                  # 8-byte Spill
	addq	$12, %rdx
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	addq	$20, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_3 Depth 2
	movl	28(%rsp), %edx                  # 4-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movl	64(%rsp), %eax                  # 4-byte Reload
	movl	%ecx, %edi
	addl	$4, %edi
	cmpl	%edx, %edi
	movl	%edx, %esi
	cmovll	%edi, %esi
	movl	%esi, 16(%rsp)                  # 4-byte Spill
	cmpl	%edx, %ecx
	movl	%eax, %edx
	movl	%edx, 68(%rsp)                  # 4-byte Spill
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_2:                                # %while.end.1
	movl	68(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %block.inner.75
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	.cfi_def_cfa_offset 80
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	24(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %edx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	jge	.LBB0_1
# %bb.4:                                # %block.body.76
                                        #   in Loop: Header=BB0_3 Depth=2
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movq	40(%rsp), %rdi                  # 8-byte Reload
	movq	32(%rsp), %rsi                  # 8-byte Reload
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
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jmp	.LBB0_3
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
