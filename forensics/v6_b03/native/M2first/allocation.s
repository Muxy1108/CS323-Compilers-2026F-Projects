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
	movl	-4(%rbp), %r9d                  # 4-byte Reload
	movl	-8(%rbp), %ecx                  # 4-byte Reload
	movl	-12(%rbp), %edx                 # 4-byte Reload
	movq	%rsp, %rsi
	movq	%rsp, %rdi
	addq	$-4096, %rdi                    # imm = 0xF000
	movq	%rdi, %rsp
	movq	%rsp, %rax
	addq	$-16, %rax
	movq	%rax, %rsp
	movl	%ecx, (%rax)
	movl	%r9d, 4(%rax)
	movl	%ecx, %r8d
	sarl	$31, %r8d
	andl	$1023, %r8d                     # imm = 0x3FF
	movl	%ecx, %eax
	addl	%r8d, %eax
	andl	$-1024, %eax                    # imm = 0xFC00
	movl	%ecx, %r8d
	subl	%eax, %r8d
	movl	%ecx, %eax
	addl	%r9d, %eax
	movslq	%r8d, %r8
	movl	%eax, (%rdi,%r8,4)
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
