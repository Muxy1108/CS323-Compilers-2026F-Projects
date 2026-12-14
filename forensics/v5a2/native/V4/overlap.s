	.text
	.file	"overlap.spl.ll"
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
.LBB0_3:                                # %partial.25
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
.LBB0_4:                                # %partial.17
                                        # =>This Inner Loop Header: Depth=1
	movl	-60(%rsp), %eax                 # 4-byte Reload
	movl	-12(%rsp), %ecx                 # 4-byte Reload
	movq	-24(%rsp), %rdx                 # 8-byte Reload
	movq	-32(%rsp), %rdi                 # 8-byte Reload
	movslq	%eax, %rsi
	movups	(%rdi,%rsi,4), %xmm2
	movups	16(%rdi,%rsi,4), %xmm3
	movaps	%xmm2, %xmm0
	movaps	%xmm3, %xmm1
	paddd	%xmm1, %xmm1
	paddd	%xmm3, %xmm1
	paddd	%xmm0, %xmm0
	paddd	%xmm2, %xmm0
	pcmpeqd	%xmm2, %xmm2
	psubd	%xmm2, %xmm0
	psubd	%xmm2, %xmm1
	movups	%xmm1, 16(%rdx,%rsi,4)
	movups	%xmm0, (%rdx,%rsi,4)
	addl	$8, %eax
	movl	%eax, -64(%rsp)                 # 4-byte Spill
	subl	%eax, %ecx
	cmpl	$8, %ecx
	movl	%eax, -60(%rsp)                 # 4-byte Spill
	jge	.LBB0_4
# %bb.5:                                # %simd.tail.18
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
.LBB0_6:                                # %simd.tail.19
                                        # =>This Inner Loop Header: Depth=1
	movq	-48(%rsp), %rax                 # 8-byte Reload
	movq	-56(%rsp), %rcx                 # 8-byte Reload
	movq	-8(%rsp), %rdx                  # 8-byte Reload
	imull	$3, (%rcx), %esi
	addl	$1, %esi
	movl	%esi, (%rax)
	addq	$4, %rax
	addq	$4, %rcx
	cmpq	%rdx, %rax
	movq	%rcx, -56(%rsp)                 # 8-byte Spill
	movq	%rax, -48(%rsp)                 # 8-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_2
.LBB0_7:                                # %store.scalar.body.23
                                        # =>This Inner Loop Header: Depth=1
	movl	-12(%rsp), %ecx                 # 4-byte Reload
	movl	-36(%rsp), %eax                 # 4-byte Reload
	movl	%eax, -72(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, -68(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jge	.LBB0_9
# %bb.8:                                # %store.scalar.pair.57
                                        #   in Loop: Header=BB0_7 Depth=1
	movl	-68(%rsp), %eax                 # 4-byte Reload
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movq	-32(%rsp), %rdx                 # 8-byte Reload
	movl	-72(%rsp), %esi                 # 4-byte Reload
	movslq	%esi, %rdi
	imull	$3, (%rdx,%rdi,4), %edi
	addl	$1, %edi
	movslq	%esi, %rsi
	movl	%edi, (%rcx,%rsi,4)
	movslq	%eax, %rsi
	imull	$3, (%rdx,%rsi,4), %esi
	addl	$1, %esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, -36(%rsp)                 # 4-byte Spill
	jmp	.LBB0_7
.LBB0_9:                                # %store.scalar.epilogue.58
	movl	-72(%rsp), %eax                 # 4-byte Reload
	movl	-12(%rsp), %ecx                 # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_2
# %bb.10:                               # %store.scalar.single.59
	movq	-24(%rsp), %rax                 # 8-byte Reload
	movl	-72(%rsp), %ecx                 # 4-byte Reload
	movq	-32(%rsp), %rdx                 # 8-byte Reload
	movslq	%ecx, %rsi
	imull	$3, (%rdx,%rsi,4), %edx
	addl	$1, %edx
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
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB1_3
	jmp	.LBB1_4
.LBB1_2:                                # %while.end.1
	movl	20(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	20(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	movq	spl.global.b@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB1_3:                                # %partial.30
                                        #   in Loop: Header=BB1_1 Depth=1
	.cfi_def_cfa_offset 48
	movl	20(%rsp), %edx                  # 4-byte Reload
	movq	24(%rsp), %rsi                  # 8-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rdi
	callq	spl.fn.transform@PLT
	movq	24(%rsp), %rsi                  # 8-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rdi
	callq	spl.fn.transform@PLT
                                        # kill: def $ecx killed $eax
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB1_1
.LBB1_4:                                # %partial.31
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB1_2
# %bb.5:                                # %partial.32
	movl	20(%rsp), %edx                  # 4-byte Reload
	movq	24(%rsp), %rsi                  # 8-byte Reload
	movq	spl.global.a@GOTPCREL(%rip), %rdi
	callq	spl.fn.transform@PLT
	jmp	.LBB1_2
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	4, 0x0
spl.global.a:
	.zero	16388
	.size	spl.global.a, 16388

	.type	spl.global.b,@object            # @spl.global.b
	.globl	spl.global.b
	.p2align	4, 0x0
spl.global.b:
	.zero	16388
	.size	spl.global.b, 16388

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.transform
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
