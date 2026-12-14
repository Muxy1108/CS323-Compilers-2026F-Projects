	.text
	.file	"tensor_triangular.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$104, %rsp
	.cfi_def_cfa_offset 112
	callq	read@PLT
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	68(%rsp), %esi                  # 4-byte Reload
	movl	72(%rsp), %ecx                  # 4-byte Reload
	xorl	%edx, %edx
	cmpl	%esi, %edx
	setl	%dl
	movb	%dl, 79(%rsp)                   # 1-byte Spill
	subl	$1, %eax
	movl	%eax, 80(%rsp)                  # 4-byte Spill
	cmpl	$0, %eax
	setge	%al
	movb	%al, 87(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jge	.LBB0_10
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
                                        #       Child Loop BB0_3 Depth 3
                                        #         Child Loop BB0_6 Depth 4
	movb	79(%rsp), %dl                   # 1-byte Reload
	movl	88(%rsp), %eax                  # 4-byte Reload
	movl	92(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %dl
	movl	%ecx, 56(%rsp)                  # 4-byte Spill
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_9
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_3 Depth 3
                                        #         Child Loop BB0_6 Depth 4
	movl	56(%rsp), %eax                  # 4-byte Reload
	movl	60(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movl	$0, 100(%rsp)
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%edx, %rdx
	imulq	$12288, %rdx, %rdx              # imm = 0x3000
	addq	%rdx, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movl	%eax, 48(%rsp)                  # 4-byte Spill
.LBB0_3:                                # %while.cond.6
                                        #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_6 Depth 4
	movl	64(%rsp), %ecx                  # 4-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	movl	100(%rsp), %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB0_8
# %bb.4:                                # %logic.rhs.7
                                        #   in Loop: Header=BB0_3 Depth=3
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jg	.LBB0_8
# %bb.5:                                # %while.body.4
                                        #   in Loop: Header=BB0_3 Depth=3
	movl	28(%rsp), %eax                  # 4-byte Reload
	movb	87(%rsp), %cl                   # 1-byte Reload
	movl	36(%rsp), %esi                  # 4-byte Reload
	movl	32(%rsp), %edi                  # 4-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movl	80(%rsp), %r8d                  # 4-byte Reload
	movl	%r8d, 96(%rsp)
	movslq	%edi, %r8
	imulq	$384, %r8, %r8                  # imm = 0x180
	addq	%r8, %rdx
	movq	%rdx, 8(%rsp)                   # 8-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rdx
	movslq	%edi, %rdi
	imulq	$12288, %rdi, %rdi              # imm = 0x3000
	addq	%rdi, %rdx
	movslq	%esi, %rsi
	imulq	$384, %rsi, %rsi                # imm = 0x180
	addq	%rsi, %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	testb	$1, %cl
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.8
                                        #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        #       Parent Loop BB0_3 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	movl	24(%rsp), %eax                  # 4-byte Reload
	movq	16(%rsp), %rsi                  # 8-byte Reload
	movq	8(%rsp), %rdi                   # 8-byte Reload
	movl	52(%rsp), %r8d                  # 4-byte Reload
	movl	32(%rsp), %r9d                  # 4-byte Reload
	movl	36(%rsp), %edx                  # 4-byte Reload
	movl	96(%rsp), %ecx
	movslq	%ecx, %r10
	addl	(%rdi,%r10,4), %edx
	addl	%r9d, %edx
	addl	%ecx, %edx
	addl	%r8d, %edx
	movslq	%ecx, %r8
	movl	%edx, (%rdi,%r8,4)
	imull	$3, %edx, %edx
	movslq	%ecx, %rdi
	movl	%edx, (%rsi,%rdi,4)
	addl	%edx, %eax
	subl	$2, %ecx
	movl	%ecx, 96(%rsp)
	cmpl	$0, %ecx
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	jge	.LBB0_6
.LBB0_7:                                # %while.end.9
                                        #   in Loop: Header=BB0_3 Depth=3
	movl	24(%rsp), %eax                  # 4-byte Reload
	movl	100(%rsp), %ecx
	addl	$1, %ecx
	movl	%ecx, 100(%rsp)
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jmp	.LBB0_3
.LBB0_8:                                # %while.end.5
                                        #   in Loop: Header=BB0_2 Depth=2
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	68(%rsp), %edx                  # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	cmpl	%edx, %eax
	movl	%ecx, 56(%rsp)                  # 4-byte Spill
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	jl	.LBB0_2
.LBB0_9:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	72(%rsp), %edx                  # 4-byte Reload
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	56(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_10:                               # %while.end.1
	movl	92(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	80(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$104, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	4, 0x0
spl.global.a:
	.zero	393216
	.size	spl.global.a, 393216

	.type	spl.global.b,@object            # @spl.global.b
	.globl	spl.global.b
	.p2align	4, 0x0
spl.global.b:
	.zero	393216
	.size	spl.global.b, 393216

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
