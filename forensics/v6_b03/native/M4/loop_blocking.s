	.text
	.file	"loop_blocking.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	callq	read@PLT
	movl	%eax, %esi
	movl	%esi, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movslq	%esi, %rdi
	shlq	$2, %rdi
	movq	%rcx, %rdx
	addq	%rdi, %rdx
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	xorl	%edx, %edx
	cmpl	%esi, %edx
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	36(%rsp), %r8d                  # 4-byte Reload
	movq	24(%rsp), %rsi                  # 8-byte Reload
	movl	%r8d, %edx
	addl	$1, %edx
	movl	%edx, (%rcx)
	movl	%edx, %edi
	addl	%r8d, %edi
	movl	%edi, (%rax)
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jne	.LBB0_1
.LBB0_2:                                # %while.end.1
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	subl	$1, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	(%rsp), %eax                    # 4-byte Reload
	movq	spl.global.right@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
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
