	.text
	.file	"tail_recursion_example.spl.ll"
	.globl	spl.fn.sumTail                  # -- Begin function spl.fn.sumTail
	.p2align	4, 0x90
	.type	spl.fn.sumTail,@function
spl.fn.sumTail:                         # @spl.fn.sumTail
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%edi, (%rsp)                    # 4-byte Spill
	movl	%esi, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %edi
	jne	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	4(%rsp), %eax                   # 4-byte Reload
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.LBB0_2:                                # %if.end.1
	.cfi_def_cfa_offset 16
	movl	(%rsp), %eax                    # 4-byte Reload
	movl	4(%rsp), %esi                   # 4-byte Reload
	movl	%eax, %edi
	subl	$1, %edi
	addl	%eax, %esi
	callq	spl.fn.sumTail@PLT
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	spl.fn.sumTail, .Lfunc_end0-spl.fn.sumTail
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
	xorl	%esi, %esi
	callq	spl.fn.sumTail@PLT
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
	.addrsig_sym spl.fn.sumTail
