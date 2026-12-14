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
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	callq	read@PLT
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movl	$2, (%rcx)
	movq	spl.global.b@GOTPCREL(%rip), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rcx
	movl	$10, (%rcx)
	cmpl	$0, %eax
	setg	%al
	movb	%al, 55(%rsp)                   # 1-byte Spill
	testb	$1, %al
	jne	.LBB1_1
	jmp	.LBB1_2
.LBB1_1:                                # %ipo.30.if.then.0
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movl	28(%rsp), %edx                  # 4-byte Reload
	addl	$10, %edx
	movl	%edx, (%rcx)
	movl	(%rax), %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jmp	.LBB1_3
.LBB1_2:                                # %ipo.30.if.end.1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	28(%rsp), %esi                  # 4-byte Reload
	movl	$2, %edx
	subl	%esi, %edx
	movl	%edx, (%rcx)
	movl	(%rax), %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
.LBB1_3:                                # %ipo.30.return
	movl	24(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movb	55(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB1_4
	jmp	.LBB1_5
.LBB1_4:                                # %ipo.42.if.then.0
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	addl	(%rax), %ecx
	movl	%ecx, (%rax)
	movl	(%rax), %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jmp	.LBB1_6
.LBB1_5:                                # %ipo.42.if.end.1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	28(%rsp), %edx                  # 4-byte Reload
	movl	(%rax), %ecx
	subl	%edx, %ecx
	movl	%ecx, (%rax)
	movl	(%rax), %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
.LBB1_6:                                # %ipo.42.return
	movl	20(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	movl	28(%rsp), %ecx                  # 4-byte Reload
	xorl	%eax, %eax
	subl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	cmpl	$0, %eax
	setg	%al
	movb	%al, 19(%rsp)                   # 1-byte Spill
	testb	$1, %al
	jne	.LBB1_7
	jmp	.LBB1_8
.LBB1_7:                                # %ipo.54.if.then.0
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	addl	(%rax), %edx
	movl	%edx, (%rcx)
	movl	(%rax), %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	jmp	.LBB1_9
.LBB1_8:                                # %ipo.54.if.end.1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	12(%rsp), %esi                  # 4-byte Reload
	movl	(%rax), %edx
	subl	%esi, %edx
	movl	%edx, (%rcx)
	movl	(%rax), %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
.LBB1_9:                                # %ipo.54.return
	movl	8(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movb	19(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB1_10
	jmp	.LBB1_11
.LBB1_10:                               # %ipo.66.if.then.0
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	addl	(%rax), %ecx
	movl	%ecx, (%rax)
	movl	(%rax), %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jmp	.LBB1_12
.LBB1_11:                               # %ipo.66.if.end.1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	(%rax), %ecx
	subl	%edx, %ecx
	movl	%ecx, (%rax)
	movl	(%rax), %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
.LBB1_12:                               # %ipo.66.return
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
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
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
