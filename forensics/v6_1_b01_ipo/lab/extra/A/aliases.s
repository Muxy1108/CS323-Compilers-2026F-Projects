	.text
	.file	"aliases.ll"
	.globl	spl.fn.touch                    # -- Begin function spl.fn.touch
	.p2align	4, 0x90
	.type	spl.fn.touch,@function
spl.fn.touch:                           # @spl.fn.touch
	.cfi_startproc
# %bb.0:                                # %entry
	movq	%rdi, -24(%rsp)                 # 8-byte Spill
	movq	%rsi, -16(%rsp)                 # 8-byte Spill
	movl	%edx, -4(%rsp)                  # 4-byte Spill
	cmpl	$0, %edx
	jle	.LBB0_2
# %bb.1:                                # %if.then.0
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movl	-4(%rsp), %edx                  # 4-byte Reload
	addl	(%rax), %edx
	movl	%edx, (%rcx)
	movl	(%rax), %eax
	retq
.LBB0_2:                                # %if.end.1
	movq	-24(%rsp), %rax                 # 8-byte Reload
	movq	-16(%rsp), %rcx                 # 8-byte Reload
	movl	-4(%rsp), %esi                  # 4-byte Reload
	movl	(%rax), %edx
	subl	%esi, %edx
	movl	%edx, (%rcx)
	movl	(%rax), %eax
	retq
.Lfunc_end0:
	.size	spl.fn.touch, .Lfunc_end0-spl.fn.touch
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
	movl	%edx, (%rsp)                    # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	$2, (%rax)
	movq	spl.global.b@GOTPCREL(%rip), %rax
	movl	$10, (%rax)
	movq	spl.global.a@GOTPCREL(%rip), %rdi
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	callq	spl.fn.touch@PLT
	movl	%eax, %edi
	callq	write@PLT
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movl	(%rsp), %edx                    # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movq	%rsi, %rdi
	callq	spl.fn.touch@PLT
	movl	%eax, %edi
	callq	write@PLT
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	(%rsp), %eax                    # 4-byte Reload
	xorl	%edx, %edx
	subl	%eax, %edx
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rdi
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	callq	spl.fn.touch@PLT
	movl	%eax, %edi
	callq	write@PLT
	movq	spl.global.b@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movl	4(%rsp), %edx                   # 4-byte Reload
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	movq	%rsi, %rdi
	callq	spl.fn.touch@PLT
	movl	%eax, %edi
	callq	write@PLT
	movq	spl.global.b@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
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

	.type	spl.global.b,@object            # @spl.global.b
	.globl	spl.global.b
	.p2align	2, 0x0
spl.global.b:
	.zero	8
	.size	spl.global.b, 8

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.touch
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
