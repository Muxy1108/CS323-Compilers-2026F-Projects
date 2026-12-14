	.text
	.file	"array_alias_version_example.spl.ll"
	.globl	spl.fn.transform                # -- Begin function spl.fn.transform
	.p2align	4, 0x90
	.type	spl.fn.transform,@function
spl.fn.transform:                       # @spl.fn.transform
	.cfi_startproc
# %bb.0:                                # %entry
	movq	%rdi, -32(%rsp)                 # 8-byte Spill
	movq	%rsi, -24(%rsp)                 # 8-byte Spill
	movl	%edx, -12(%rsp)                 # 4-byte Spill
	movslq	%edx, %rax
	shlq	$2, %rax
	addq	%rax, %rsi
	movq	%rsi, -8(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%edx, %eax
	jge	.LBB0_2
# %bb.1:                                # %while.body.0
	movl	-12(%rsp), %ecx                 # 4-byte Reload
	xorl	%eax, %eax
	cmpl	$16, %ecx
	movl	%eax, -36(%rsp)                 # 4-byte Spill
	jge	.LBB0_3
	jmp	.LBB0_7
.LBB0_2:                                # %while.end.1
	xorl	%eax, %eax
	retq
.LBB0_3:                                # %partial.24
	movq	-24(%rsp), %rax                 # 8-byte Reload
	movq	-32(%rsp), %rcx                 # 8-byte Reload
	movq	%rcx, %rdi
	subq	%rax, %rdi
	negq	%rdi
	movq	%rcx, %rdx
	subq	%rax, %rdx
	sete	%sil
	cmovlq	%rdi, %rdx
	subq	$32, %rdx
	setge	%dl
	orb	%dl, %sil
	xorl	%edx, %edx
	testb	$1, %sil
	movl	%edx, -60(%rsp)                 # 4-byte Spill
	movq	%rcx, -56(%rsp)                 # 8-byte Spill
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	jne	.LBB0_4
	jmp	.LBB0_6
.LBB0_4:                                # %partial.16
                                        # =>This Inner Loop Header: Depth=1
	movl	-60(%rsp), %eax                 # 4-byte Reload
	movl	-12(%rsp), %ecx                 # 4-byte Reload
	movq	-24(%rsp), %rdx                 # 8-byte Reload
	movq	-32(%rsp), %rdi                 # 8-byte Reload
	movslq	%eax, %rsi
	movups	(%rdi,%rsi,4), %xmm0
	movups	16(%rdi,%rsi,4), %xmm1
	paddd	%xmm0, %xmm0
	paddd	%xmm1, %xmm1
	movups	%xmm1, 16(%rdx,%rsi,4)
	movups	%xmm0, (%rdx,%rsi,4)
	addl	$8, %eax
	movl	%eax, -64(%rsp)                 # 4-byte Spill
	subl	%eax, %ecx
	cmpl	$8, %ecx
	movl	%eax, -60(%rsp)                 # 4-byte Spill
	jge	.LBB0_4
# %bb.5:                                # %simd.tail.17
	movl	-64(%rsp), %edx                 # 4-byte Reload
	movl	-12(%rsp), %esi                 # 4-byte Reload
	movq	-32(%rsp), %rcx                 # 8-byte Reload
	movq	-24(%rsp), %rax                 # 8-byte Reload
	movslq	%edx, %rdi
	shlq	$2, %rdi
	addq	%rdi, %rax
	movslq	%edx, %rdi
	shlq	$2, %rdi
	addq	%rdi, %rcx
	cmpl	%esi, %edx
	movq	%rcx, -56(%rsp)                 # 8-byte Spill
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	jge	.LBB0_2
.LBB0_6:                                # %simd.tail.18
                                        # =>This Inner Loop Header: Depth=1
	movq	-48(%rsp), %rax                 # 8-byte Reload
	movq	-56(%rsp), %rcx                 # 8-byte Reload
	movq	-8(%rsp), %rdx                  # 8-byte Reload
	movl	(%rcx), %esi
	shll	%esi
	movl	%esi, (%rax)
	addq	$4, %rax
	addq	$4, %rcx
	cmpq	%rdx, %rax
	movq	%rcx, -56(%rsp)                 # 8-byte Spill
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_2
.LBB0_7:                                # %store.scalar.body.22
                                        # =>This Inner Loop Header: Depth=1
	movl	-12(%rsp), %ecx                 # 4-byte Reload
	movl	-36(%rsp), %eax                 # 4-byte Reload
	movl	%eax, -72(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, -68(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB0_9
# %bb.8:                                # %store.scalar.pair.54
                                        #   in Loop: Header=BB0_7 Depth=1
	movl	-68(%rsp), %eax                 # 4-byte Reload
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movq	-32(%rsp), %rdx                 # 8-byte Reload
	movl	-72(%rsp), %esi                 # 4-byte Reload
	movslq	%esi, %rdi
	movl	(%rdx,%rdi,4), %edi
	movslq	%esi, %r8
	shll	%edi
	movslq	%esi, %rsi
	movl	%edi, (%rcx,%rsi,4)
	movslq	%eax, %rsi
	movl	(%rdx,%rsi,4), %esi
	movslq	%eax, %rdx
	shll	%esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, -36(%rsp)                 # 4-byte Spill
	jmp	.LBB0_7
.LBB0_9:                                # %store.scalar.epilogue.55
	movl	-72(%rsp), %eax                 # 4-byte Reload
	movl	-12(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_2
# %bb.10:                               # %store.scalar.single.56
	movq	-24(%rsp), %rax                 # 8-byte Reload
	movl	-72(%rsp), %ecx                 # 4-byte Reload
	movq	-32(%rsp), %rdx                 # 8-byte Reload
	movslq	%ecx, %rsi
	movl	(%rdx,%rsi,4), %edx
	movslq	%ecx, %rsi
	shll	%edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_2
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
