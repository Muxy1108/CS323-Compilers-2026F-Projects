	.text
	.file	"recursive_inline_example.spl.ll"
	.globl	spl.fn.recursive                # -- Begin function spl.fn.recursive
	.p2align	4, 0x90
	.type	spl.fn.recursive,@function
spl.fn.recursive:                       # @spl.fn.recursive
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %edi
	jne	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	$1, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.LBB0_2:                                # %if.end.1
	.cfi_def_cfa_offset 16
	movl	4(%rsp), %edi                   # 4-byte Reload
	subl	$1, %edi
	callq	spl.fn.recursive@PLT
	movl	%eax, %ecx
	movl	4(%rsp), %eax                   # 4-byte Reload
	addl	%ecx, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	spl.fn.recursive, .Lfunc_end0-spl.fn.recursive
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	$1, %eax
	cmpl	$0, %ecx
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	je	.LBB1_8
# %bb.1:                                # %inline.12
	movl	32(%rsp), %ecx                  # 4-byte Reload
	subl	$1, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	$1, %eax
	cmpl	$0, %ecx
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	je	.LBB1_7
# %bb.2:                                # %inline.21
	movl	24(%rsp), %ecx                  # 4-byte Reload
	subl	$1, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	$1, %eax
	cmpl	$0, %ecx
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	je	.LBB1_6
# %bb.3:                                # %inline.32
	movl	16(%rsp), %ecx                  # 4-byte Reload
	subl	$1, %ecx
	movl	%ecx, 8(%rsp)                   # 4-byte Spill
	movl	$1, %eax
	cmpl	$0, %ecx
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	je	.LBB1_5
# %bb.4:                                # %inline.43
	movl	8(%rsp), %edi                   # 4-byte Reload
	subl	$1, %edi
	callq	spl.fn.recursive@PLT
	movl	%eax, %ecx
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
.LBB1_5:                                # %inline.44
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
.LBB1_6:                                # %inline.33
	movl	24(%rsp), %eax                  # 4-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
.LBB1_7:                                # %inline.22
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
.LBB1_8:                                # %inline.13
	movl	36(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movl	$1, %edi
	callq	spl.fn.recursive@PLT
	movl	%eax, %edi
	addl	$2, %edi
	addl	$3, %edi
	addl	$4, %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.recursive.const.0        # -- Begin function spl.fn.recursive.const.0
	.p2align	4, 0x90
	.type	spl.fn.recursive.const.0,@function
spl.fn.recursive.const.0:               # @spl.fn.recursive.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	movl	$11, %eax
	retq
.Lfunc_end2:
	.size	spl.fn.recursive.const.0, .Lfunc_end2-spl.fn.recursive.const.0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.recursive
