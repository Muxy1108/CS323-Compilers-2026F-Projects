	.text
	.file	"records_stride_call.spl.ll"
	.globl	spl.fn.touch                    # -- Begin function spl.fn.touch
	.p2align	4, 0x90
	.type	spl.fn.touch,@function
spl.fn.touch:                           # @spl.fn.touch
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	movslq	%edi, %rax
	movabsq	$2454267027, %rcx               # imm = 0x92492493
	imulq	%rcx, %rax
	sarq	$34, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%edi, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	imull	$7, %eax, %eax
	subl	%eax, %edi
	cmpl	$2, %edi
	jle	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	-8(%rsp), %eax                  # 4-byte Reload
	imull	$3, %eax, %eax
	addl	%ecx, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	shll	%ecx
	subl	%ecx, %eax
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
	subq	$88, %rsp
	.cfi_def_cfa_offset 96
	callq	read@PLT
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, %edx
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	%edx, 64(%rsp)                  # 4-byte Spill
	subl	$1, %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	cmpl	$0, %eax
	setge	%al
	movb	%al, 75(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movl	%eax, 80(%rsp)                  # 4-byte Spill
	jge	.LBB1_13
.LBB1_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_2 Depth 2
	movb	75(%rsp), %cl                   # 1-byte Reload
	movl	68(%rsp), %edx                  # 4-byte Reload
	movl	76(%rsp), %esi                  # 4-byte Reload
	movl	80(%rsp), %eax                  # 4-byte Reload
	movl	%esi, 48(%rsp)                  # 4-byte Spill
	movl	%edx, 84(%rsp)
	testb	$1, %cl
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jne	.LBB1_2
	jmp	.LBB1_12
.LBB1_2:                                # %while.body.2
                                        #   Parent Loop BB1_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	52(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	movl	84(%rsp), %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	movslq	%eax, %rcx
	movabsq	$2454267027, %rdx               # imm = 0x92492493
	imulq	%rdx, %rcx
	sarq	$34, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	movl	%eax, %edx
	sarl	$31, %edx
	movl	%edx, 44(%rsp)                  # 4-byte Spill
	subl	%edx, %ecx
	imull	$7, %ecx, %ecx
	subl	%ecx, %eax
	cmpl	$2, %eax
	jle	.LBB1_4
# %bb.3:                                # %inline.103
                                        #   in Loop: Header=BB1_2 Depth=2
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	40(%rsp), %eax                  # 4-byte Reload
	imull	$3, %eax, %eax
	addl	%ecx, %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB1_5
.LBB1_4:                                # %inline.104
                                        #   in Loop: Header=BB1_2 Depth=2
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	48(%rsp), %ecx                  # 4-byte Reload
	shll	%ecx
	subl	%ecx, %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
.LBB1_5:                                # %inline.105
                                        #   in Loop: Header=BB1_2 Depth=2
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movslq	%eax, %rcx
	movabsq	$2454267027, %rdx               # imm = 0x92492493
	imulq	%rdx, %rcx
	sarq	$34, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	movl	%eax, %edx
	sarl	$31, %edx
	subl	%edx, %ecx
	imull	$7, %ecx, %ecx
	subl	%ecx, %eax
	cmpl	$2, %eax
	jle	.LBB1_7
# %bb.6:                                # %inline.119
                                        #   in Loop: Header=BB1_2 Depth=2
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	imull	$3, %eax, %eax
	addl	%ecx, %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jmp	.LBB1_8
.LBB1_7:                                # %inline.120
                                        #   in Loop: Header=BB1_2 Depth=2
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	40(%rsp), %ecx                  # 4-byte Reload
	shll	%ecx
	subl	%ecx, %eax
	movl	%eax, 24(%rsp)                  # 4-byte Spill
.LBB1_8:                                # %inline.121
                                        #   in Loop: Header=BB1_2 Depth=2
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	44(%rsp), %edx                  # 4-byte Reload
	movl	28(%rsp), %edi                  # 4-byte Reload
	movl	24(%rsp), %esi                  # 4-byte Reload
	movl	%esi, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.cells@GOTPCREL(%rip), %rcx
	movslq	%eax, %r8
	imulq	$12, %r8, %r8
	addq	%r8, %rcx
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	addl	(%rcx), %edi
	movl	%edi, 20(%rsp)                  # 4-byte Spill
	movl	%edi, (%rcx)
	movl	%esi, 4(%rcx)
	andl	$3, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-4, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	jne	.LBB1_10
# %bb.9:                                # %if.then.4
                                        #   in Loop: Header=BB1_2 Depth=2
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	40(%rsp), %esi                  # 4-byte Reload
	movq	spl.global.state@GOTPCREL(%rip), %rdx
	movslq	%esi, %rsi
	addl	(%rdx,%rsi,4), %ecx
	movl	%ecx, 8(%rax)
	jmp	.LBB1_11
.LBB1_10:                               # %if.else.6
                                        #   in Loop: Header=BB1_2 Depth=2
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	28(%rsp), %edx                  # 4-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	subl	%edx, %ecx
	movl	%ecx, 8(%rax)
.LBB1_11:                               # %if.end.5
                                        #   in Loop: Header=BB1_2 Depth=2
	movl	64(%rsp), %edx                  # 4-byte Reload
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	movq	8(%rsp), %rsi                   # 8-byte Reload
	movl	8(%rsi), %esi
	movq	spl.global.state@GOTPCREL(%rip), %rdi
	movslq	%ecx, %r8
	movl	%esi, (%rdi,%r8,4)
	addl	%esi, %eax
	subl	%edx, %ecx
	movl	%ecx, 84(%rsp)
	cmpl	$0, %ecx
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_12:                               # %while.end.3
                                        #   in Loop: Header=BB1_1 Depth=1
	movl	56(%rsp), %edx                  # 4-byte Reload
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	52(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movl	%eax, 80(%rsp)                  # 4-byte Spill
	jl	.LBB1_1
.LBB1_13:                               # %while.end.1
	movl	80(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movl	68(%rsp), %ecx                  # 4-byte Reload
	movq	spl.global.cells@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	imulq	$12, %rcx, %rcx
	addq	%rcx, %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$88, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.cells,@object        # @spl.global.cells
	.bss
	.globl	spl.global.cells
	.p2align	4, 0x0
spl.global.cells:
	.zero	98304
	.size	spl.global.cells, 98304

	.type	spl.global.state,@object        # @spl.global.state
	.globl	spl.global.state
	.p2align	4, 0x0
spl.global.state:
	.zero	32768
	.size	spl.global.state, 32768

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.cells
	.addrsig_sym spl.global.state
