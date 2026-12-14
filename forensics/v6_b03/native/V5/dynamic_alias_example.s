	.text
	.file	"dynamic_alias_example.spl.ll"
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
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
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
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	%ecx, %edi
	shrl	$31, %edi
	movl	%ecx, %esi
	addl	%edi, %esi
	andl	$-2, %esi
	movl	%ecx, %r8d
	subl	%esi, %r8d
	movq	spl.global.data@GOTPCREL(%rip), %rsi
	movslq	%r8d, %rdi
	movl	%ecx, (%rsi,%rdi,4)
	movl	%ecx, %r9d
	addl	$10, %r9d
	movq	spl.global.data@GOTPCREL(%rip), %rsi
	movslq	%r8d, %rdi
	movl	%r9d, (%rsi,%rdi,4)
	movq	spl.global.data@GOTPCREL(%rip), %rsi
	movslq	%r8d, %rdi
	movl	(%rsi,%rdi,4), %edi
	movq	spl.global.data@GOTPCREL(%rip), %rsi
	movslq	%r8d, %r8
	movl	(%rsi,%r8,4), %esi
	addl	%edi, %eax
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	20(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.data,@object         # @spl.global.data
	.bss
	.globl	spl.global.data
	.p2align	2, 0x0
spl.global.data:
	.zero	8
	.size	spl.global.data, 8

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.data
