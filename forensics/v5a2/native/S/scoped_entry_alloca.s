	.text
	.file	"scoped_entry_alloca.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$48, %rsp
	callq	read@PLT
	movl	%eax, -4(%rbp)                  # 4-byte Spill
# %bb.1:                                # %scope.0
	movl	-4(%rbp), %eax                  # 4-byte Reload
	movq	%rsp, %rcx
	movq	%rcx, -32(%rbp)                 # 8-byte Spill
	movq	%rsp, %rcx
	addq	$-16384, %rcx                   # imm = 0xC000
	movq	%rcx, -24(%rbp)                 # 8-byte Spill
	movq	%rcx, %rsp
	movslq	%eax, %rsi
	shlq	$2, %rsi
	movq	%rcx, %rdx
	addq	%rsi, %rdx
	movq	%rdx, -16(%rbp)                 # 8-byte Spill
	movslq	%eax, %rdx
	movl	$17, (%rcx,%rdx,4)
	cmpl	$0, %eax
	jne	.LBB0_3
# %bb.2:                                # %if.then.1
	movq	-24(%rbp), %rax                 # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.LBB0_3:                                # %if.end.2
	.cfi_def_cfa %rbp, 16
	movq	-16(%rbp), %rax                 # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	movq	-32(%rbp), %rcx                 # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	-4(%rbp), %eax                  # 4-byte Reload
	movq	%rcx, %rsp
	movq	%rsp, %rcx
	movq	%rcx, -40(%rbp)                 # 8-byte Spill
	movq	%rsp, %rcx
	addq	$-16384, %rcx                   # imm = 0xC000
	movq	%rcx, %rsp
	movslq	%eax, %rdx
	movl	$23, (%rcx,%rdx,4)
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	-40(%rbp), %rax                 # 8-byte Reload
	movq	%rax, %rsp
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
