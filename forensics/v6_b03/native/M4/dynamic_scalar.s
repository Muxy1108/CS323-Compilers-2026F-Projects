	.text
	.file	"dynamic_scalar.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)
	xorl	%ecx, %ecx
	movl	$3, %eax
	cmpl	%edx, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jge	.LBB0_5
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	movslq	%eax, %rcx
	imulq	$1717986919, %rcx, %rcx         # imm = 0x66666667
	sarq	$33, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	movl	%eax, %edx
	sarl	$31, %edx
	subl	%edx, %ecx
	imull	$5, %ecx, %ecx
	subl	%ecx, %eax
	cmpl	$2, %eax
	jge	.LBB0_3
# %bb.2:                                # %if.then.2
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	24(%rsp), %edx                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	36(%rsp), %eax
	imull	%edx, %ecx
	addl	%ecx, %eax
	movl	%eax, 36(%rsp)
	jmp	.LBB0_4
.LBB0_3:                                # %if.else.4
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	36(%rsp), %eax
	subl	%edx, %eax
	addl	%ecx, %eax
	movl	%eax, 36(%rsp)
.LBB0_4:                                # %if.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	addl	$3, %eax
	cmpl	%edx, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_5:                                # %while.end.1
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	36(%rsp), %edi
	callq	write@PLT
	movl	8(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
