	.text
	.file	"loop_fusion_perf.spl.ll"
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
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%cl
	movb	%cl, 31(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	imull	$3, %ecx, %esi
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movb	31(%rsp), %cl                   # 1-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jne	.LBB0_3
	jmp	.LBB0_4
.LBB0_3:                                # %while.body.2
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	imull	$5, %ecx, %esi
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_4:                                # %while.end.3
	movl	12(%rsp), %edi                  # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	addl	%eax, %edi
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
