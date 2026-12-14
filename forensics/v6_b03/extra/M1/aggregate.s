	.text
	.file	"aggregate.ll"
	.globl	spl.fn.modify                   # -- Begin function spl.fn.modify
	.p2align	4, 0x90
	.type	spl.fn.modify,@function
spl.fn.modify:                          # @spl.fn.modify
	.cfi_startproc
# %bb.0:                                # %entry
	movq	%rdi, -16(%rsp)                 # 8-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	cmpl	$0, %esi
	jle	.LBB0_2
# %bb.1:                                # %if.then.0
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	addl	4(%rax), %ecx
	movl	%ecx, (%rax)
.LBB0_2:                                # %if.end.1
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movl	(%rax), %eax
	retq
.Lfunc_end0:
	.size	spl.fn.modify, .Lfunc_end0-spl.fn.modify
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
	movl	%eax, %esi
	movl	$10, 8(%rsp)
	leaq	12(%rsp), %rdi
	movl	$20, 12(%rsp)
	movl	$30, 16(%rsp)
	movl	16(%rsp), %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movl	8(%rsp), %eax
	movl	12(%rsp), %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	movl	8(%rsp), %ecx
	movslq	%esi, %rax
	movl	%ecx, 12(%rsp,%rax,4)
	callq	spl.fn.modify@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	12(%rsp), %edi
	callq	write@PLT
	movl	(%rsp), %edi                    # 4-byte Reload
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	movl	8(%rsp), %edi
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
	.addrsig_sym spl.fn.modify
