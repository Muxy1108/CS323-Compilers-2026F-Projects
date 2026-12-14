	.text
	.file	"micro_leaf.ll"
	.globl	spl.fn.score                    # -- Begin function spl.fn.score
	.p2align	4, 0x90
	.type	spl.fn.score,@function
spl.fn.score:                           # @spl.fn.score
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, %ecx
	shrl	$31, %ecx
	movl	%edi, %eax
	addl	%ecx, %eax
	andl	$-2, %eax
	subl	%eax, %edi
	cmpl	$0, %edi
	jne	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	$7, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	$2, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.score, .Lfunc_end0-spl.fn.score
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
	jge	.LBB1_4
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	%eax, (%rsp)                    # 4-byte Spill
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movl	%ecx, %edx
	shrl	$31, %edx
	movl	%ecx, %eax
	addl	%edx, %eax
	andl	$-2, %eax
	subl	%eax, %ecx
	movl	$7, %eax
	cmpl	$0, %ecx
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	je	.LBB1_3
# %bb.2:                                # %ipo.18.if.end.1
                                        #   in Loop: Header=BB1_1 Depth=1
	movl	$2, %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	jmp	.LBB1_3
.LBB1_3:                                # %ipo.18.return
                                        #   in Loop: Header=BB1_1 Depth=1
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	8(%rsp), %esi                   # 4-byte Reload
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB1_1
.LBB1_4:                                # %while.end.1
	movl	20(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
