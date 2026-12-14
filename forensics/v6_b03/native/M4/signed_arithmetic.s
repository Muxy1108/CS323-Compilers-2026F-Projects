	.text
	.file	"signed_arithmetic.spl.ll"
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
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movl	28(%rsp), %r8d                  # 4-byte Reload
	movl	20(%rsp), %esi                  # 4-byte Reload
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	imull	$37, %eax, %eax
	addl	%eax, %esi
	movl	%esi, 12(%rsp)                  # 4-byte Spill
	imull	$9, %esi, %edi
	addl	$11, %edi
	imull	$7, %esi, %eax
	subl	$5, %eax
	subl	%eax, %edi
	movslq	%esi, %rax
	movabsq	$2454267027, %r9                # imm = 0x92492493
	movq	%rax, %rdx
	imulq	%r9, %rdx
	sarq	$34, %rdx
	movl	%edx, %r9d
	movl	%esi, %edx
	sarl	$31, %edx
	subl	%edx, %r9d
	addl	%r9d, %ecx
	imulq	$780903145, %rax, %rax          # imm = 0x2E8BA2E9
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	subl	%edx, %eax
	imull	$11, %eax, %edx
	movl	%esi, %eax
	subl	%edx, %eax
	addl	%eax, %ecx
	movl	%esi, %eax
	cltd
	idivl	%r8d
	addl	%eax, %ecx
	movl	%esi, %eax
	cltd
	idivl	%r8d
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	%edx, %r8d
	movl	24(%rsp), %edx                  # 4-byte Reload
	addl	%r8d, %ecx
	imull	$5, %edi, %edi
	addl	%esi, %edi
	addl	%edi, %ecx
	shll	%esi
	subl	%esi, %ecx
	addl	$1, %eax
	cmpl	%edx, %eax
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
