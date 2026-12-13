	.text
	.file	"v1-dot_product.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$104, %rsp
	.cfi_def_cfa_offset 112
	callq	read@PLT
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movq	%rcx, 56(%rsp)                  # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	movq	%rcx, %rdx
	addq	$16384, %rdx                    # imm = 0x4000
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	xorl	%edx, %edx
	movl	%edx, 84(%rsp)                  # 4-byte Spill
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)                  # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movl	84(%rsp), %edx                  # 4-byte Reload
	movq	72(%rsp), %rsi                  # 8-byte Reload
	movl	%edx, (%rcx)
	movl	%edx, (%rax)
	addl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 84(%rsp)                  # 4-byte Spill
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	xorl	%esi, %esi
	cmpl	%edx, %esi
	setl	%sil
	movb	%sil, 31(%rsp)                  # 1-byte Spill
	movslq	%edx, %rdx
	shlq	$2, %rdx
	addq	%rdx, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	56(%rsp), %rcx                  # 8-byte Reload
	movb	31(%rsp), %sil                  # 1-byte Reload
	movl	40(%rsp), %edi                  # 4-byte Reload
	movl	44(%rsp), %edx                  # 4-byte Reload
	movl	%edi, (%rsp)                    # 4-byte Spill
	testb	$1, %sil
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	16(%rsp), %rax                  # 8-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movl	4(%rsp), %edx                   # 4-byte Reload
	movq	32(%rsp), %rsi                  # 8-byte Reload
	movl	(%rcx), %edi
	imull	(%rax), %edi
	addl	%edi, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	jne	.LBB0_4
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	48(%rsp), %edx                  # 4-byte Reload
	movl	(%rsp), %ecx                    # 4-byte Reload
	movl	4(%rsp), %eax                   # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	44(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$104, %rsp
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
	.zero	16384
	.size	spl.global.left, 16384

	.type	spl.global.right,@object        # @spl.global.right
	.globl	spl.global.right
	.p2align	4, 0x0
spl.global.right:
	.zero	16384
	.size	spl.global.right, 16384

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.left
	.addrsig_sym spl.global.right
