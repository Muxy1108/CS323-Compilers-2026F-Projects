	.text
	.file	"mixed.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$264, %rsp                      # imm = 0x108
	.cfi_def_cfa_offset 272
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 224(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%dl
	movb	%dl, 231(%rsp)                  # 1-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movq	%rax, 232(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 244(%rsp)                 # 4-byte Spill
	movq	%rax, 248(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movb	231(%rsp), %dl                  # 1-byte Reload
	movl	224(%rsp), %ecx                 # 4-byte Reload
	movl	244(%rsp), %esi                 # 4-byte Reload
	movq	248(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 184(%rsp)                 # 8-byte Spill
	movl	%esi, 192(%rsp)                 # 4-byte Spill
	imull	$10, %esi, %esi
	movl	%esi, 196(%rsp)                 # 4-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 200(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 212(%rsp)                 # 4-byte Spill
	movq	%rax, 216(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	216(%rsp), %rax                 # 8-byte Reload
	movl	212(%rsp), %ecx                 # 4-byte Reload
	movq	200(%rsp), %rdx                 # 8-byte Reload
	movl	196(%rsp), %esi                 # 4-byte Reload
	addl	%ecx, %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 212(%rsp)                 # 4-byte Spill
	movq	%rax, 216(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	224(%rsp), %edx                 # 4-byte Reload
	movq	184(%rsp), %rax                 # 8-byte Reload
	movl	192(%rsp), %ecx                 # 4-byte Reload
	addl	$1, %ecx
	addq	$768, %rax                      # imm = 0x300
	cmpl	%edx, %ecx
	movl	%ecx, 244(%rsp)                 # 4-byte Spill
	movq	%rax, 248(%rsp)                 # 8-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movb	231(%rsp), %dl                  # 1-byte Reload
	movq	spl.global.right@GOTPCREL(%rip), %rax
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 172(%rsp)                 # 4-byte Spill
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_8
.LBB0_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	movb	231(%rsp), %dl                  # 1-byte Reload
	movl	224(%rsp), %ecx                 # 4-byte Reload
	movl	172(%rsp), %esi                 # 4-byte Reload
	movq	176(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	movl	%esi, 140(%rsp)                 # 4-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 156(%rsp)                 # 4-byte Spill
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	160(%rsp), %rax                 # 8-byte Reload
	movl	156(%rsp), %ecx                 # 4-byte Reload
	movq	144(%rsp), %rdx                 # 8-byte Reload
	movl	140(%rsp), %esi                 # 4-byte Reload
	movl	%ecx, %edi
	shll	%edi
	addl	%edi, %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 156(%rsp)                 # 4-byte Spill
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	jne	.LBB0_6
.LBB0_7:                                # %while.end.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	224(%rsp), %edx                 # 4-byte Reload
	movq	128(%rsp), %rax                 # 8-byte Reload
	movl	140(%rsp), %ecx                 # 4-byte Reload
	addl	$1, %ecx
	addq	$768, %rax                      # imm = 0x300
	cmpl	%edx, %ecx
	movl	%ecx, 172(%rsp)                 # 4-byte Spill
	movq	%rax, 176(%rsp)                 # 8-byte Spill
	jl	.LBB0_5
.LBB0_8:                                # %while.end.5
	movq	232(%rsp), %rcx                 # 8-byte Reload
	movb	231(%rsp), %sil                 # 1-byte Reload
	movq	spl.global.product@GOTPCREL(%rip), %rax
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	xorl	%edx, %edx
	testb	$1, %sil
	movl	%edx, 108(%rsp)                 # 4-byte Spill
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	jne	.LBB0_9
	jmp	.LBB0_14
.LBB0_9:                                # %while.body.8
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_10 Depth 2
                                        #       Child Loop BB0_11 Depth 3
	movb	231(%rsp), %dl                  # 1-byte Reload
	movl	224(%rsp), %ecx                 # 4-byte Reload
	movl	108(%rsp), %esi                 # 4-byte Reload
	movq	112(%rsp), %rdi                 # 8-byte Reload
	movq	120(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movq	%rdi, 56(%rsp)                  # 8-byte Spill
	movl	%esi, 68(%rsp)                  # 4-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	jne	.LBB0_10
	jmp	.LBB0_13
.LBB0_10:                               # %while.body.10
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_11 Depth 3
	movb	231(%rsp), %al                  # 1-byte Reload
	movl	84(%rsp), %ecx                  # 4-byte Reload
	movq	88(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	$0, 260(%rsp)
	movl	$0, 256(%rsp)
	testb	$1, %al
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_11:                               # %while.body.12
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movl	224(%rsp), %ecx                 # 4-byte Reload
	movl	44(%rsp), %r8d                  # 4-byte Reload
	movq	56(%rsp), %rsi                  # 8-byte Reload
	movl	256(%rsp), %edx
	movl	260(%rsp), %eax
	movslq	%eax, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%eax, %r9
	imulq	$768, %r9, %r9                  # imm = 0x300
	addq	%r9, %rdi
	movslq	%r8d, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %edx
	movl	%edx, 256(%rsp)
	addl	$1, %eax
	movl	%eax, 260(%rsp)
	cmpl	%ecx, %eax
	jl	.LBB0_11
.LBB0_12:                               # %while.end.13
                                        #   in Loop: Header=BB0_10 Depth=2
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movl	256(%rsp), %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	jne	.LBB0_10
.LBB0_13:                               # %while.end.11
                                        #   in Loop: Header=BB0_9 Depth=1
	movl	224(%rsp), %esi                 # 4-byte Reload
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movl	68(%rsp), %edx                  # 4-byte Reload
	addl	$1, %edx
	addq	$768, %rcx                      # imm = 0x300
	addq	$768, %rax                      # imm = 0x300
	cmpl	%esi, %edx
	movl	%edx, 108(%rsp)                 # 4-byte Spill
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	jl	.LBB0_9
.LBB0_14:                               # %while.end.9
	movq	96(%rsp), %rax                  # 8-byte Reload
	movl	4(%rax), %edi
	callq	write@PLT
	movl	224(%rsp), %ecx                 # 4-byte Reload
	subl	$1, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movq	spl.global.product@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	imulq	$768, %rcx, %rcx                # imm = 0x300
	addq	%rcx, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movl	(%rax), %edi
	callq	write@PLT
	movq	8(%rsp), %rcx                   # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	20(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	movl	%eax, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 28(%rsp)                  # 4-byte Spill
.LBB0_15:                               # %while.body.14
                                        # =>This Inner Loop Header: Depth=1
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	224(%rsp), %esi                 # 4-byte Reload
	movl	%ecx, %edx
	imull	%esi, %edx
	addl	%edx, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	addl	$1, %ecx
	cmpl	$3000000, %ecx                  # imm = 0x2DC6C0
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jl	.LBB0_15
# %bb.16:                               # %while.end.15
	movl	4(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$264, %rsp                      # imm = 0x108
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.left,@object         # @spl.global.left
	.bss
	.globl	spl.global.left
	.p2align	4, 0x0
spl.global.left:
	.zero	147456
	.size	spl.global.left, 147456

	.type	spl.global.right,@object        # @spl.global.right
	.globl	spl.global.right
	.p2align	4, 0x0
spl.global.right:
	.zero	147456
	.size	spl.global.right, 147456

	.type	spl.global.product,@object      # @spl.global.product
	.globl	spl.global.product
	.p2align	4, 0x0
spl.global.product:
	.zero	147456
	.size	spl.global.product, 147456

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.left
	.addrsig_sym spl.global.right
	.addrsig_sym spl.global.product
