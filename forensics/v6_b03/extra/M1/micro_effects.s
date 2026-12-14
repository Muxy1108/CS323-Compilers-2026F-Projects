	.text
	.file	"micro_effects.ll"
	.globl	spl.fn.update                   # -- Begin function spl.fn.update
	.p2align	4, 0x90
	.type	spl.fn.update,@function
spl.fn.update:                          # @spl.fn.update
	.cfi_startproc
# %bb.0:                                # %entry
	movq	%rdi, -16(%rsp)                 # 8-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	movl	%esi, %ecx
	shrl	$31, %ecx
	movl	%esi, %eax
	addl	%ecx, %eax
	andl	$-2, %eax
	subl	%eax, %esi
	cmpl	$0, %esi
	je	.LBB0_2
# %bb.1:                                # %if.then.0
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, (%rax)
	jmp	.LBB0_3
.LBB0_2:                                # %if.else.2
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 4(%rax)
.LBB0_3:                                # %if.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	retq
.Lfunc_end0:
	.size	spl.fn.update, .Lfunc_end0-spl.fn.update
	.cfi_endproc
                                        # -- End function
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
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	32(%rsp), %esi                  # 4-byte Reload
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%esi, 12(%rsp)                  # 4-byte Spill
	movl	%esi, (%rax)
	movq	spl.global.b@GOTPCREL(%rip), %rdi
	callq	spl.fn.update@PLT
	movq	24(%rsp), %rsi                  # 8-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
                                        # kill: def $edi killed $eax
	movl	16(%rsp), %eax                  # 4-byte Reload
	addl	(%rsi), %eax
	addl	(%rsi), %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jl	.LBB1_1
.LBB1_2:                                # %while.end.1
	movl	36(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.b@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.b@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	2, 0x0
spl.global.a:
	.zero	8
	.size	spl.global.a, 8

	.type	spl.global.b,@object            # @spl.global.b
	.globl	spl.global.b
	.p2align	2, 0x0
spl.global.b:
	.zero	8
	.size	spl.global.b, 8

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.update
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
