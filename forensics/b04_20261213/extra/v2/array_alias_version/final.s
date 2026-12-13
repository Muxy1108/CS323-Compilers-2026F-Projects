	.text
	.file	"final.ll"
	.globl	spl.fn.transform                # -- Begin function spl.fn.transform
	.p2align	4, 0x90
	.type	spl.fn.transform,@function
spl.fn.transform:                       # @spl.fn.transform
	.cfi_startproc
# %bb.0:                                # %entry
	movq	%rdi, -32(%rsp)                 # 8-byte Spill
	movq	%rsi, -24(%rsp)                 # 8-byte Spill
	movl	%edx, -12(%rsp)                 # 4-byte Spill
	cmpq	%rsi, %rdi
	sete	%al
	movb	%al, -5(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%edx, %eax
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movb	-5(%rsp), %sil                  # 1-byte Reload
	movq	-24(%rsp), %r8                  # 8-byte Reload
	movq	-32(%rsp), %rdx                 # 8-byte Reload
	movl	-12(%rsp), %ecx                 # 4-byte Reload
	movl	-4(%rsp), %eax                  # 4-byte Reload
	movl	%eax, -40(%rsp)                 # 4-byte Spill
	movq	%rdx, %r9
	subq	%r8, %r9
	negq	%r9
	movq	%rdx, %rdi
	subq	%r8, %rdi
	cmovlq	%r9, %rdi
	subl	%eax, %ecx
	subl	$8, %ecx
	setge	%cl
	orl	%r8d, %edx
                                        # kill: def $dl killed $dl killed $edx
	testb	$15, %dl
	sete	%dl
	subq	$32, %rdi
	setge	%dil
	orb	%dil, %sil
	andb	%sil, %dl
	andb	%dl, %cl
	testb	$1, %cl
	movl	%eax, -36(%rsp)                 # 4-byte Spill
	jne	.LBB0_3
	jmp	.LBB0_4
.LBB0_2:                                # %while.end.1
	xorl	%eax, %eax
	retq
.LBB0_3:                                # %partial.16
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-40(%rsp), %eax                 # 4-byte Reload
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movq	-32(%rsp), %rsi                 # 8-byte Reload
	movslq	%eax, %rdx
	movaps	(%rsi,%rdx,4), %xmm0
	movaps	16(%rsi,%rdx,4), %xmm1
	paddd	%xmm0, %xmm0
	paddd	%xmm1, %xmm1
	movaps	%xmm1, 16(%rcx,%rdx,4)
	movaps	%xmm0, (%rcx,%rdx,4)
	addl	$8, %eax
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.17
                                        # =>This Inner Loop Header: Depth=1
	movl	-12(%rsp), %ecx                 # 4-byte Reload
	movl	-36(%rsp), %eax                 # 4-byte Reload
	movl	%eax, -44(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB0_2
# %bb.5:                                # %partial.18
                                        #   in Loop: Header=BB0_4 Depth=1
	movl	-44(%rsp), %eax                 # 4-byte Reload
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movq	-32(%rsp), %rdx                 # 8-byte Reload
	movslq	%eax, %rsi
	movl	(%rdx,%rsi,4), %esi
	movslq	%eax, %rdx
	shll	%esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, -36(%rsp)                 # 4-byte Spill
	jmp	.LBB0_4
.Lfunc_end0:
	.size	spl.fn.transform, .Lfunc_end0-spl.fn.transform
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$568, %rsp                      # imm = 0x238
	.cfi_def_cfa_offset 576
	callq	read@PLT
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	leaq	312(%rsp), %rcx
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	movq	%rcx, %rax
	addq	$256, %rax                      # imm = 0x100
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	leaq	56(%rsp), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	xorl	%edx, %edx
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movl	36(%rsp), %edx                  # 4-byte Reload
	movq	16(%rsp), %rsi                  # 8-byte Reload
	addl	$1, %edx
	movl	%edx, (%rcx)
	movl	$0, (%rax)
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 36(%rsp)                  # 4-byte Spill
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	jne	.LBB1_1
# %bb.2:                                # %while.end.1
	movl	4(%rsp), %edx                   # 4-byte Reload
	leaq	312(%rsp), %rdi
	leaq	56(%rsp), %rsi
	callq	spl.fn.transform@PLT
	movl	4(%rsp), %edx                   # 4-byte Reload
	leaq	312(%rsp), %rsi
	movq	%rsi, %rdi
	callq	spl.fn.transform@PLT
                                        # kill: def $ecx killed $eax
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	subl	$1, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	movslq	%eax, %rcx
	movl	56(%rsp,%rcx,4), %edi
	cltq
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	(%rsp), %eax                    # 4-byte Reload
	movslq	%eax, %rcx
	movl	312(%rsp,%rcx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$568, %rsp                      # imm = 0x238
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.transform
