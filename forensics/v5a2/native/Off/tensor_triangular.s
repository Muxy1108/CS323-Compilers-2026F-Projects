	.text
	.file	"tensor_triangular.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rbx
	.cfi_def_cfa_offset 16
	subq	$176, %rsp
	.cfi_def_cfa_offset 192
	.cfi_offset %rbx, -16
	callq	read@PLT
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 120(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	124(%rsp), %edx                 # 4-byte Reload
	movl	128(%rsp), %ecx                 # 4-byte Reload
	xorl	%esi, %esi
	cmpl	%edx, %esi
	setl	%sil
	movb	%sil, 135(%rsp)                 # 1-byte Spill
	subl	$1, %eax
	movl	%eax, 136(%rsp)                 # 4-byte Spill
	cmpl	$0, %eax
	setge	%al
	movb	%al, 143(%rsp)                  # 1-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	movslq	%edx, %rdx
	imulq	$12288, %rdx, %rdx              # imm = 0x3000
	addq	%rdx, %rax
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 160(%rsp)                 # 4-byte Spill
	movl	%eax, 164(%rsp)                 # 4-byte Spill
	jge	.LBB0_10
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
                                        #       Child Loop BB0_3 Depth 3
                                        #         Child Loop BB0_6 Depth 4
	movq	144(%rsp), %rax                 # 8-byte Reload
	movb	135(%rsp), %sil                 # 1-byte Reload
	movl	160(%rsp), %ecx                 # 4-byte Reload
	movl	164(%rsp), %edx                 # 4-byte Reload
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %sil
	movl	%edx, 88(%rsp)                  # 4-byte Spill
	movl	%ecx, 92(%rsp)                  # 4-byte Spill
	movq	%rax, %rcx
	movq	%rcx, 96(%rsp)                  # 8-byte Spill
	movq	%rax, %rcx
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_9
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_3 Depth 3
                                        #         Child Loop BB0_6 Depth 4
	movl	88(%rsp), %eax                  # 4-byte Reload
	movl	92(%rsp), %ecx                  # 4-byte Reload
	movq	96(%rsp), %rdx                  # 8-byte Reload
	movq	104(%rsp), %rsi                 # 8-byte Reload
	movq	112(%rsp), %rdi                 # 8-byte Reload
	movq	%rdi, 48(%rsp)                  # 8-byte Spill
	movq	%rsi, 56(%rsp)                  # 8-byte Spill
	movq	%rdx, 64(%rsp)                  # 8-byte Spill
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movl	$0, 172(%rsp)
	movl	%eax, 80(%rsp)                  # 4-byte Spill
.LBB0_3:                                # %while.cond.6
                                        #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_6 Depth 4
	movl	120(%rsp), %eax                 # 4-byte Reload
	movl	80(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	cmpl	%eax, 172(%rsp)
	jge	.LBB0_8
# %bb.4:                                # %logic.rhs.7
                                        #   in Loop: Header=BB0_3 Depth=3
	movl	76(%rsp), %eax                  # 4-byte Reload
	cmpl	%eax, 172(%rsp)
	jg	.LBB0_8
# %bb.5:                                # %while.body.4
                                        #   in Loop: Header=BB0_3 Depth=3
	movl	44(%rsp), %eax                  # 4-byte Reload
	movb	143(%rsp), %cl                  # 1-byte Reload
	movl	76(%rsp), %esi                  # 4-byte Reload
	movq	48(%rsp), %rdi                  # 8-byte Reload
	movq	56(%rsp), %rdx                  # 8-byte Reload
	movq	64(%rsp), %r9                   # 8-byte Reload
	movl	136(%rsp), %r8d                 # 4-byte Reload
	movl	%r8d, 168(%rsp)
	movl	172(%rsp), %r8d
	movl	%r8d, 4(%rsp)                   # 4-byte Spill
	movslq	%r8d, %r10
	imulq	$384, %r10, %r10                # imm = 0x180
	addq	%r10, %r9
	movq	%r9, 8(%rsp)                    # 8-byte Spill
	movslq	%r8d, %r9
	imulq	$384, %r9, %r9                  # imm = 0x180
	addq	%r9, %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rdx
	movslq	%r8d, %r9
	imulq	$12288, %r9, %r9                # imm = 0x3000
	addq	%r9, %rdx
	movslq	%r8d, %r8
	imulq	$384, %r8, %r8                  # imm = 0x180
	addq	%r8, %rdi
	movq	%rdi, 24(%rsp)                  # 8-byte Spill
	movslq	%esi, %rsi
	imulq	$384, %rsi, %rsi                # imm = 0x180
	addq	%rsi, %rdx
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	testb	$1, %cl
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.8
                                        #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        #       Parent Loop BB0_3 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	movl	40(%rsp), %eax                  # 4-byte Reload
	movq	32(%rsp), %rdx                  # 8-byte Reload
	movq	24(%rsp), %rsi                  # 8-byte Reload
	movq	8(%rsp), %rdi                   # 8-byte Reload
	movl	84(%rsp), %r8d                  # 4-byte Reload
	movl	4(%rsp), %r10d                  # 4-byte Reload
	movq	16(%rsp), %r11                  # 8-byte Reload
	movl	76(%rsp), %r9d                  # 4-byte Reload
	movl	168(%rsp), %ecx
	movslq	%ecx, %rbx
	addl	(%r11,%rbx,4), %r9d
	addl	%r10d, %r9d
	addl	%ecx, %r9d
	addl	%r8d, %r9d
	movslq	%ecx, %r8
	movl	%r9d, (%rdi,%r8,4)
	movslq	%ecx, %rdi
	imull	$3, (%rsi,%rdi,4), %edi
	movslq	%ecx, %rsi
	movl	%edi, (%rdx,%rsi,4)
	movslq	%ecx, %rsi
	addl	(%rdx,%rsi,4), %eax
	subl	$2, %ecx
	movl	%ecx, 168(%rsp)
	cmpl	$0, %ecx
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jge	.LBB0_6
.LBB0_7:                                # %while.end.9
                                        #   in Loop: Header=BB0_3 Depth=3
	movl	40(%rsp), %eax                  # 4-byte Reload
	movl	172(%rsp), %ecx
	addl	$1, %ecx
	movl	%ecx, 172(%rsp)
	movl	%eax, 80(%rsp)                  # 4-byte Spill
	jmp	.LBB0_3
.LBB0_8:                                # %while.end.5
                                        #   in Loop: Header=BB0_2 Depth=2
	movl	44(%rsp), %edi                  # 4-byte Reload
	movq	152(%rsp), %r8                  # 8-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movl	76(%rsp), %esi                  # 4-byte Reload
	addl	$1, %esi
	addq	$12288, %rdx                    # imm = 0x3000
	addq	$12288, %rcx                    # imm = 0x3000
	addq	$12288, %rax                    # imm = 0x3000
	cmpq	%r8, %rdx
	movl	%edi, 88(%rsp)                  # 4-byte Spill
	movl	%esi, 92(%rsp)                  # 4-byte Spill
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
.LBB0_9:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	128(%rsp), %edx                 # 4-byte Reload
	movl	84(%rsp), %ecx                  # 4-byte Reload
	movl	88(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 160(%rsp)                 # 4-byte Spill
	movl	%eax, 164(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
.LBB0_10:                               # %while.end.1
	movl	164(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	movq	144(%rsp), %rcx                 # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	136(%rsp), %eax                 # 4-byte Reload
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$176, %rsp
	.cfi_def_cfa_offset 16
	popq	%rbx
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
