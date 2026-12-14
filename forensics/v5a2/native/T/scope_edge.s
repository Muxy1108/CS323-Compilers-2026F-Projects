	.text
	.file	"scope_edge.spl.ll"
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
	subq	$32, %rsp
	callq	read@PLT
	movl	%eax, -16(%rbp)                 # 4-byte Spill
	callq	read@PLT
	movl	-16(%rbp), %ecx                 # 4-byte Reload
	movl	%eax, -12(%rbp)                 # 4-byte Spill
	movl	$0, -4(%rbp)
	movl	$0, -8(%rbp)
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	jge	.LBB0_7
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-4(%rbp), %eax
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	jne	.LBB0_5
# %bb.2:                                # %if.then.2
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-12(%rbp), %ecx                 # 4-byte Reload
	movq	%rsp, %rax
	movq	%rax, -32(%rbp)                 # 8-byte Spill
	movq	%rsp, %rdx
	addq	$-1400000, %rdx                 # imm = 0xFFEAA340
	movq	%rdx, %rsp
	movl	-4(%rbp), %eax
	movslq	%eax, %rsi
	movabsq	$2216757315, %rdi               # imm = 0x84210843
	imulq	%rdi, %rsi
	sarq	$36, %rsi
                                        # kill: def $esi killed $esi killed $rsi
	movl	%eax, %edi
	sarl	$31, %edi
	subl	%edi, %esi
	imull	$31, %esi, %edi
	movl	%eax, %esi
	subl	%edi, %esi
	movslq	%esi, %r8
	shlq	$2, %r8
	movq	%rdx, %rdi
	addq	%r8, %rdi
	movq	%rdi, -24(%rbp)                 # 8-byte Spill
	movl	%eax, %edi
	addl	-8(%rbp), %edi
	movslq	%esi, %rsi
	movl	%edi, (%rdx,%rsi,4)
	cmpl	%ecx, %eax
	jne	.LBB0_4
# %bb.3:                                # %if.then.5
	movq	-24(%rbp), %rax                 # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	movq	%rbp, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.LBB0_4:                                # %if.end.6
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa %rbp, 16
	movq	-32(%rbp), %rax                 # 8-byte Reload
	movq	-24(%rbp), %rcx                 # 8-byte Reload
	movl	(%rcx), %ecx
	movl	%ecx, -8(%rbp)
	movq	%rax, %rsp
	jmp	.LBB0_6
.LBB0_5:                                # %if.else.4
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	%rsp, %rax
	movq	%rsp, %rcx
	addq	$-524288, %rcx                  # imm = 0xFFF80000
	movq	%rcx, %rsp
	movl	-4(%rbp), %esi
	movslq	%esi, %rdx
	imulq	$1296593901, %rdx, %rdx         # imm = 0x4D4873ED
	sarq	$36, %rdx
                                        # kill: def $edx killed $edx killed $rdx
	movl	%esi, %edi
	sarl	$31, %edi
	subl	%edi, %edx
	imull	$53, %edx, %edi
	movl	%esi, %edx
	subl	%edi, %edx
	movl	-8(%rbp), %edi
	subl	%esi, %edi
	movslq	%edx, %rsi
	movl	%edi, (%rcx,%rsi,4)
	movslq	%edx, %rsi
	movl	(%rcx,%rsi,4), %ecx
	movslq	%edx, %rdx
	movl	%ecx, -8(%rbp)
	movq	%rax, %rsp
.LBB0_6:                                # %if.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-16(%rbp), %ecx                 # 4-byte Reload
	movl	-4(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -4(%rbp)
	cmpl	%ecx, %eax
	jl	.LBB0_1
.LBB0_7:                                # %while.end.1
	movl	-8(%rbp), %edi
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
