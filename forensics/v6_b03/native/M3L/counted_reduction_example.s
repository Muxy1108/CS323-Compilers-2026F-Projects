	.text
	.file	"counted_reduction_example.spl.ll"
	.globl	spl.fn.reduce                   # -- Begin function spl.fn.reduce
	.p2align	4, 0x90
	.type	spl.fn.reduce,@function
spl.fn.reduce:                          # @spl.fn.reduce
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%esi, -16(%rsp)                 # 4-byte Spill
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	cmpl	%esi, %edi
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%edx, -4(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	movl	-8(%rsp), %ecx                  # 4-byte Reload
	movl	-16(%rsp), %edx                 # 4-byte Reload
	movl	-12(%rsp), %esi                 # 4-byte Reload
	subl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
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
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	12(%rsp), %edi                  # 4-byte Reload
	movl	16(%rsp), %esi                  # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	%eax, %ecx
	callq	spl.fn.reduce@PLT
	movl	%eax, %edi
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
	.addrsig_sym spl.fn.reduce
