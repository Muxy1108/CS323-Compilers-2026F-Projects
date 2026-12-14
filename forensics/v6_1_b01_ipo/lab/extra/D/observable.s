	.text
	.file	"observable.ll"
	.globl	spl.fn.visitor                  # -- Begin function spl.fn.visitor
	.p2align	4, 0x90
	.type	spl.fn.visitor,@function
spl.fn.visitor:                         # @spl.fn.visitor
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%edi, (%rsp)                    # 4-byte Spill
	movq	spl.global.ticks@GOTPCREL(%rip), %rax
	movl	(%rax), %ecx
	addl	$1, %ecx
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.ticks@GOTPCREL(%rip), %rax
	movl	%ecx, (%rax)
	cmpl	$0, %edi
	jne	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	movl	$17, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.LBB0_2:                                # %if.end.1
	.cfi_def_cfa_offset 16
	movl	(%rsp), %eax                    # 4-byte Reload
	imull	$10, %eax, %edi
	callq	write@PLT
	callq	read@PLT
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	spl.fn.visitor, .Lfunc_end0-spl.fn.visitor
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
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movq	spl.global.ticks@GOTPCREL(%rip), %rcx
	movl	(%rcx), %edx
	addl	$1, %edx
	movl	%edx, 16(%rsp)                  # 4-byte Spill
	movq	spl.global.ticks@GOTPCREL(%rip), %rcx
	movl	%edx, (%rcx)
	cmpl	$0, %eax
	sete	%al
	movb	%al, 23(%rsp)                   # 1-byte Spill
	testb	$1, %al
	jne	.LBB1_1
	jmp	.LBB1_2
.LBB1_1:                                # %ipo.10.if.then.0
	movl	16(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	jmp	.LBB1_3
.LBB1_2:                                # %ipo.10.if.end.1
	movl	12(%rsp), %eax                  # 4-byte Reload
	imull	$10, %eax, %edi
	callq	write@PLT
	callq	read@PLT
.LBB1_3:                                # %ipo.10.return
	movq	spl.global.ticks@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	addl	$1, %edi
	movq	spl.global.ticks@GOTPCREL(%rip), %rax
	movl	%edi, (%rax)
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movb	23(%rsp), %al                   # 1-byte Reload
	movq	spl.global.ticks@GOTPCREL(%rip), %rcx
	movl	(%rcx), %edx
	addl	$1, %edx
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	movq	spl.global.ticks@GOTPCREL(%rip), %rcx
	movl	%edx, (%rcx)
	testb	$1, %al
	jne	.LBB1_4
	jmp	.LBB1_5
.LBB1_4:                                # %ipo.28.if.then.0
	movl	8(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	movl	$17, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB1_6
.LBB1_5:                                # %ipo.28.if.end.1
	movl	12(%rsp), %eax                  # 4-byte Reload
	imull	$10, %eax, %edi
	callq	write@PLT
	callq	read@PLT
	movl	%eax, 4(%rsp)                   # 4-byte Spill
.LBB1_6:                                # %ipo.28.return
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	movq	spl.global.ticks@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.ticks,@object        # @spl.global.ticks
	.bss
	.globl	spl.global.ticks
	.p2align	2, 0x0
spl.global.ticks:
	.long	0                               # 0x0
	.size	spl.global.ticks, 4

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.ticks
