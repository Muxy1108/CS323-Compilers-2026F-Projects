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
	movl	%eax, -16396(%rbp)              # 4-byte Spill
	movq	%rsp, %rcx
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
	movl	$17, %edi
	callq	write@PLT
	movl	-16396(%rbp), %ecx              # 4-byte Reload
                                        # kill: def $edx killed $eax
	movq	-16392(%rbp), %rax              # 8-byte Reload
	movq	%rax, %rsp
	movq	%rsp, %rax
	movq	%rax, -16408(%rbp)              # 8-byte Spill
	movq	%rsp, %rax
	addq	$-16384, %rax                   # imm = 0xC000
	movq	%rax, %rsp
	movslq	%ecx, %rcx
	movl	$23, (%rax,%rcx,4)
	movl	$23, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	-16408(%rbp), %rax              # 8-byte Reload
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
