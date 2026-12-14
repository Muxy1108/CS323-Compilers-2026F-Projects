	.text
	.file	"stage5_example.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	callq	read@PLT
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	callq	read@PLT
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movl	$0, 20(%rsp)
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	%eax, (%rsp)                    # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_3
	jmp	.LBB0_4
.LBB0_2:                                # %while.end.1
	movl	20(%rsp), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %partial.48
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 32
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %esi                  # 4-byte Reload
	movl	(%rsp), %ecx                    # 4-byte Reload
	addl	%esi, %ecx
	imull	$3, %ecx, %edx
	movl	%edx, %ecx
	addl	20(%rsp), %ecx
	addl	%edx, %ecx
	addl	$7, %ecx
	movl	%eax, %edx
	addl	%esi, %edx
	imull	$3, %edx, %edx
	addl	%edx, %ecx
	addl	%edx, %ecx
	addl	$7, %ecx
	movl	%ecx, 20(%rsp)
	addl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.49
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_2
# %bb.5:                                # %partial.50
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	(%rsp), %eax                    # 4-byte Reload
	addl	%ecx, %eax
	imull	$3, %eax, %ecx
	movl	%ecx, %eax
	addl	20(%rsp), %eax
	addl	%ecx, %eax
	addl	$7, %eax
	movl	%eax, 20(%rsp)
	jmp	.LBB0_2
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
