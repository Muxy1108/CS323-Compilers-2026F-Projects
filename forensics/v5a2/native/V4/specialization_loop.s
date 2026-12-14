	.text
	.file	"specialization_loop.spl.ll"
	.globl	spl.fn.pick                     # -- Begin function spl.fn.pick
	.p2align	4, 0x90
	.type	spl.fn.pick,@function
spl.fn.pick:                            # @spl.fn.pick
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	cmpl	$0, %esi
	jne	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-8(%rsp), %eax                  # 4-byte Reload
	subl	$8, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	cmpl	$1, %eax
	jne	.LBB0_4
# %bb.3:                                # %if.then.2
	movl	-8(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	retq
.LBB0_4:                                # %if.end.3
	movl	-4(%rsp), %eax                  # 4-byte Reload
	cmpl	$2, %eax
	jne	.LBB0_6
# %bb.5:                                # %if.then.4
	movl	-8(%rsp), %eax                  # 4-byte Reload
	shll	%eax
	retq
.LBB0_6:                                # %if.end.5
	movl	-4(%rsp), %eax                  # 4-byte Reload
	cmpl	$3, %eax
	jne	.LBB0_8
# %bb.7:                                # %if.then.6
	movl	-8(%rsp), %eax                  # 4-byte Reload
	subl	$3, %eax
	retq
.LBB0_8:                                # %if.end.7
	movl	-4(%rsp), %eax                  # 4-byte Reload
	cmpl	$4, %eax
	jne	.LBB0_10
# %bb.9:                                # %if.then.8
	movl	-8(%rsp), %eax                  # 4-byte Reload
	addl	$4, %eax
	retq
.LBB0_10:                               # %if.end.9
	movl	-4(%rsp), %eax                  # 4-byte Reload
	cmpl	$5, %eax
	jne	.LBB0_12
# %bb.11:                               # %if.then.10
	movl	-8(%rsp), %eax                  # 4-byte Reload
	subl	$5, %eax
	retq
.LBB0_12:                               # %if.end.11
	movl	-4(%rsp), %eax                  # 4-byte Reload
	cmpl	$6, %eax
	jne	.LBB0_14
# %bb.13:                               # %if.then.12
	movl	-8(%rsp), %eax                  # 4-byte Reload
	imull	$6, %eax, %eax
	retq
.LBB0_14:                               # %if.end.13
	movl	-4(%rsp), %eax                  # 4-byte Reload
	cmpl	$7, %eax
	jne	.LBB0_16
# %bb.15:                               # %if.then.14
	movl	-8(%rsp), %eax                  # 4-byte Reload
	imull	$3, %eax, %eax
	addl	$1, %eax
	retq
.LBB0_16:                               # %if.end.15
	movl	-8(%rsp), %eax                  # 4-byte Reload
	retq
.Lfunc_end0:
	.size	spl.fn.pick, .Lfunc_end0-spl.fn.pick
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
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB1_3
	jmp	.LBB1_4
.LBB1_2:                                # %while.end.1
	movl	36(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB1_3:                                # %partial.18
                                        #   in Loop: Header=BB1_1 Depth=1
	.cfi_def_cfa_offset 48
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	addl	$1, %ecx
	addl	%ecx, %eax
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB1_1
.LBB1_4:                                # %partial.19
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
# %bb.5:                                # %partial.20
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB1_2
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.pick.const.0             # -- Begin function spl.fn.pick.const.0
	.p2align	4, 0x90
	.type	spl.fn.pick.const.0,@function
spl.fn.pick.const.0:                    # @spl.fn.pick.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, %eax
	addl	$1, %eax
	retq
.Lfunc_end2:
	.size	spl.fn.pick.const.0, .Lfunc_end2-spl.fn.pick.const.0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
