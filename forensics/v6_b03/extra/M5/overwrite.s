	.text
	.file	"overwrite.ll"
	.globl	spl.fn.test                     # -- Begin function spl.fn.test
	.p2align	4, 0x90
	.type	spl.fn.test,@function
spl.fn.test:                            # @spl.fn.test
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -20(%rsp)                 # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	movl	%edi, %ecx
	addl	$100, %ecx
	movl	%ecx, -4(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	%ecx, (%rax)
	cmpl	$0, %edi
	jne	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %eax                  # 4-byte Reload
	retq
.LBB0_2:                                # %if.end.1
	movl	-20(%rsp), %eax                 # 4-byte Reload
	cmpl	$1, %eax
	jne	.LBB0_4
# %bb.3:                                # %if.then.2
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	%ecx, 4(%rax)
.LBB0_4:                                # %if.end.3
	movl	-20(%rsp), %eax                 # 4-byte Reload
	movq	-16(%rsp), %rcx                 # 8-byte Reload
	movl	$0, (%rcx)
	cmpl	$1, %eax
	jle	.LBB0_6
# %bb.5:                                # %if.then.4
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movl	$30, (%rax)
.LBB0_6:                                # %if.end.5
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movl	(%rax), %eax
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	addl	4(%rcx), %eax
	retq
.Lfunc_end0:
	.size	spl.fn.test, .Lfunc_end0-spl.fn.test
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
	xorl	%edi, %edi
	callq	spl.fn.test@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	$1, %edi
	callq	spl.fn.test@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	$2, %edi
	callq	spl.fn.test@PLT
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
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	2, 0x0
spl.global.a:
	.zero	8
	.size	spl.global.a, 8

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym write
	.addrsig_sym spl.fn.test
	.addrsig_sym spl.global.a
