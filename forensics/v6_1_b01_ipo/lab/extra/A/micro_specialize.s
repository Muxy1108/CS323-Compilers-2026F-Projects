	.text
	.file	"micro_specialize.ll"
	.globl	spl.fn.adjust                   # -- Begin function spl.fn.adjust
	.p2align	4, 0x90
	.type	spl.fn.adjust,@function
spl.fn.adjust:                          # @spl.fn.adjust
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	cmpl	$3, %esi
	jne	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	cmpl	$4, %eax
	jne	.LBB0_4
# %bb.3:                                # %if.then.2
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %edx
	sarl	$31, %edx
	andl	$3, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-4, %ecx
	subl	%ecx, %eax
	retq
.LBB0_4:                                # %if.end.3
	movl	-4(%rsp), %eax                  # 4-byte Reload
	cmpl	$5, %eax
	jne	.LBB0_6
# %bb.5:                                # %if.then.4
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %edx
	sarl	$31, %edx
	andl	$7, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-8, %ecx
	subl	%ecx, %eax
	retq
.LBB0_6:                                # %if.end.5
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %edx
	sarl	$31, %edx
	andl	$15, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-16, %ecx
	subl	%ecx, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.adjust, .Lfunc_end0-spl.fn.adjust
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
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	%eax, (%rsp)                    # 4-byte Spill
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	movl	$5, %esi
	callq	spl.fn.adjust@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	movl	%eax, %ecx
	movl	(%rsp), %eax                    # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	$3, %esi
	callq	spl.fn.adjust@PLT
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	%eax, %esi
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB1_1
.LBB1_2:                                # %while.end.1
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
	.addrsig_sym spl.fn.adjust
