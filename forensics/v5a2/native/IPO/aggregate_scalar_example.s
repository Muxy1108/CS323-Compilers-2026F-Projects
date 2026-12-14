	.text
	.file	"aggregate_scalar_example.spl.ll"
	.globl	spl.fn.pick                     # -- Begin function spl.fn.pick
	.p2align	4, 0x90
	.type	spl.fn.pick,@function
spl.fn.pick:                            # @spl.fn.pick
	.cfi_startproc
# %bb.0:                                # %entry
	movl	$8, -4(%rsp)
	cmpl	$0, %edi
	je	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	$1, -8(%rsp)
	jmp	.LBB0_3
.LBB0_2:                                # %if.else.2
	movl	$2, -8(%rsp)
.LBB0_3:                                # %if.end.1
	movl	-8(%rsp), %eax
	movl	-4(%rsp), %edx
	retq
.Lfunc_end0:
	.size	spl.fn.pick, .Lfunc_end0-spl.fn.pick
	.cfi_endproc
                                        # -- End function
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
	subq	$80, %rsp
	callq	read@PLT
	movl	%eax, -40(%rbp)                 # 4-byte Spill
	movl	$0, -4(%rbp)
	cmpl	$0, %eax
	setg	%al
	movb	%al, -33(%rbp)                  # 1-byte Spill
	testb	$1, %al
	jne	.LBB1_1
	jmp	.LBB1_2
.LBB1_1:                                # %if.then.0
	movl	$4, -8(%rbp)
	jmp	.LBB1_3
.LBB1_2:                                # %if.else.2
	movl	$7, -8(%rbp)
.LBB1_3:                                # %if.end.1
	movl	-40(%rbp), %ecx                 # 4-byte Reload
	movl	-4(%rbp), %eax
	leaq	-20(%rbp), %rdx
	addq	$8, %rdx
	addq	$4, %rdx
	movq	%rdx, -48(%rbp)                 # 8-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB1_8
.LBB1_4:                                # %while.body.3
                                        # =>This Inner Loop Header: Depth=1
	movq	%rsp, %rax
	movq	%rax, -72(%rbp)                 # 8-byte Spill
	movq	%rsp, %rax
	addq	$-16, %rax
	movq	%rax, -64(%rbp)                 # 8-byte Spill
	movq	%rax, %rsp
	movq	%rsp, %rax
	addq	$-16, %rax
	movq	%rax, -56(%rbp)                 # 8-byte Spill
	movq	%rax, %rsp
	movl	-4(%rbp), %eax
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	je	.LBB1_6
# %bb.5:                                # %if.then.5
                                        #   in Loop: Header=BB1_4 Depth=1
	movq	-64(%rbp), %rax                 # 8-byte Reload
	movl	-4(%rbp), %ecx
	addl	$2, %ecx
	movl	%ecx, (%rax)
	jmp	.LBB1_7
.LBB1_6:                                # %if.else.7
                                        #   in Loop: Header=BB1_4 Depth=1
	movq	-64(%rbp), %rax                 # 8-byte Reload
	movl	-4(%rbp), %ecx
	addl	$1, %ecx
	movl	%ecx, (%rax)
.LBB1_7:                                # %if.end.6
                                        #   in Loop: Header=BB1_4 Depth=1
	movl	-40(%rbp), %ecx                 # 4-byte Reload
	movq	-72(%rbp), %rdx                 # 8-byte Reload
	movq	-48(%rbp), %rax                 # 8-byte Reload
	movq	-56(%rbp), %rdi                 # 8-byte Reload
	movq	-64(%rbp), %rsi                 # 8-byte Reload
	movl	(%rax), %r8d
	movl	%r8d, 4(%rsi)
	movl	(%rsi), %r8d
	movl	%r8d, (%rdi)
	movl	4(%rsi), %esi
	movl	%esi, 4(%rdi)
	movl	(%rdi), %esi
	addl	4(%rdi), %esi
	movl	%esi, (%rax)
	movl	-4(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -4(%rbp)
	movq	%rdx, %rsp
	cmpl	%ecx, %eax
	jl	.LBB1_4
.LBB1_8:                                # %while.end.4
	movb	-33(%rbp), %al                  # 1-byte Reload
	movzbl	%al, %edi
	andl	$1, %edi
	callq	spl.fn.pick@PLT
	movl	%eax, %ecx
	movq	-48(%rbp), %rax                 # 8-byte Reload
	movl	%edx, -28(%rbp)
	movl	%ecx, -32(%rbp)
	movl	(%rax), %edi
	callq	write@PLT
	movl	-32(%rbp), %edi
	addl	-28(%rbp), %edi
	callq	write@PLT
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.pick
