	.text
	.file	"stencil_rect.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$104, %rsp
	.cfi_def_cfa_offset 112
	callq	read@PLT
	movl	%eax, 76(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	72(%rsp), %esi                  # 4-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, %edx
	movl	%edx, 80(%rsp)                  # 4-byte Spill
	movl	$1, %eax
	cmpl	%esi, %eax
	setl	%al
	movb	%al, 86(%rsp)                   # 1-byte Spill
	movl	$1, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 87(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jge	.LBB0_9
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
                                        #       Child Loop BB0_3 Depth 3
	movb	86(%rsp), %cl                   # 1-byte Reload
	movl	88(%rsp), %edx                  # 4-byte Reload
	movl	92(%rsp), %eax                  # 4-byte Reload
	movl	%edx, 64(%rsp)                  # 4-byte Spill
	movl	$1, 100(%rsp)
	testb	$1, %cl
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_8
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_3 Depth 3
	movb	87(%rsp), %cl                   # 1-byte Reload
	movl	68(%rsp), %eax                  # 4-byte Reload
	movl	$1, 96(%rsp)
	movl	100(%rsp), %r9d
	movl	%r9d, 12(%rsp)                  # 4-byte Spill
	movl	100(%rsp), %r8d
	movl	%r9d, %edi
	subl	$1, %edi
	movq	spl.global.a@GOTPCREL(%rip), %rdx
	movslq	%r9d, %rsi
	imulq	$536, %rsi, %rsi                # imm = 0x218
	addq	%rsi, %rdx
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movl	%r9d, %esi
	addl	$1, %esi
	movq	spl.global.c@GOTPCREL(%rip), %rdx
	movslq	%r9d, %r9
	imulq	$536, %r9, %r9                  # imm = 0x218
	addq	%r9, %rdx
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	spl.global.c@GOTPCREL(%rip), %rdx
	movslq	%r8d, %r8
	imulq	$536, %r8, %r8                  # imm = 0x218
	addq	%r8, %rdx
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rdx
	movslq	%edi, %rdi
	imulq	$536, %rdi, %rdi                # imm = 0x218
	addq	%rdi, %rdx
	movq	%rdx, 40(%rsp)                  # 8-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rdx
	movslq	%esi, %rsi
	imulq	$536, %rsi, %rsi                # imm = 0x218
	addq	%rsi, %rdx
	movq	%rdx, 48(%rsp)                  # 8-byte Spill
	testb	$1, %cl
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	jne	.LBB0_3
	jmp	.LBB0_7
.LBB0_3:                                # %while.body.4
                                        #   Parent Loop BB0_1 Depth=1
                                        #     Parent Loop BB0_2 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movl	12(%rsp), %eax                  # 4-byte Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movl	64(%rsp), %esi                  # 4-byte Reload
	movq	48(%rsp), %rdi                  # 8-byte Reload
	movq	16(%rsp), %r9                   # 8-byte Reload
	movq	40(%rsp), %r8                   # 8-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movl	96(%rsp), %ecx
	movslq	%ecx, %r10
	movl	(%r8,%r10,4), %r8d
	movl	%ecx, %r10d
	subl	$1, %r10d
	movslq	%r10d, %r10
	addl	(%r9,%r10,4), %r8d
	movl	%ecx, %r10d
	addl	$1, %r10d
	movslq	%r10d, %r10
	addl	(%r9,%r10,4), %r8d
	movslq	%ecx, %r9
	addl	(%rdi,%r9,4), %r8d
	addl	%esi, %r8d
	movl	%r8d, 8(%rsp)                   # 4-byte Spill
	movq	spl.global.b@GOTPCREL(%rip), %rsi
	movslq	%ecx, %rdi
	imulq	$536, %rdi, %rdi                # imm = 0x218
	addq	%rdi, %rsi
	movslq	%eax, %rdi
	movl	%r8d, (%rsi,%rdi,4)
	movslq	%eax, %rdi
	imull	$3, (%rsi,%rdi,4), %edi
	movslq	%ecx, %rsi
	movl	%edi, (%rdx,%rsi,4)
	addl	%ecx, %eax
	movslq	%eax, %rcx
	movabsq	$2863311531, %rdx               # imm = 0xAAAAAAAB
	imulq	%rdx, %rcx
	sarq	$33, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	movl	%eax, %edx
	sarl	$31, %edx
	subl	%edx, %ecx
	imull	$3, %ecx, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	jne	.LBB0_5
# %bb.4:                                # %if.then.6
                                        #   in Loop: Header=BB0_3 Depth=3
	movl	64(%rsp), %esi                  # 4-byte Reload
	movl	100(%rsp), %edi
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movslq	%edi, %rcx
	imulq	$536, %rcx, %rcx                # imm = 0x218
	addq	%rcx, %rax
	movl	96(%rsp), %ecx
	movq	spl.global.c@GOTPCREL(%rip), %rdx
	movslq	%edi, %rdi
	imulq	$536, %rdi, %rdi                # imm = 0x218
	addq	%rdi, %rdx
	movslq	%ecx, %rdi
	movl	(%rdx,%rdi,4), %edx
	movslq	%ecx, %rdi
	subl	%esi, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_6
.LBB0_5:                                # %if.else.8
                                        #   in Loop: Header=BB0_3 Depth=3
	movl	4(%rsp), %esi                   # 4-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movslq	100(%rsp), %rcx
	imulq	$536, %rcx, %rcx                # imm = 0x218
	addq	%rcx, %rax
	movl	96(%rsp), %ecx
	addl	%esi, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
.LBB0_6:                                # %if.end.7
                                        #   in Loop: Header=BB0_3 Depth=3
	movl	80(%rsp), %edx                  # 4-byte Reload
	movq	32(%rsp), %rsi                  # 8-byte Reload
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	96(%rsp), %ecx
	movslq	%ecx, %rdi
	addl	(%rsi,%rdi,4), %eax
	addl	$1, %ecx
	movl	%ecx, 96(%rsp)
	cmpl	%edx, %ecx
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_7:                                # %while.end.5
                                        #   in Loop: Header=BB0_2 Depth=2
	movl	72(%rsp), %edx                  # 4-byte Reload
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	100(%rsp), %ecx
	addl	$1, %ecx
	movl	%ecx, 100(%rsp)
	cmpl	%edx, %ecx
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jl	.LBB0_2
.LBB0_8:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	76(%rsp), %edx                  # 4-byte Reload
	movl	64(%rsp), %ecx                  # 4-byte Reload
	movl	68(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_9:                                # %while.end.1
	movl	92(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movl	72(%rsp), %edx                  # 4-byte Reload
                                        # kill: def $ecx killed $eax
	movl	80(%rsp), %eax                  # 4-byte Reload
	subl	$1, %edx
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%edx, %rdx
	imulq	$536, %rdx, %rdx                # imm = 0x218
	addq	%rdx, %rcx
	subl	$1, %eax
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
	.zero	70752
	.size	spl.global.a, 70752

	.type	spl.global.b,@object            # @spl.global.b
	.globl	spl.global.b
	.p2align	4, 0x0
spl.global.b:
	.zero	70752
	.size	spl.global.b, 70752

	.type	spl.global.c,@object            # @spl.global.c
	.globl	spl.global.c
	.p2align	4, 0x0
spl.global.c:
	.zero	70752
	.size	spl.global.c, 70752

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
	.addrsig_sym spl.global.c
