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
	movl	%eax, 136(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	132(%rsp), %esi                 # 4-byte Reload
	movl	136(%rsp), %ecx                 # 4-byte Reload
	xorl	%edx, %edx
	cmpl	%esi, %edx
	setl	%dl
	movb	%dl, 143(%rsp)                  # 1-byte Spill
	subl	$1, %eax
	movl	%eax, 144(%rsp)                 # 4-byte Spill
	cmpl	$0, %eax
	setge	%al
	movb	%al, 151(%rsp)                  # 1-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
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
	movq	152(%rsp), %rax                 # 8-byte Reload
	movb	143(%rsp), %sil                 # 1-byte Reload
	movl	160(%rsp), %ecx                 # 4-byte Reload
	movl	164(%rsp), %edx                 # 4-byte Reload
	movl	%ecx, 92(%rsp)                  # 4-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %sil
	movl	%edx, 96(%rsp)                  # 4-byte Spill
	movl	%ecx, 100(%rsp)                 # 4-byte Spill
	movq	%rax, %rcx
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, %rcx
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_9
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_3 Depth 3
                                        #         Child Loop BB0_6 Depth 4
	movl	96(%rsp), %eax                  # 4-byte Reload
	movl	100(%rsp), %ecx                 # 4-byte Reload
	movq	104(%rsp), %rdx                 # 8-byte Reload
	movq	112(%rsp), %rsi                 # 8-byte Reload
	movq	120(%rsp), %rdi                 # 8-byte Reload
	movq	%rdi, 56(%rsp)                  # 8-byte Spill
	movq	%rsi, 64(%rsp)                  # 8-byte Spill
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	movl	$0, 172(%rsp)
	movl	%eax, 88(%rsp)                  # 4-byte Spill
.LBB0_3:                                # %while.cond.6
                                        #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB0_6 Depth 4
	movl	128(%rsp), %eax                 # 4-byte Reload
	movl	88(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 52(%rsp)                  # 4-byte Spill
	cmpl	%eax, 172(%rsp)
	jge	.LBB0_8
# %bb.4:                                # %logic.rhs.7
                                        #   in Loop: Header=BB0_3 Depth=3
	movl	84(%rsp), %eax                  # 4-byte Reload
	cmpl	%eax, 172(%rsp)
	jg	.LBB0_8
# %bb.5:                                # %while.body.4
                                        #   in Loop: Header=BB0_3 Depth=3
	movl	52(%rsp), %eax                  # 4-byte Reload
	movb	151(%rsp), %cl                  # 1-byte Reload
	movl	84(%rsp), %esi                  # 4-byte Reload
	movq	56(%rsp), %rdi                  # 8-byte Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movq	72(%rsp), %r9                   # 8-byte Reload
	movl	144(%rsp), %r8d                 # 4-byte Reload
	movl	%r8d, 168(%rsp)
	movl	172(%rsp), %r8d
	movl	%r8d, 12(%rsp)                  # 4-byte Spill
	movslq	%r8d, %r10
	imulq	$384, %r10, %r10                # imm = 0x180
	addq	%r10, %r9
	movq	%r9, 16(%rsp)                   # 8-byte Spill
	movslq	%r8d, %r9
	imulq	$384, %r9, %r9                  # imm = 0x180
	addq	%r9, %rdx
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rdx
	movslq	%r8d, %r9
	imulq	$12288, %r9, %r9                # imm = 0x3000
	addq	%r9, %rdx
	movslq	%r8d, %r8
	imulq	$384, %r8, %r8                  # imm = 0x180
	addq	%r8, %rdi
	movq	%rdi, 32(%rsp)                  # 8-byte Spill
	movslq	%esi, %rsi
	imulq	$384, %rsi, %rsi                # imm = 0x180
	addq	%rsi, %rdx
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	testb	$1, %cl
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.8
                                        #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        #       Parent Loop BB0_3 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
	movl	48(%rsp), %eax                  # 4-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movq	32(%rsp), %rsi                  # 8-byte Reload
	movq	16(%rsp), %rdi                  # 8-byte Reload
	movl	92(%rsp), %r8d                  # 4-byte Reload
	movl	12(%rsp), %r10d                 # 4-byte Reload
	movq	24(%rsp), %r11                  # 8-byte Reload
	movl	84(%rsp), %r9d                  # 4-byte Reload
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
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jge	.LBB0_6
.LBB0_7:                                # %while.end.9
                                        #   in Loop: Header=BB0_3 Depth=3
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	172(%rsp), %ecx
	addl	$1, %ecx
	movl	%ecx, 172(%rsp)
	movl	%eax, 88(%rsp)                  # 4-byte Spill
	jmp	.LBB0_3
.LBB0_8:                                # %while.end.5
                                        #   in Loop: Header=BB0_2 Depth=2
	movl	52(%rsp), %edi                  # 4-byte Reload
	movl	132(%rsp), %r8d                 # 4-byte Reload
	movq	56(%rsp), %rax                  # 8-byte Reload
	movq	64(%rsp), %rcx                  # 8-byte Reload
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movl	84(%rsp), %esi                  # 4-byte Reload
	addl	$1, %esi
	addq	$12288, %rdx                    # imm = 0x3000
	addq	$12288, %rcx                    # imm = 0x3000
	addq	$12288, %rax                    # imm = 0x3000
	cmpl	%r8d, %esi
	movl	%edi, 96(%rsp)                  # 4-byte Spill
	movl	%esi, 100(%rsp)                 # 4-byte Spill
	movq	%rdx, 104(%rsp)                 # 8-byte Spill
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	jl	.LBB0_2
.LBB0_9:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	136(%rsp), %edx                 # 4-byte Reload
	movl	92(%rsp), %ecx                  # 4-byte Reload
	movl	96(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 160(%rsp)                 # 4-byte Spill
	movl	%eax, 164(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
.LBB0_10:                               # %while.end.1
	movl	164(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	movq	152(%rsp), %rcx                 # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	144(%rsp), %eax                 # 4-byte Reload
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
