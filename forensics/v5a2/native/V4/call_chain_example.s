	.text
	.file	"call_chain_example.spl.ll"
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
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	read@PLT
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %eax
	jle	.LBB2_2
# %bb.1:                                # %inline.11
	movl	4(%rsp), %eax                   # 4-byte Reload
	imull	$3, %eax, %eax
	addl	$1, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	jmp	.LBB2_3
.LBB2_2:                                # %inline.12
	movl	4(%rsp), %ecx                   # 4-byte Reload
	xorl	%eax, %eax
	subl	%ecx, %eax
	imull	$3, %eax, %eax
	addl	$1, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
.LBB2_3:                                # %inline.13
	movl	(%rsp), %edi                    # 4-byte Reload
	callq	write@PLT
	movl	$1, %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	main0, .Lfunc_end2-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.middle.const.0           # -- Begin function spl.fn.middle.const.0
	.p2align	4, 0x90
	.type	spl.fn.middle.const.0,@function
spl.fn.middle.const.0:                  # @spl.fn.middle.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	movl	$1, %eax
	retq
.Lfunc_end3:
	.size	spl.fn.middle.const.0, .Lfunc_end3-spl.fn.middle.const.0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.leaf.const.1             # -- Begin function spl.fn.leaf.const.1
	.p2align	4, 0x90
	.type	spl.fn.leaf.const.1,@function
spl.fn.leaf.const.1:                    # @spl.fn.leaf.const.1
	.cfi_startproc
# %bb.0:                                # %entry
	movl	$1, %eax
	retq
.Lfunc_end4:
	.size	spl.fn.leaf.const.1, .Lfunc_end4-spl.fn.leaf.const.1
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
