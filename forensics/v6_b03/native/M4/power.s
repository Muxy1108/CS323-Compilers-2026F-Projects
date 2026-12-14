	.text
	.file	"power.spl.ll"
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
	movl	8(%rsp), %edx                   # 4-byte Reload
	movl	%eax, %ecx
	xorl	%eax, %eax
	cmpl	%edx, %eax
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	8(%rsp), %esi                   # 4-byte Reload
	addl	$1, %edx
	movl	%edx, %edi
	imull	%edi, %edi
	imull	%edi, %edi
	imull	%edi, %edi
	imull	%edi, %edi
	movl	%edi, %r8d
	imull	%r8d, %r8d
	addl	%r8d, %ecx
	imull	%edx, %edi
	addl	%edi, %ecx
	addl	$1, %eax
	cmpl	%esi, %eax
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	16(%rsp), %edi                  # 4-byte Reload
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
