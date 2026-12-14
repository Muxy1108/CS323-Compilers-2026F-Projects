	.text
	.file	"join.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	movl	$0, 36(%rsp)
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jge	.LBB0_5
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	36(%rsp), %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	jne	.LBB0_3
# %bb.2:                                # %if.then.2
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	addl	%edx, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB0_4
.LBB0_3:                                # %if.else.4
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	subl	%edx, %ecx
	movl	%ecx, (%rax)
.LBB0_4:                                # %if.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movq	24(%rsp), %rsi                  # 8-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	(%rsi), %eax
	addl	$1, %ecx
	movl	%ecx, 36(%rsp)
	cmpl	%edx, %ecx
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_5:                                # %while.end.1
	movl	32(%rsp), %edi                  # 4-byte Reload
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

	.type	spl.global.global,@object       # @spl.global.global
	.globl	spl.global.global
	.p2align	2, 0x0
spl.global.global:
	.long	0                               # 0x0
	.size	spl.global.global, 4

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.a
