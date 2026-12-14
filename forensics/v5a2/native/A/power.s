	.text
	.file	"power.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	24(%rsp), %edx                  # 4-byte Reload
	movl	%eax, %ecx
	xorl	%eax, %eax
	cmpl	%edx, %eax
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	28(%rsp), %edi                  # 4-byte Reload
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	addl	$1, %edi
	movl	%edi, 16(%rsp)                  # 4-byte Spill
	movl	$32, %esi
	callq	__spl_pow@PLT
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	%eax, %ecx
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movl	$17, %esi
	callq	__spl_pow@PLT
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %esi                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	%eax, %edi
	movl	20(%rsp), %eax                  # 4-byte Reload
	addl	%edi, %ecx
	addl	$1, %eax
	cmpl	%esi, %eax
	movl	%edx, 28(%rsp)                  # 4-byte Spill
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	32(%rsp), %edi                  # 4-byte Reload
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
	.addrsig_sym __spl_pow
