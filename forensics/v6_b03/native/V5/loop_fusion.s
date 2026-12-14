	.text
	.file	"loop_fusion.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$88, %rsp
	.cfi_def_cfa_offset 96
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%dl
	movb	%dl, 55(%rsp)                   # 1-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	80(%rsp), %rax                  # 8-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	addl	$1, %ecx
	movl	%ecx, (%rax)
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jne	.LBB0_1
.LBB0_2:                                # %while.end.1
	movb	55(%rsp), %dl                   # 1-byte Reload
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB0_3
	jmp	.LBB0_4
.LBB0_3:                                # %while.body.2
                                        # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movl	%ecx, %esi
	addl	$2, %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB0_3
.LBB0_4:                                # %while.end.3
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	48(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	12(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.right@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$88, %rsp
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
	.zero	4000000
	.size	spl.global.left, 4000000

	.type	spl.global.right,@object        # @spl.global.right
	.globl	spl.global.right
	.p2align	4, 0x0
spl.global.right:
	.zero	4000000
	.size	spl.global.right, 4000000

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.left
	.addrsig_sym spl.global.right
