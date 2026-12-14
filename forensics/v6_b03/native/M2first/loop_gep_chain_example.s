	.text
	.file	"loop_gep_chain_example.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$88, %rsp
	.cfi_def_cfa_offset 96
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	addq	$128, %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 80(%rsp)                  # 4-byte Spill
	movl	%eax, 84(%rsp)                  # 4-byte Spill
	jge	.LBB0_6
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
                                        #     Child Loop BB0_4 Depth 2
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	80(%rsp), %ecx                  # 4-byte Reload
	movl	84(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	48(%rsp), %rax                  # 8-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movl	40(%rsp), %esi                  # 4-byte Reload
	movl	%ecx, %edx
	addl	$1, %edx
	addl	%ecx, %esi
	movslq	%edx, %rdx
	movl	%esi, (%rax,%rdx,4)
	addl	$2, %ecx
	addq	$64, %rax
	cmpl	$6, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jl	.LBB0_2
# %bb.3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	36(%rsp), %edx                  # 4-byte Reload
	movl	$4, %ecx
	movl	%edx, 16(%rsp)                  # 4-byte Spill
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	jmp	.LBB0_4
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	%ecx, %esi
	addl	$1, %esi
	movslq	%esi, %rsi
	addl	(%rax,%rsi,4), %edx
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	subl	$2, %ecx
	addq	$-64, %rax
	cmpl	$0, %ecx
	movl	%edx, 16(%rsp)                  # 4-byte Spill
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	jge	.LBB0_4
# %bb.5:                                # %while.end.5
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	60(%rsp), %edx                  # 4-byte Reload
	movl	40(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 80(%rsp)                  # 4-byte Spill
	movl	%eax, 84(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_6:                                # %while.end.1
	movl	84(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$88, %rsp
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
	.zero	256
	.size	spl.global.matrix, 256

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.matrix
