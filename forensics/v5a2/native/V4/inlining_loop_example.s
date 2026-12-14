	.text
	.file	"inlining_loop_example.spl.ll"
	.globl	spl.fn.extra                    # -- Begin function spl.fn.extra
	.p2align	4, 0x90
	.type	spl.fn.extra,@function
spl.fn.extra:                           # @spl.fn.extra
	.cfi_startproc
# %bb.0:                                # %entry
	imull	$3, %edi, %eax
	addl	$1, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.extra, .Lfunc_end0-spl.fn.extra
	.cfi_endproc
                                        # -- End function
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
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB1_3
	jmp	.LBB1_4
.LBB1_2:                                # %while.end.1
	movl	36(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB1_3:                                # %partial.18
                                        #   in Loop: Header=BB1_1 Depth=1
	.cfi_def_cfa_offset 48
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	imull	$3, %edx, %edx
	addl	$1, %edx
	addl	%edx, %eax
	imull	$3, %ecx, %edx
	addl	$1, %edx
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB1_1
.LBB1_4:                                # %partial.19
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
# %bb.5:                                # %partial.20
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	imull	$3, %ecx, %ecx
	addl	$1, %ecx
	addl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB1_2
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
