	.text
	.file	"recurrence_index_wrap.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	callq	read@PLT
	movl	%eax, %edx
	movl	%edx, 8(%rsp)                   # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$9, (%rax)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$20, 4(%rax)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$33, 8(%rax)
	movl	$2147483647, %ecx               # imm = 0x7FFFFFFF
	xorl	%eax, %eax
	cmpl	%edx, %eax
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	8(%rsp), %esi                   # 4-byte Reload
	movl	%edx, %r8d
	subl	$2147483647, %r8d               # imm = 0x7FFFFFFF
	movq	spl.global.data@GOTPCREL(%rip), %rdi
	movslq	%r8d, %r8
	addl	(%rdi,%r8,4), %eax
	addl	$1, %edx
	addl	$1, %ecx
	cmpl	%esi, %ecx
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	20(%rsp), %edi                  # 4-byte Reload
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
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
	.zero	16
	.size	spl.global.data, 16

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.data
