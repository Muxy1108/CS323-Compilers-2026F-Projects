	.text
	.file	"call_chain_loop_example.spl.ll"
	.globl	spl.fn.leaf                     # -- Begin function spl.fn.leaf
	.p2align	4, 0x90
	.type	spl.fn.leaf,@function
spl.fn.leaf:                            # @spl.fn.leaf
	.cfi_startproc
# %bb.0:                                # %entry
	imull	$3, %edi, %eax
	addl	$1, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.leaf, .Lfunc_end0-spl.fn.leaf
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.middle                   # -- Begin function spl.fn.middle
	.p2align	4, 0x90
	.type	spl.fn.middle,@function
spl.fn.middle:                          # @spl.fn.middle
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -4(%rsp)                  # 4-byte Spill
	cmpl	$0, %edi
	jle	.LBB1_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %eax                  # 4-byte Reload
	imull	$3, %eax, %eax
	addl	$1, %eax
	retq
.LBB1_2:                                # %if.end.1
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	xorl	%eax, %eax
	subl	%ecx, %eax
	imull	$3, %eax, %eax
	addl	$1, %eax
	retq
.Lfunc_end1:
	.size	spl.fn.middle, .Lfunc_end1-spl.fn.middle
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB2_2
.LBB2_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	48(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB2_3
	jmp	.LBB2_10
.LBB2_2:                                # %while.end.1
	movl	52(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB2_3:                                # %partial.18
                                        #   in Loop: Header=BB2_1 Depth=1
	.cfi_def_cfa_offset 64
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$0, %eax
	jle	.LBB2_5
# %bb.4:                                # %inline.36
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	imull	$3, %eax, %eax
	addl	$1, %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jmp	.LBB2_6
.LBB2_5:                                # %inline.37
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	32(%rsp), %ecx                  # 4-byte Reload
	xorl	%eax, %eax
	subl	%ecx, %eax
	imull	$3, %eax, %eax
	addl	$1, %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
.LBB2_6:                                # %inline.38
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	addl	%edx, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	cmpl	$0, %eax
	jle	.LBB2_8
# %bb.7:                                # %inline.43
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	imull	$3, %eax, %eax
	addl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jmp	.LBB2_9
.LBB2_8:                                # %inline.44
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	36(%rsp), %ecx                  # 4-byte Reload
	xorl	%eax, %eax
	subl	%ecx, %eax
	imull	$3, %eax, %eax
	addl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
.LBB2_9:                                # %inline.45
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jmp	.LBB2_1
.LBB2_10:                               # %partial.19
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movl	40(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB2_2
# %bb.11:                               # %partial.20
	movl	32(%rsp), %eax                  # 4-byte Reload
	cmpl	$0, %eax
	jle	.LBB2_13
# %bb.12:                               # %inline.50
	movl	32(%rsp), %eax                  # 4-byte Reload
	imull	$3, %eax, %eax
	addl	$1, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jmp	.LBB2_14
.LBB2_13:                               # %inline.51
	movl	32(%rsp), %ecx                  # 4-byte Reload
	xorl	%eax, %eax
	subl	%ecx, %eax
	imull	$3, %eax, %eax
	addl	$1, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
.LBB2_14:                               # %inline.52
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jmp	.LBB2_2
.Lfunc_end2:
	.size	main0, .Lfunc_end2-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
