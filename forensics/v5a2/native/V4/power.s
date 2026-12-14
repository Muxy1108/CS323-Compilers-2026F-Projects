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
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	%eax, %ecx
	xorl	%eax, %eax
	cmpl	%edx, %eax
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	movl	28(%rsp), %esi                  # 4-byte Reload
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movl	%esi, 8(%rsp)                   # 4-byte Spill
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_3
	jmp	.LBB0_4
.LBB0_2:                                # %while.end.1
	movl	36(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %partial.33
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 48
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	movl	%edx, %esi
	imull	%esi, %esi
	imull	%esi, %esi
	imull	%esi, %esi
	imull	%esi, %esi
	movl	%esi, %edi
	imull	%edi, %edi
	addl	%edi, %ecx
	imull	%edx, %esi
	addl	%esi, %ecx
	addl	$1, %edx
	movl	%edx, %esi
	imull	%esi, %esi
	imull	%esi, %esi
	imull	%esi, %esi
	imull	%esi, %esi
	movl	%esi, %edi
	imull	%edi, %edi
	addl	%edi, %ecx
	imull	%edx, %esi
	addl	%esi, %ecx
	addl	$1, %eax
	movl	%edx, 24(%rsp)                  # 4-byte Spill
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.34
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
# %bb.5:                                # %partial.35
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	movl	%edx, %ecx
	imull	%ecx, %ecx
	imull	%ecx, %ecx
	imull	%ecx, %ecx
	imull	%ecx, %ecx
	movl	%ecx, %esi
	imull	%esi, %esi
	addl	%esi, %eax
	imull	%edx, %ecx
	addl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB0_2
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
