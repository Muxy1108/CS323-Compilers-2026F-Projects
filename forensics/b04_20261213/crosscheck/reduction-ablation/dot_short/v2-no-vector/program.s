	.text
	.file	"program.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$88, %rsp
	.cfi_def_cfa_offset 96
	callq	read@PLT
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movq	%rcx, %rax
	addq	$16384, %rax                    # imm = 0x4000
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	xorl	%edx, %edx
	movl	%edx, 68(%rsp)                  # 4-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movl	68(%rsp), %edx                  # 4-byte Reload
	movq	56(%rsp), %rsi                  # 8-byte Reload
	movl	%edx, (%rcx)
	movl	%edx, (%rax)
	addl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 68(%rsp)                  # 4-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 39(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_4 Depth 2
	movb	39(%rsp), %dl                   # 1-byte Reload
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %eax                  # 4-byte Reload
	movl	28(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_7
	jmp	.LBB0_8
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	48(%rsp), %edx                  # 4-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	32(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	44(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$88, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %partial.46
                                        #   in Loop: Header=BB0_4 Depth=2
	.cfi_def_cfa_offset 96
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %edi                  # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rdx
	movslq	%edi, %rsi
	movl	(%rdx,%rsi,4), %edx
	movq	spl.global.right@GOTPCREL(%rip), %rsi
	movslq	%edi, %rdi
	imull	(%rsi,%rdi,4), %edx
	addl	%edx, %eax
	movq	spl.global.left@GOTPCREL(%rip), %rdx
	movslq	%ecx, %rsi
	movl	(%rdx,%rsi,4), %edx
	movq	spl.global.right@GOTPCREL(%rip), %rsi
	movslq	%ecx, %rdi
	imull	(%rsi,%rdi,4), %edx
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	jmp	.LBB0_4
.LBB0_8:                                # %partial.47
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jge	.LBB0_5
# %bb.9:                                # %partial.48
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	12(%rsp), %esi                  # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movslq	%esi, %rdx
	movl	(%rcx,%rdx,4), %ecx
	movq	spl.global.right@GOTPCREL(%rip), %rdx
	movslq	%esi, %rsi
	imull	(%rdx,%rsi,4), %ecx
	addl	%ecx, %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB0_5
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
