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
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	12(%rsp), %esi                  # 4-byte Reload
	movl	%eax, %edx
	addl	%esi, %edx
	imull	$3, %edx, %esi
	movl	%esi, %edx
	addl	20(%rsp), %edx
	addl	%esi, %edx
	addl	$7, %edx
	movl	%edx, 20(%rsp)
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	20(%rsp), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
