	.text
	.file	"constant_specialize_example.spl.ll"
	.globl	spl.fn.choose                   # -- Begin function spl.fn.choose
	.p2align	4, 0x90
	.type	spl.fn.choose,@function
spl.fn.choose:                          # @spl.fn.choose
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	cmpl	$1, %esi
	jne	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-8(%rsp), %eax                  # 4-byte Reload
	addl	$7, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	cmpl	$0, %eax
	jne	.LBB0_4
# %bb.3:                                # %if.then.2
	movl	-8(%rsp), %eax                  # 4-byte Reload
	subl	$7, %eax
	retq
.LBB0_4:                                # %if.end.3
	movl	-8(%rsp), %eax                  # 4-byte Reload
	retq
.Lfunc_end0:
	.size	spl.fn.choose, .Lfunc_end0-spl.fn.choose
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
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	movl	$1, %esi
	callq	spl.fn.choose@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	xorl	%esi, %esi
	callq	spl.fn.choose@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	4(%rsp), %esi                   # 4-byte Reload
	movl	%esi, %edi
	callq	spl.fn.choose@PLT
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
	.addrsig_sym spl.fn.choose
