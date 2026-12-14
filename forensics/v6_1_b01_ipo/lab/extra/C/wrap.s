	.text
	.file	"wrap.ll"
	.globl	spl.fn.step                     # -- Begin function spl.fn.step
	.p2align	4, 0x90
	.type	spl.fn.step,@function
spl.fn.step:                            # @spl.fn.step
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	cmpl	$0, %edi
	jge	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	-8(%rsp), %eax                  # 4-byte Reload
	subl	%ecx, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	-8(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.step, .Lfunc_end0-spl.fn.step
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
	cmpl	$0, %eax
	jge	.LBB1_2
# %bb.1:                                # %ipo.12.if.then.0
	movl	20(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jmp	.LBB1_3
.LBB1_2:                                # %ipo.12.if.end.1
	movl	20(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
.LBB1_3:                                # %ipo.12.return
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	%edi, 12(%rsp)                  # 4-byte Spill
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	12(%rsp), %eax                  # 4-byte Reload
	cmpl	$0, %eax
	jge	.LBB1_5
# %bb.4:                                # %ipo.16.if.then.0
	movl	12(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	jmp	.LBB1_6
.LBB1_5:                                # %ipo.16.if.end.1
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
.LBB1_6:                                # %ipo.16.return
	movl	8(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	xorl	%edi, %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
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
