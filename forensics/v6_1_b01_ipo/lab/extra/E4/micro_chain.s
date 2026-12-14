	.text
	.file	"micro_chain.ll"
	.globl	spl.fn.inner                    # -- Begin function spl.fn.inner
	.p2align	4, 0x90
	.type	spl.fn.inner,@function
spl.fn.inner:                           # @spl.fn.inner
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
	movl	$1, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	$3, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.inner, .Lfunc_end0-spl.fn.inner
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.outer                    # -- Begin function spl.fn.outer
	.p2align	4, 0x90
	.type	spl.fn.outer,@function
spl.fn.outer:                           # @spl.fn.outer
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -4(%rsp)                  # 4-byte Spill
	movl	%edi, %ecx
	sarl	$31, %ecx
	andl	$3, %ecx
	movl	%edi, %eax
	addl	%ecx, %eax
	andl	$-4, %eax
	subl	%eax, %edi
	cmpl	$0, %edi
	jne	.LBB1_4
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, %edx
	shrl	$31, %edx
	movl	%ecx, %eax
	addl	%edx, %eax
	andl	$-2, %eax
	subl	%eax, %ecx
	movl	$1, %eax
	cmpl	$0, %ecx
	movl	%eax, -8(%rsp)                  # 4-byte Spill
	je	.LBB1_3
# %bb.2:                                # %ipo.13.if.end.1
	movl	$3, %eax
	movl	%eax, -8(%rsp)                  # 4-byte Spill
	jmp	.LBB1_3
.LBB1_3:                                # %ipo.13.return
	movl	-8(%rsp), %eax                  # 4-byte Reload
	addl	$2, %eax
	retq
.LBB1_4:                                # %if.end.1
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, %edx
	shrl	$31, %edx
	movl	%ecx, %eax
	addl	%edx, %eax
	andl	$-2, %eax
	subl	%eax, %ecx
	movl	$1, %eax
	cmpl	$0, %ecx
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	je	.LBB1_6
# %bb.5:                                # %ipo.19.if.end.1
	movl	$3, %eax
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	jmp	.LBB1_6
.LBB1_6:                                # %ipo.19.return
	movl	-12(%rsp), %eax                 # 4-byte Reload
	retq
.Lfunc_end1:
	.size	spl.fn.outer, .Lfunc_end1-spl.fn.outer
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
	callq	spl.fn.outer@PLT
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
	.addrsig_sym spl.fn.outer
