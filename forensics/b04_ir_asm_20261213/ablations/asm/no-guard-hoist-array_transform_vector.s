	.text
	.file	"no-guard-hoist-array_transform_vector.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$88, %rsp
	.cfi_def_cfa_offset 96
	callq	read@PLT
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 60(%rsp)                  # 4-byte Spill
	movq	spl.global.source@GOTPCREL(%rip), %rax
	movq	%rax, %rcx
	addq	$16384, %rcx                    # imm = 0x4000
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	80(%rsp), %rax                  # 8-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movl	%ecx, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jne	.LBB0_1
# %bb.2:                                # %while.end.1
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movl	60(%rsp), %edx                  # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 39(%rsp)                   # 1-byte Spill
	movq	spl.global.target@GOTPCREL(%rip), %rax
	movslq	%edx, %rdx
	shlq	$2, %rdx
	addq	%rdx, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB0_6
.LBB0_3:                                # %while.body.2
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_9 Depth 2
	movb	39(%rsp), %al                   # 1-byte Reload
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	testb	$1, %al
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_4:                                # %while.body.4
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	60(%rsp), %esi                  # 4-byte Reload
	xorl	%edx, %edx
	movq	spl.global.source@GOTPCREL(%rip), %rcx
	movq	spl.global.target@GOTPCREL(%rip), %rax
	cmpl	$8, %esi
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	jge	.LBB0_7
	jmp	.LBB0_9
.LBB0_5:                                # %while.end.5
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	56(%rsp), %ecx                  # 4-byte Reload
	movl	32(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_6:                                # %while.end.3
	movl	60(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movq	spl.global.target@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$88, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %partial.43
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	.cfi_def_cfa_offset 96
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movslq	%eax, %rsi
	movq	spl.global.target@GOTPCREL(%rip), %rdx
	movq	spl.global.source@GOTPCREL(%rip), %rdi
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
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	subl	%eax, %ecx
	cmpl	$8, %ecx
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	jge	.LBB0_7
# %bb.8:                                # %partial.44
                                        #   in Loop: Header=BB0_3 Depth=1
	movl	8(%rsp), %edx                   # 4-byte Reload
	movl	60(%rsp), %esi                  # 4-byte Reload
	movq	spl.global.target@GOTPCREL(%rip), %rax
	movslq	%edx, %rcx
	shlq	$2, %rcx
	addq	%rcx, %rax
	movq	spl.global.source@GOTPCREL(%rip), %rcx
	movslq	%edx, %rdi
	shlq	$2, %rdi
	addq	%rdi, %rcx
	cmpl	%esi, %edx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	jge	.LBB0_5
.LBB0_9:                                # %partial.45
                                        #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	24(%rsp), %rax                  # 8-byte Reload
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	imull	$3, (%rcx), %esi
	addl	$1, %esi
	movl	%esi, (%rax)
	addq	$4, %rax
	addq	$4, %rcx
	cmpq	%rdx, %rax
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	jne	.LBB0_9
	jmp	.LBB0_5
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.source,@object       # @spl.global.source
	.bss
	.globl	spl.global.source
	.p2align	4, 0x0
spl.global.source:
	.zero	16384
	.size	spl.global.source, 16384

	.type	spl.global.target,@object       # @spl.global.target
	.globl	spl.global.target
	.p2align	4, 0x0
spl.global.target:
	.zero	16384
	.size	spl.global.target, 16384

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.source
	.addrsig_sym spl.global.target
