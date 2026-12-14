	.text
	.file	"micro_local.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %esi                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movq	16(%rsp), %rdi                  # 8-byte Reload
	movl	%esi, 8(%rsp)                   # 4-byte Spill
	movl	%esi, %eax
	addl	$1, %eax
	movl	%eax, (%rdi)
	movl	%esi, %r8d
	addl	$2, %r8d
	movl	%r8d, (%rdi)
	movl	%esi, %r8d
	addl	$3, %r8d
	movl	%r8d, (%rdi)
	movl	%esi, %r8d
	addl	$4, %r8d
	movl	%r8d, (%rdi)
	movl	%esi, %edi
	addl	$5, %edi
	movl	%edi, (%rdx)
	movl	%esi, %edi
	addl	$6, %edi
	movl	%edi, (%rdx)
	movl	%esi, %edi
	addl	$7, %edi
	movl	%edi, (%rdx)
	addl	$8, %esi
	movl	%esi, (%rdx)
	cmpl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	2, 0x0
spl.global.a:
	.zero	8
	.size	spl.global.a, 8

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.a
