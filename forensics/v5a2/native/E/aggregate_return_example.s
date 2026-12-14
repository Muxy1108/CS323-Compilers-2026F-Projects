	.text
	.file	"aggregate_return_example.spl.ll"
	.globl	spl.fn.makePair                 # -- Begin function spl.fn.makePair
	.p2align	4, 0x90
	.type	spl.fn.makePair,@function
spl.fn.makePair:                        # @spl.fn.makePair
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, %edx
	movq	spl.global.calls@GOTPCREL(%rip), %rax
	movl	(%rax), %ecx
	incl	%ecx
	movl	%ecx, (%rax)
	movl	%edx, %eax
	incl	%eax
	imull	%edx, %edx
	retq
.Lfunc_end0:
	.size	spl.fn.makePair, .Lfunc_end0-spl.fn.makePair
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.makeOuter                # -- Begin function spl.fn.makeOuter
	.p2align	4, 0x90
	.type	spl.fn.makeOuter,@function
spl.fn.makeOuter:                       # @spl.fn.makeOuter
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, %edx
	movq	spl.global.calls@GOTPCREL(%rip), %rax
	movl	(%rax), %ecx
	incl	%ecx
	movl	%ecx, (%rax)
	movl	%edx, %eax
	decl	%eax
	addl	$2, %edx
	retq
.Lfunc_end1:
	.size	spl.fn.makeOuter, .Lfunc_end1-spl.fn.makeOuter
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
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	movq	spl.global.calls@GOTPCREL(%rip), %rcx
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	movl	(%rcx), %edx
	incl	%edx
	movl	%edx, (%rcx)
	movl	%eax, %edi
	incl	%edi
	imull	%eax, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
                                        # kill: def $ecx killed $eax
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %ecx
	incl	%ecx
	movl	%ecx, (%rax)
	callq	write@PLT
	movq	8(%rsp), %rcx                   # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	(%rcx), %edx
	incl	%edx
	movl	%edx, (%rcx)
	movl	%eax, %edi
	decl	%edi
	addl	$2, %eax
	movq	spl.global.calls@GOTPCREL(%rip), %rcx
	movl	(%rcx), %edx
	addl	$1, %edx
	movq	spl.global.calls@GOTPCREL(%rip), %rcx
	movl	%edx, (%rcx)
	addl	%eax, %edi
	callq	write@PLT
	movq	spl.global.calls@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	main0, .Lfunc_end2-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.calls,@object        # @spl.global.calls
	.bss
	.globl	spl.global.calls
	.p2align	2, 0x0
spl.global.calls:
	.long	0                               # 0x0
	.size	spl.global.calls, 4

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.calls
