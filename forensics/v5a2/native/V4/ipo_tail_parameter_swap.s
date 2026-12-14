	.text
	.file	"ipo_tail_parameter_swap.spl.ll"
	.globl	spl.fn.step                     # -- Begin function spl.fn.step
	.p2align	4, 0x90
	.type	spl.fn.step,@function
spl.fn.step:                            # @spl.fn.step
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%esi, -20(%rsp)                 # 4-byte Spill
	movl	%edx, -16(%rsp)                 # 4-byte Spill
	movl	%edi, -12(%rsp)                 # 4-byte Spill
	movl	%esi, -8(%rsp)                  # 4-byte Spill
	movl	%edx, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_1:                                # %tail.loop
                                        # =>This Inner Loop Header: Depth=1
	movl	-12(%rsp), %eax                 # 4-byte Reload
	movl	-8(%rsp), %ecx                  # 4-byte Reload
	movl	-4(%rsp), %edx                  # 4-byte Reload
	movl	%edx, -32(%rsp)                 # 4-byte Spill
	movl	%ecx, -28(%rsp)                 # 4-byte Spill
	movl	%eax, -24(%rsp)                 # 4-byte Spill
	cmpl	$0, %eax
	jne	.LBB0_3
# %bb.2:                                # %if.then.0
	movl	-32(%rsp), %ecx                 # 4-byte Reload
	movl	-28(%rsp), %eax                 # 4-byte Reload
	imull	$100, %eax, %eax
	addl	%ecx, %eax
	retq
.LBB0_3:                                # %if.end.1
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-24(%rsp), %eax                 # 4-byte Reload
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	je	.LBB0_5
# %bb.4:                                # %if.then.2
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-16(%rsp), %ecx                 # 4-byte Reload
	movl	-28(%rsp), %eax                 # 4-byte Reload
	movl	-24(%rsp), %edx                 # 4-byte Reload
	subl	$1, %edx
	addl	$1, %eax
	movl	%edx, -12(%rsp)                 # 4-byte Spill
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_5:                                # %if.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-20(%rsp), %ecx                 # 4-byte Reload
	movl	-32(%rsp), %eax                 # 4-byte Reload
	movl	-24(%rsp), %edx                 # 4-byte Reload
	subl	$1, %edx
	addl	$2, %eax
	movl	%edx, -12(%rsp)                 # 4-byte Spill
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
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
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	read@PLT
	movl	%eax, %edi
	movl	$3, %esi
	movl	$5, %edx
	callq	spl.fn.step.const.0@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.step.const.0             # -- Begin function spl.fn.step.const.0
	.p2align	4, 0x90
	.type	spl.fn.step.const.0,@function
spl.fn.step.const.0:                    # @spl.fn.step.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	movl	$3, %ecx
	movl	$5, %eax
	movl	%edi, -12(%rsp)                 # 4-byte Spill
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB2_1
.LBB2_1:                                # %tail.loop
                                        # =>This Inner Loop Header: Depth=1
	movl	-12(%rsp), %eax                 # 4-byte Reload
	movl	-8(%rsp), %ecx                  # 4-byte Reload
	movl	-4(%rsp), %edx                  # 4-byte Reload
	movl	%edx, -24(%rsp)                 # 4-byte Spill
	movl	%ecx, -20(%rsp)                 # 4-byte Spill
	movl	%eax, -16(%rsp)                 # 4-byte Spill
	cmpl	$0, %eax
	jne	.LBB2_3
# %bb.2:                                # %if.then.0
	movl	-24(%rsp), %ecx                 # 4-byte Reload
	movl	-20(%rsp), %eax                 # 4-byte Reload
	imull	$100, %eax, %eax
	addl	%ecx, %eax
	retq
.LBB2_3:                                # %if.end.1
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	-16(%rsp), %eax                 # 4-byte Reload
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	je	.LBB2_5
# %bb.4:                                # %if.then.2
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	-20(%rsp), %eax                 # 4-byte Reload
	movl	-16(%rsp), %edx                 # 4-byte Reload
	subl	$1, %edx
	addl	$1, %eax
	movl	$5, %ecx
	movl	%edx, -12(%rsp)                 # 4-byte Spill
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB2_1
.LBB2_5:                                # %if.end.3
                                        #   in Loop: Header=BB2_1 Depth=1
	movl	-24(%rsp), %eax                 # 4-byte Reload
	movl	-16(%rsp), %edx                 # 4-byte Reload
	subl	$1, %edx
	addl	$2, %eax
	movl	$3, %ecx
	movl	%edx, -12(%rsp)                 # 4-byte Spill
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB2_1
.Lfunc_end2:
	.size	spl.fn.step.const.0, .Lfunc_end2-spl.fn.step.const.0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.step.const.0
