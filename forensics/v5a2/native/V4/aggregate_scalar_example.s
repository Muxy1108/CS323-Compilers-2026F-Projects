	.text
	.file	"aggregate_scalar_example.spl.ll"
	.globl	spl.fn.pick                     # -- Begin function spl.fn.pick
	.p2align	4, 0x90
	.type	spl.fn.pick,@function
spl.fn.pick:                            # @spl.fn.pick
	.cfi_startproc
# %bb.0:                                # %entry
	movl	$8, %eax
	movl	%eax, -4(%rsp)                  # 4-byte Spill
                                        # implicit-def: $eax
	cmpl	$0, %edi
	je	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %eax                  # 4-byte Reload
	movl	$1, %ecx
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movl	%eax, -8(%rsp)                  # 4-byte Spill
	jmp	.LBB0_3
.LBB0_2:                                # %if.else.2
	movl	-4(%rsp), %eax                  # 4-byte Reload
	movl	$2, %ecx
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movl	%eax, -8(%rsp)                  # 4-byte Spill
	jmp	.LBB0_3
.LBB0_3:                                # %if.end.1
	movl	-12(%rsp), %eax                 # 4-byte Reload
	movl	-8(%rsp), %edx                  # 4-byte Reload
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
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	callq	read@PLT
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	movl	$0, 52(%rsp)
	cmpl	$0, %eax
	setg	%cl
	movb	%cl, 47(%rsp)                   # 1-byte Spill
	movl	$4, %eax
	testb	$1, %cl
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jne	.LBB1_2
# %bb.1:                                # %if.else.2
	movl	$7, %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jmp	.LBB1_2
.LBB1_2:                                # %if.end.1
	movl	40(%rsp), %edx                  # 4-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	xorl	%ecx, %ecx
	cmpl	%edx, %ecx
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB1_7
.LBB1_3:                                # %while.body.3
                                        # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	movl	52(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	je	.LBB1_5
# %bb.4:                                # %if.then.5
                                        #   in Loop: Header=BB1_3 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	addl	$2, %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jmp	.LBB1_6
.LBB1_5:                                # %if.else.7
                                        #   in Loop: Header=BB1_3 Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
.LBB1_6:                                # %if.end.6
                                        #   in Loop: Header=BB1_3 Depth=1
	movl	40(%rsp), %edx                  # 4-byte Reload
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movl	28(%rsp), %esi                  # 4-byte Reload
	movl	24(%rsp), %eax                  # 4-byte Reload
	addl	%esi, %eax
	addl	$1, %ecx
	movl	%ecx, 52(%rsp)
	cmpl	%edx, %ecx
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jl	.LBB1_3
.LBB1_7:                                # %while.end.4
	movb	47(%rsp), %al                   # 1-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movzbl	%al, %eax
	andl	$1, %eax
	movl	$8, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
                                        # implicit-def: $ecx
	cmpl	$0, %eax
	je	.LBB1_9
# %bb.8:                                # %inline.77
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	$1, %ecx
	movl	%ecx, 8(%rsp)                   # 4-byte Spill
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jmp	.LBB1_10
.LBB1_9:                                # %inline.78
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	$2, %ecx
	movl	%ecx, 8(%rsp)                   # 4-byte Spill
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jmp	.LBB1_10
.LBB1_10:                               # %inline.79
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movl	%eax, (%rsp)                    # 4-byte Spill
	callq	write@PLT
	movl	(%rsp), %edi                    # 4-byte Reload
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	addl	%eax, %edi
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
