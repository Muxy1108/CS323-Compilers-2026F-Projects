	.text
	.file	"memory_partial_overlap.spl.ll"
	.globl	spl.fn.observe                  # -- Begin function spl.fn.observe
	.p2align	4, 0x90
	.type	spl.fn.observe,@function
spl.fn.observe:                         # @spl.fn.observe
	.cfi_startproc
# %bb.0:                                # %entry
	movslq	%edx, %rax
	movl	$7, 16(%rdi,%rax,4)
	movslq	%edx, %rax
	movl	(%rsi,%rax,4), %eax
	movslq	%edx, %rcx
	movl	$13, 16(%rdi,%rcx,4)
	imull	$100, %eax, %eax
	movslq	%edx, %rcx
	addl	(%rsi,%rcx,4), %eax
	retq
.Lfunc_end0:
	.size	spl.fn.observe, .Lfunc_end0-spl.fn.observe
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
	movl	%eax, %ecx
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movslq	%ecx, %rdx
	movl	$5, (%rax,%rdx,4)
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movslq	%ecx, %rdx
	movl	$7, 16(%rax,%rdx,4)
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movslq	%ecx, %rdx
	movl	(%rax,%rdx,4), %eax
	movq	spl.global.matrix@GOTPCREL(%rip), %rdx
	movslq	%ecx, %rsi
	movl	$13, 16(%rdx,%rsi,4)
	imull	$100, %eax, %edi
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	addl	(%rax,%rcx,4), %edi
	callq	write@PLT
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movslq	%ecx, %rdx
	movl	$7, 16(%rax,%rdx,4)
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movslq	%ecx, %rdx
	movl	16(%rax,%rdx,4), %eax
	movq	spl.global.matrix@GOTPCREL(%rip), %rdx
	movslq	%ecx, %rsi
	movl	$13, 16(%rdx,%rsi,4)
	imull	$100, %eax, %edi
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	addl	16(%rax,%rcx,4), %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.matrix,@object       # @spl.global.matrix
	.bss
	.globl	spl.global.matrix
	.p2align	4, 0x0
spl.global.matrix:
	.zero	32
	.size	spl.global.matrix, 32

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.matrix
