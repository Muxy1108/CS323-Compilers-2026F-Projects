	.text
	.file	"signed_arithmetic.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
	callq	read@PLT
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	60(%rsp), %edx                  # 4-byte Reload
	movl	64(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movl	%edx, 40(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_3
	jmp	.LBB0_4
.LBB0_2:                                # %while.end.1
	movl	68(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %partial.66
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 80
	movl	56(%rsp), %edi                  # 4-byte Reload
	movl	48(%rsp), %esi                  # 4-byte Reload
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	imull	$37, %eax, %eax
	addl	%eax, %esi
	movl	%esi, 28(%rsp)                  # 4-byte Spill
	imull	$9, %esi, %r8d
	addl	$11, %r8d
	imull	$7, %esi, %eax
	subl	$5, %eax
	subl	%eax, %r8d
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
	idivl	%edi
	addl	%eax, %ecx
	movl	%esi, %eax
	cltd
	idivl	%edi
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	%edx, %r9d
	movl	44(%rsp), %edx                  # 4-byte Reload
	addl	%r9d, %ecx
	imull	$5, %r8d, %r8d
	addl	%esi, %r8d
	addl	%r8d, %ecx
	shll	%esi
	subl	%esi, %ecx
	imull	$37, %edx, %edx
	addl	%edx, %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	imull	$9, %eax, %esi
	addl	$11, %esi
	imull	$7, %eax, %edx
	subl	$5, %edx
	subl	%edx, %esi
	movslq	%eax, %rdx
	movabsq	$2454267027, %r9                # imm = 0x92492493
	movq	%rdx, %r8
	imulq	%r9, %r8
	sarq	$34, %r8
	movl	%r8d, %r9d
	movl	%eax, %r8d
	sarl	$31, %r8d
	subl	%r8d, %r9d
	addl	%r9d, %ecx
	imulq	$780903145, %rdx, %rdx          # imm = 0x2E8BA2E9
	sarq	$33, %rdx
                                        # kill: def $edx killed $edx killed $rdx
	subl	%r8d, %edx
	imull	$11, %edx, %r8d
	movl	%eax, %edx
	subl	%r8d, %edx
	addl	%edx, %ecx
	cltd
	idivl	%edi
	movl	%eax, %edx
	movl	32(%rsp), %eax                  # 4-byte Reload
	addl	%edx, %ecx
	cltd
	idivl	%edi
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	%edx, %edi
	movl	32(%rsp), %edx                  # 4-byte Reload
	addl	%edi, %ecx
	imull	$5, %esi, %esi
	addl	%edx, %esi
	addl	%esi, %ecx
	shll	%edx
	subl	%edx, %ecx
	addl	$1, %eax
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.67
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
# %bb.5:                                # %partial.68
	movl	56(%rsp), %esi                  # 4-byte Reload
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	36(%rsp), %edx                  # 4-byte Reload
	imull	$37, %edx, %edx
	addl	%edx, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	imull	$9, %ecx, %edx
	addl	$11, %edx
	imull	$7, %ecx, %edi
	subl	$5, %edi
	subl	%edi, %edx
	movl	%edx, 24(%rsp)                  # 4-byte Spill
	movslq	%ecx, %rdx
	movabsq	$2454267027, %r8                # imm = 0x92492493
	movq	%rdx, %rdi
	imulq	%r8, %rdi
	sarq	$34, %rdi
	movl	%edi, %r8d
	movl	%ecx, %edi
	sarl	$31, %edi
	subl	%edi, %r8d
	addl	%r8d, %eax
	imulq	$780903145, %rdx, %rdx          # imm = 0x2E8BA2E9
	sarq	$33, %rdx
                                        # kill: def $edx killed $edx killed $rdx
	subl	%edi, %edx
	imull	$11, %edx, %edi
	movl	%ecx, %edx
	subl	%edi, %edx
	addl	%edx, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	movl	%ecx, %eax
	cltd
	idivl	%esi
	movl	%eax, %edx
	movl	16(%rsp), %eax                  # 4-byte Reload
	addl	%edx, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	movl	%ecx, %eax
	cltd
	idivl	%esi
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	%edx, %esi
	movl	24(%rsp), %edx                  # 4-byte Reload
	addl	%esi, %eax
	imull	$5, %edx, %edx
	addl	%ecx, %edx
	addl	%edx, %eax
	shll	%ecx
	subl	%ecx, %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jmp	.LBB0_2
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
