	.text
	.file	"fixed_unroll.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$72, %rsp
	.cfi_def_cfa_offset 80
	callq	read@PLT
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jge	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movl	64(%rsp), %esi                  # 4-byte Reload
	movl	68(%rsp), %edx                  # 4-byte Reload
	movl	%esi, 16(%rsp)                  # 4-byte Spill
	movl	%esi, %edi
	shrl	$31, %edi
	movl	%esi, %eax
	addl	%edi, %eax
	andl	$-2, %eax
	movl	%esi, %edi
	subl	%eax, %edi
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movslq	%edi, %rdi
	shlq	$4, %rdi
	addq	%rdi, %rax
	addl	%esi, %ecx
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movq	%rax, %rcx
	addq	$16, %rcx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%edx, 32(%rsp)                  # 4-byte Spill
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movq	%rax, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	36(%rsp), %edx                  # 4-byte Reload
	movl	32(%rsp), %esi                  # 4-byte Reload
	movq	24(%rsp), %rdi                  # 8-byte Reload
	movl	20(%rsp), %r8d                  # 4-byte Reload
	addl	%edx, %r8d
	movl	%r8d, (%rcx)
	addl	(%rax), %esi
	movl	%esi, 12(%rsp)                  # 4-byte Spill
	addl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rdi, %rcx
	movl	%esi, 32(%rsp)                  # 4-byte Spill
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jne	.LBB0_2
# %bb.3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	56(%rsp), %edx                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 64(%rsp)                  # 4-byte Spill
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movl	68(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	28(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$72, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.matrix,@object       # @spl.global.matrix
	.bss
	.globl	spl.global.matrix
	.p2align	4, 0x0
spl.global.matrix:
	.zero	32
	.size	spl.global.matrix, 32

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.matrix
