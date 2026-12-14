	.text
	.file	"returns.ll"
	.globl	spl.fn.choose                   # -- Begin function spl.fn.choose
	.p2align	4, 0x90
	.type	spl.fn.choose,@function
spl.fn.choose:                          # @spl.fn.choose
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	cmpl	%esi, %edi
	jge	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	-8(%rsp), %eax                  # 4-byte Reload
	shll	%eax
	addl	%ecx, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	shll	%ecx
	subl	%ecx, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.choose, .Lfunc_end0-spl.fn.choose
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
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, %ecx
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	setl	%al
	movb	%al, 55(%rsp)                   # 1-byte Spill
	testb	$1, %al
	jne	.LBB1_1
	jmp	.LBB1_2
.LBB1_1:                                # %ipo.20.if.then.0
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	shll	%eax
	addl	%ecx, %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jmp	.LBB1_3
.LBB1_2:                                # %ipo.20.if.end.1
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	48(%rsp), %ecx                  # 4-byte Reload
	shll	%ecx
	subl	%ecx, %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
.LBB1_3:                                # %ipo.20.return
	movl	40(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movl	44(%rsp), %ecx                  # 4-byte Reload
                                        # kill: def $edx killed $eax
	movl	48(%rsp), %eax                  # 4-byte Reload
	cmpl	%ecx, %eax
	setl	%al
	movb	%al, 39(%rsp)                   # 1-byte Spill
	testb	$1, %al
	jne	.LBB1_4
	jmp	.LBB1_5
.LBB1_4:                                # %ipo.26.if.then.0
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	shll	%eax
	addl	%ecx, %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB1_6
.LBB1_5:                                # %ipo.26.if.end.1
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	shll	%ecx
	subl	%ecx, %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
.LBB1_6:                                # %ipo.26.return
	movl	32(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movb	55(%rsp), %al                   # 1-byte Reload
	testb	$1, %al
	jne	.LBB1_7
	jmp	.LBB1_8
.LBB1_7:                                # %ipo.32.if.then.0
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	shll	%eax
	addl	%ecx, %eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jmp	.LBB1_9
.LBB1_8:                                # %ipo.32.if.end.1
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	48(%rsp), %ecx                  # 4-byte Reload
	shll	%ecx
	subl	%ecx, %eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
.LBB1_9:                                # %ipo.32.return
	movb	39(%rsp), %al                   # 1-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	testb	$1, %al
	jne	.LBB1_10
	jmp	.LBB1_11
.LBB1_10:                               # %ipo.38.if.then.0
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	shll	%eax
	addl	%ecx, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jmp	.LBB1_12
.LBB1_11:                               # %ipo.38.if.end.1
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	shll	%ecx
	subl	%ecx, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
.LBB1_12:                               # %ipo.38.return
	movl	24(%rsp), %eax                  # 4-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB1_14
# %bb.13:                               # %ipo.44.if.then.0
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %eax                  # 4-byte Reload
	shll	%eax
	addl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jmp	.LBB1_15
.LBB1_14:                               # %ipo.44.if.end.1
	movl	24(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	shll	%ecx
	subl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
.LBB1_15:                               # %ipo.44.return
	movl	12(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
