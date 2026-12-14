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
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %edi
	jle	.LBB1_2
# %bb.1:                                # %if.then.0
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	spl.fn.leaf@PLT
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.LBB1_2:                                # %if.end.1
	.cfi_def_cfa_offset 16
	movl	4(%rsp), %eax                   # 4-byte Reload
	xorl	%edi, %edi
	subl	%eax, %edi
	callq	spl.fn.leaf@PLT
	popq	%rcx
	.cfi_def_cfa_offset 8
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
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB2_2
.LBB2_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	callq	spl.fn.middle@PLT
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	%eax, %esi
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB2_1
.LBB2_2:                                # %while.end.1
	movl	20(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	main0, .Lfunc_end2-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.leaf
	.addrsig_sym spl.fn.middle
