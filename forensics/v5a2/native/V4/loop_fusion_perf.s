	.text
	.file	"loop_fusion_perf.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 8(%rsp)                   # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %edi                  # 4-byte Reload
	movl	8(%rsp), %esi                   # 4-byte Reload
	imull	$3, %edi, %edx
	addl	%edx, %ecx
	movl	%edi, %edx
	addl	$1, %edx
	imull	$5, %edi, %edi
	addl	%edi, %eax
	cmpl	%esi, %edx
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.3
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	addl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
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
