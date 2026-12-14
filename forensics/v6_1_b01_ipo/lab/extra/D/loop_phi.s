	.text
	.file	"loop_phi.ll"
	.globl	spl.fn.delta                    # -- Begin function spl.fn.delta
	.p2align	4, 0x90
	.type	spl.fn.delta,@function
spl.fn.delta:                           # @spl.fn.delta
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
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
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	jmp	.LBB0_3
.LBB0_2:                                # %if.else.2
	movl	-4(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movl	%eax, -12(%rsp)                 # 4-byte Spill
.LBB0_3:                                # %if.end.1
	movl	-8(%rsp), %ecx                  # 4-byte Reload
	movl	-12(%rsp), %eax                 # 4-byte Reload
	addl	%ecx, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.delta, .Lfunc_end0-spl.fn.delta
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
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, %edx
	movl	24(%rsp), %eax                  # 4-byte Reload
	movl	%edx, 28(%rsp)                  # 4-byte Spill
	xorl	%ecx, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB1_5
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	jne	.LBB1_3
# %bb.2:                                # %ipo.20.if.then.0
                                        #   in Loop: Header=BB1_1 Depth=1
	movl	16(%rsp), %eax                  # 4-byte Reload
	addl	$3, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jmp	.LBB1_4
.LBB1_3:                                # %ipo.20.if.else.2
                                        #   in Loop: Header=BB1_1 Depth=1
	movl	16(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
.LBB1_4:                                # %ipo.20.if.end.1
                                        #   in Loop: Header=BB1_1 Depth=1
	movl	28(%rsp), %edx                  # 4-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jl	.LBB1_1
.LBB1_5:                                # %while.end.1
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	36(%rsp), %edi                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	callq	write@PLT
	movl	8(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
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
