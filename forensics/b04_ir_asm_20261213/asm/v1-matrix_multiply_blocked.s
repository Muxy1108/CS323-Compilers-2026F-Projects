	.text
	.file	"v1-matrix_multiply_blocked.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$248, %rsp
	.cfi_def_cfa_offset 256
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 200(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%dl
	movb	%dl, 207(%rsp)                  # 1-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movq	%rax, 208(%rsp)                 # 8-byte Spill
	movslq	%ecx, %rcx
	imulq	$768, %rcx, %rsi                # imm = 0x300
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 216(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 228(%rsp)                 # 4-byte Spill
	movq	%rax, 232(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movb	207(%rsp), %dl                  # 1-byte Reload
	movl	200(%rsp), %ecx                 # 4-byte Reload
	movl	228(%rsp), %esi                 # 4-byte Reload
	movq	232(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 160(%rsp)                 # 8-byte Spill
	movl	%esi, 168(%rsp)                 # 4-byte Spill
	imull	$10, %esi, %esi
	movl	%esi, 172(%rsp)                 # 4-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 176(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 188(%rsp)                 # 4-byte Spill
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	192(%rsp), %rax                 # 8-byte Reload
	movl	188(%rsp), %ecx                 # 4-byte Reload
	movq	176(%rsp), %rdx                 # 8-byte Reload
	movl	172(%rsp), %esi                 # 4-byte Reload
	addl	%ecx, %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 188(%rsp)                 # 4-byte Spill
	movq	%rax, 192(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	216(%rsp), %rdx                 # 8-byte Reload
	movq	160(%rsp), %rax                 # 8-byte Reload
	movl	168(%rsp), %ecx                 # 4-byte Reload
	addl	$1, %ecx
	addq	$768, %rax                      # imm = 0x300
	cmpq	%rdx, %rax
	movl	%ecx, 228(%rsp)                 # 4-byte Spill
	movq	%rax, 232(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
.LBB0_4:                                # %while.end.1
	movb	207(%rsp), %dl                  # 1-byte Reload
	movl	200(%rsp), %ecx                 # 4-byte Reload
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	imulq	$768, %rcx, %rsi                # imm = 0x300
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 136(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 148(%rsp)                 # 4-byte Spill
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_8
.LBB0_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	movb	207(%rsp), %dl                  # 1-byte Reload
	movl	200(%rsp), %ecx                 # 4-byte Reload
	movl	148(%rsp), %esi                 # 4-byte Reload
	movq	152(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	movl	%esi, 108(%rsp)                 # 4-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 124(%rsp)                 # 4-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	128(%rsp), %rax                 # 8-byte Reload
	movl	124(%rsp), %ecx                 # 4-byte Reload
	movq	112(%rsp), %rdx                 # 8-byte Reload
	movl	108(%rsp), %esi                 # 4-byte Reload
	movl	%ecx, %edi
	shll	%edi
	addl	%edi, %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 124(%rsp)                 # 4-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	jne	.LBB0_6
.LBB0_7:                                # %while.end.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movq	136(%rsp), %rdx                 # 8-byte Reload
	movq	96(%rsp), %rax                  # 8-byte Reload
	movl	108(%rsp), %ecx                 # 4-byte Reload
	addl	$1, %ecx
	addq	$768, %rax                      # imm = 0x300
	cmpq	%rdx, %rax
	movl	%ecx, 148(%rsp)                 # 4-byte Spill
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	jne	.LBB0_5
.LBB0_8:                                # %while.end.5
	movq	208(%rsp), %rcx                 # 8-byte Reload
	movb	207(%rsp), %dl                  # 1-byte Reload
	movq	spl.global.product@GOTPCREL(%rip), %rax
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	testb	$1, %dl
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	jne	.LBB0_9
	jmp	.LBB0_14
.LBB0_9:                                # %while.body.8
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_10 Depth 2
                                        #       Child Loop BB0_11 Depth 3
	movb	207(%rsp), %dl                  # 1-byte Reload
	movl	200(%rsp), %ecx                 # 4-byte Reload
	movq	80(%rsp), %rsi                  # 8-byte Reload
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	%rsi, 40(%rsp)                  # 8-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB0_10
	jmp	.LBB0_13
.LBB0_10:                               # %while.body.10
                                        #   Parent Loop BB0_9 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_11 Depth 3
	movb	207(%rsp), %al                  # 1-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	$0, 244(%rsp)
	movl	$0, 240(%rsp)
	testb	$1, %al
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_11:                               # %while.body.12
                                        #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_10 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	movl	200(%rsp), %ecx                 # 4-byte Reload
	movl	28(%rsp), %r8d                  # 4-byte Reload
	movq	40(%rsp), %rsi                  # 8-byte Reload
	movl	240(%rsp), %edx
	movl	244(%rsp), %eax
	movslq	%eax, %rdi
	movl	(%rsi,%rdi,4), %esi
	movq	spl.global.right@GOTPCREL(%rip), %rdi
	movslq	%eax, %r9
	imulq	$768, %r9, %r9                  # imm = 0x300
	addq	%r9, %rdi
	movslq	%r8d, %r8
	imull	(%rdi,%r8,4), %esi
	addl	%esi, %edx
	movl	%edx, 240(%rsp)
	addl	$1, %eax
	movl	%eax, 244(%rsp)
	cmpl	%ecx, %eax
	jl	.LBB0_11
.LBB0_12:                               # %while.end.13
                                        #   in Loop: Header=BB0_10 Depth=2
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	28(%rsp), %ecx                  # 4-byte Reload
	movl	240(%rsp), %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB0_10
.LBB0_13:                               # %while.end.11
                                        #   in Loop: Header=BB0_9 Depth=1
	movq	216(%rsp), %rdx                 # 8-byte Reload
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	addq	$768, %rcx                      # imm = 0x300
	addq	$768, %rax                      # imm = 0x300
	cmpq	%rdx, %rcx
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	jne	.LBB0_9
.LBB0_14:                               # %while.end.9
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	4(%rax), %edi
	callq	write@PLT
	movl	200(%rsp), %ecx                 # 4-byte Reload
	subl	$1, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movq	spl.global.product@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	imulq	$768, %rcx, %rcx                # imm = 0x300
	addq	%rcx, %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movl	(%rax), %edi
	callq	write@PLT
	movq	(%rsp), %rcx                    # 8-byte Reload
                                        # kill: def $edx killed $eax
	movl	12(%rsp), %eax                  # 4-byte Reload
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$248, %rsp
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
