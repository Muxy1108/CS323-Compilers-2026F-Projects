	.text
	.file	"allocation.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, -12(%rbp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, -8(%rbp)                  # 4-byte Spill
	movl	%eax, -4(%rbp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-4(%rbp), %r8d                  # 4-byte Reload
	movl	-8(%rbp), %ecx                  # 4-byte Reload
	movl	-12(%rbp), %edx                 # 4-byte Reload
	movq	%rsp, %rsi
	movq	%rsp, %rax
	addq	$-4096, %rax                    # imm = 0xF000
	movq	%rax, %rsp
	movq	%rsp, %rdi
	addq	$-16, %rdi
	movq	%rdi, %rsp
	movl	%ecx, (%rdi)
	movl	%r8d, 4(%rdi)
	movl	%ecx, %edi
	sarl	$31, %edi
	andl	$1023, %edi                     # imm = 0x3FF
	movl	%ecx, %r9d
	addl	%edi, %r9d
	andl	$-1024, %r9d                    # imm = 0xFC00
	movl	%ecx, %edi
	subl	%r9d, %edi
	movl	%ecx, %r9d
	addl	%r8d, %r9d
	movslq	%edi, %r8
	movl	%r9d, (%rax,%r8,4)
	movslq	%edi, %rdi
	movl	(%rax,%rdi,4), %eax
	addl	$1, %ecx
	movq	%rsi, %rsp
	cmpl	%edx, %ecx
	movl	%ecx, -8(%rbp)                  # 4-byte Spill
	movl	%eax, -4(%rbp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	-4(%rbp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
