	.text
	.file	"inlining_example.spl.ll"
	.globl	spl.fn.extra                    # -- Begin function spl.fn.extra
	.p2align	4, 0x90
	.type	spl.fn.extra,@function
spl.fn.extra:                           # @spl.fn.extra
	.cfi_startproc
# %bb.0:                                # %entry
	imull	$3, %edi, %eax
	addl	$1, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.extra, .Lfunc_end0-spl.fn.extra
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.constant                 # -- Begin function spl.fn.constant
	.p2align	4, 0x90
	.type	spl.fn.constant,@function
spl.fn.constant:                        # @spl.fn.constant
	.cfi_startproc
# %bb.0:                                # %entry
	movl	$42, %eax
	retq
.Lfunc_end1:
	.size	spl.fn.constant, .Lfunc_end1-spl.fn.constant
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
	imull	$3, %edi, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	callq	spl.fn.extra@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	addl	%eax, %edi
	callq	write@PLT
	movl	$4, %edi
	callq	spl.fn.extra@PLT
	movl	%eax, %edi
	callq	write@PLT
	callq	spl.fn.constant@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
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
	.addrsig_sym spl.fn.extra
	.addrsig_sym spl.fn.constant
