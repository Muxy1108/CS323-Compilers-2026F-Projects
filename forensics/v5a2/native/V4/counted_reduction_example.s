	.text
	.file	"counted_reduction_example.spl.ll"
	.globl	spl.fn.reduce                   # -- Begin function spl.fn.reduce
	.p2align	4, 0x90
	.type	spl.fn.reduce,@function
spl.fn.reduce:                          # @spl.fn.reduce
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -24(%rsp)                 # 4-byte Spill
	movl	%esi, -20(%rsp)                 # 4-byte Spill
	movl	%edx, -16(%rsp)                 # 4-byte Spill
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	cmpl	%esi, %edi
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%edx, -4(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
# %bb.1:                                # %while.body.0
	movl	-20(%rsp), %ecx                 # 4-byte Reload
	movl	-16(%rsp), %eax                 # 4-byte Reload
	movl	-12(%rsp), %esi                 # 4-byte Reload
	movl	-24(%rsp), %edi                 # 4-byte Reload
	movl	%ecx, %edx
	subl	%edi, %edx
	imull	%esi, %edx
	subl	%edx, %eax
	addl	$0, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
.LBB0_2:                                # %while.end.1
	movl	-8(%rsp), %ecx                  # 4-byte Reload
	movl	-4(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.reduce, .Lfunc_end0-spl.fn.reduce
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
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	callq	read@PLT
	movl	%eax, (%rsp)                    # 4-byte Spill
	callq	read@PLT
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	callq	read@PLT
	movl	(%rsp), %edx                    # 4-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	%eax, %esi
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	%esi, 12(%rsp)                  # 4-byte Spill
	cmpl	%edx, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
# %bb.1:                                # %inline.22
	movl	(%rsp), %ecx                    # 4-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %esi                  # 4-byte Reload
	movl	4(%rsp), %edi                   # 4-byte Reload
	movl	%ecx, %edx
	subl	%edi, %edx
	imull	%esi, %edx
	subl	%edx, %eax
	addl	$0, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
.LBB1_2:                                # %inline.23
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	20(%rsp), %edi                  # 4-byte Reload
	addl	%eax, %edi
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
