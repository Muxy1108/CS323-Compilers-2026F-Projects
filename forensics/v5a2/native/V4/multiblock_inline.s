	.text
	.file	"multiblock_inline.spl.ll"
	.globl	spl.fn.choose                   # -- Begin function spl.fn.choose
	.p2align	4, 0x90
	.type	spl.fn.choose,@function
spl.fn.choose:                          # @spl.fn.choose
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -4(%rsp)                  # 4-byte Spill
	movl	%edi, %ecx
	shrl	$31, %ecx
	movl	%edi, %eax
	addl	%ecx, %eax
	andl	$-2, %eax
	subl	%eax, %edi
	cmpl	$0, %edi
	jne	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %eax                  # 4-byte Reload
	addl	$3, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	subl	$3, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.choose, .Lfunc_end0-spl.fn.choose
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.observe                  # -- Begin function spl.fn.observe
	.p2align	4, 0x90
	.type	spl.fn.observe,@function
spl.fn.observe:                         # @spl.fn.observe
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -4(%rsp)                  # 4-byte Spill
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	(%rax), %ecx
	addl	$1, %ecx
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	%ecx, (%rax)
	cmpl	$0, %edi
	jle	.LBB1_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %eax                  # 4-byte Reload
	addl	$7, %eax
	retq
.LBB1_2:                                # %if.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	subl	$7, %eax
	retq
.Lfunc_end1:
	.size	spl.fn.observe, .Lfunc_end1-spl.fn.observe
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 56(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jge	.LBB2_2
.LBB2_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	64(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB2_8
	jmp	.LBB2_15
.LBB2_2:                                # %while.end.1
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movl	68(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	cmpl	$0, %ecx
	setg	%cl
	movb	%cl, 39(%rsp)                   # 1-byte Spill
	testb	$1, %cl
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jne	.LBB2_3
	jmp	.LBB2_7
.LBB2_3:                                # %if.then.2
	movb	39(%rsp), %al                   # 1-byte Reload
	movq	spl.global.hits@GOTPCREL(%rip), %rcx
	movl	(%rcx), %edx
	addl	$1, %edx
	movq	spl.global.hits@GOTPCREL(%rip), %rcx
	movl	%edx, (%rcx)
	testb	$1, %al
	jne	.LBB2_4
	jmp	.LBB2_5
.LBB2_4:                                # %inline.45
	movl	56(%rsp), %eax                  # 4-byte Reload
	addl	$7, %eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jmp	.LBB2_6
.LBB2_5:                                # %inline.46
	movl	56(%rsp), %eax                  # 4-byte Reload
	subl	$7, %eax
	movl	%eax, 28(%rsp)                  # 4-byte Spill
.LBB2_6:                                # %inline.47
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
.LBB2_7:                                # %if.end.3
	movl	40(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB2_8:                                # %partial.26
                                        #   in Loop: Header=BB2_1 Depth=1
	.cfi_def_cfa_offset 80
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	jne	.LBB2_10
# %bb.9:                                # %inline.55
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	48(%rsp), %eax                  # 4-byte Reload
	addl	$3, %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jmp	.LBB2_11
.LBB2_10:                               # %inline.56
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	48(%rsp), %eax                  # 4-byte Reload
	subl	$3, %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
.LBB2_11:                               # %inline.57
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	addl	%edx, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	jne	.LBB2_13
# %bb.12:                               # %inline.65
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	addl	$3, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jmp	.LBB2_14
.LBB2_13:                               # %inline.66
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	52(%rsp), %eax                  # 4-byte Reload
	subl	$3, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
.LBB2_14:                               # %inline.67
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	jmp	.LBB2_1
.LBB2_15:                               # %partial.27
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	56(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jge	.LBB2_2
# %bb.16:                               # %partial.28
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	jne	.LBB2_18
# %bb.17:                               # %inline.75
	movl	48(%rsp), %eax                  # 4-byte Reload
	addl	$3, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jmp	.LBB2_19
.LBB2_18:                               # %inline.76
	movl	48(%rsp), %eax                  # 4-byte Reload
	subl	$3, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
.LBB2_19:                               # %inline.77
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jmp	.LBB2_2
.Lfunc_end2:
	.size	main0, .Lfunc_end2-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.hits,@object         # @spl.global.hits
	.bss
	.globl	spl.global.hits
	.p2align	2, 0x0
spl.global.hits:
	.long	0                               # 0x0
	.size	spl.global.hits, 4

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.hits
