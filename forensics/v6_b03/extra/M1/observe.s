	.text
	.file	"observe.ll"
	.globl	spl.fn.relay                    # -- Begin function spl.fn.relay
	.p2align	4, 0x90
	.type	spl.fn.relay,@function
spl.fn.relay:                           # @spl.fn.relay
	.cfi_startproc
# %bb.0:                                # %entry
	movq	%rdi, -24(%rsp)                 # 8-byte Spill
	movq	%rsi, -16(%rsp)                 # 8-byte Spill
	movl	%edx, -4(%rsp)                  # 4-byte Spill
	cmpl	$0, %edx
	jle	.LBB0_2
# %bb.1:                                # %if.then.0
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movq	-24(%rsp), %rdx                 # 8-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	addl	(%rdx), %ecx
	movl	%ecx, (%rax)
.LBB0_2:                                # %if.end.1
	movq	-24(%rsp), %rax                 # 8-byte Reload
	movl	(%rax), %eax
	retq
.Lfunc_end0:
	.size	spl.fn.relay, .Lfunc_end0-spl.fn.relay
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.recur                    # -- Begin function spl.fn.recur
	.p2align	4, 0x90
	.type	spl.fn.recur,@function
spl.fn.recur:                           # @spl.fn.recur
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %edi
	jne	.LBB1_2
# %bb.1:                                # %if.then.0
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	$88, (%rax)
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	(%rax), %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.LBB1_2:                                # %if.end.1
	.cfi_def_cfa_offset 16
	movl	4(%rsp), %edi                   # 4-byte Reload
	subl	$1, %edi
	callq	spl.fn.recur@PLT
	addl	$1, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	spl.fn.recur, .Lfunc_end1-spl.fn.recur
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
	movl	%eax, %edx
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	$5, (%rax)
	movq	spl.global.b@GOTPCREL(%rip), %rax
	movl	$11, (%rax)
	movq	spl.global.a@GOTPCREL(%rip), %rdi
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	callq	spl.fn.relay@PLT
	movl	%eax, %edi
	callq	write@PLT
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.b@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movl	4(%rsp), %edx                   # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movq	%rsi, %rdi
	callq	spl.fn.relay@PLT
	movl	%eax, %edi
	callq	write@PLT
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	spl.fn.recur@PLT
	movl	%eax, %edi
	callq	write@PLT
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	main0, .Lfunc_end2-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	2, 0x0
spl.global.a:
	.zero	16
	.size	spl.global.a, 16

	.type	spl.global.b,@object            # @spl.global.b
	.globl	spl.global.b
	.p2align	2, 0x0
spl.global.b:
	.zero	16
	.size	spl.global.b, 16

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.relay
	.addrsig_sym spl.fn.recur
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
