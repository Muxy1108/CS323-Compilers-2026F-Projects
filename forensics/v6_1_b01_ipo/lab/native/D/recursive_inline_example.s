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
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	read@PLT
	movl	%eax, %edi
	callq	spl.fn.recursive@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	$4, %edi
	callq	spl.fn.recursive@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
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
	.addrsig_sym spl.fn.recursive
