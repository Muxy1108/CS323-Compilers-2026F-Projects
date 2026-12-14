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
	subq	$16416, %rsp                    # imm = 0x4020
	callq	read@PLT
	movl	%eax, -16404(%rbp)              # 4-byte Spill
	movq	%rsp, %rcx
	movq	%rcx, -16400(%rbp)              # 8-byte Spill
	leaq	-16384(%rbp), %rcx
	movslq	%eax, %rdx
	shlq	$2, %rdx
	addq	%rdx, %rcx
	movq	%rcx, -16392(%rbp)              # 8-byte Spill
	movslq	%eax, %rcx
	movl	$17, -16384(%rbp,%rcx,4)
	cmpl	$0, %eax
	jne	.LBB0_2
# %bb.1:                                # %if.then.1
	movl	-16384(%rbp), %edi
	callq	write@PLT
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.LBB0_2:                                # %if.end.2
	.cfi_def_cfa %rbp, 16
	movq	-16392(%rbp), %rax              # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	movq	-16400(%rbp), %rcx              # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	-16404(%rbp), %eax              # 4-byte Reload
	movq	%rcx, %rsp
	movq	%rsp, %rcx
	movq	%rcx, -16416(%rbp)              # 8-byte Spill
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
	movq	-16416(%rbp), %rax              # 8-byte Reload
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
