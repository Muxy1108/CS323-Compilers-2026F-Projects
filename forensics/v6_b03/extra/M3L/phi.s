	.text
	.file	"phi.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	$7, (%rax)
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	4(%rsp), %edx                   # 4-byte Reload
	movq	8(%rsp), %rsi                   # 8-byte Reload
	addl	(%rsi), %eax
	movl	%ecx, %edi
	shrl	$31, %edi
	movl	%ecx, %esi
	addl	%edi, %esi
	andl	$-2, %esi
	movl	%ecx, %edi
	subl	%esi, %edi
	movq	spl.global.a@GOTPCREL(%rip), %rsi
	movslq	%edi, %rdi
	movl	%ecx, (%rsi,%rdi,4)
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	20(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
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
	.zero	16
	.size	spl.global.a, 16

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.a
