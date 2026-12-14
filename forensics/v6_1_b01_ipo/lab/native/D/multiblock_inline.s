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
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB2_5
.LBB2_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	jne	.LBB2_3
# %bb.2:                                # %ipo.26.if.then.0
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	24(%rsp), %eax                  # 4-byte Reload
	addl	$3, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jmp	.LBB2_4
.LBB2_3:                                # %ipo.26.if.end.1
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	24(%rsp), %eax                  # 4-byte Reload
	subl	$3, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
.LBB2_4:                                # %ipo.26.return
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	28(%rsp), %edx                  # 4-byte Reload
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %esi                  # 4-byte Reload
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jl	.LBB2_1
.LBB2_5:                                # %while.end.1
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %ecx
	setg	%cl
	movb	%cl, 11(%rsp)                   # 1-byte Spill
	testb	$1, %cl
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jne	.LBB2_6
	jmp	.LBB2_10
.LBB2_6:                                # %if.then.2
	movb	11(%rsp), %al                   # 1-byte Reload
	movq	spl.global.hits@GOTPCREL(%rip), %rcx
	movl	(%rcx), %edx
	addl	$1, %edx
	movq	spl.global.hits@GOTPCREL(%rip), %rcx
	movl	%edx, (%rcx)
	testb	$1, %al
	jne	.LBB2_7
	jmp	.LBB2_8
.LBB2_7:                                # %ipo.34.if.then.0
	movl	28(%rsp), %eax                  # 4-byte Reload
	addl	$7, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	jmp	.LBB2_9
.LBB2_8:                                # %ipo.34.if.end.1
	movl	28(%rsp), %eax                  # 4-byte Reload
	subl	$7, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
.LBB2_9:                                # %ipo.34.return
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	(%rsp), %ecx                    # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
.LBB2_10:                               # %if.end.3
	movl	12(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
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
