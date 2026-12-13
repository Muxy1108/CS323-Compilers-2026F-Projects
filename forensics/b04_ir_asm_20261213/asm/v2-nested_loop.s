	.text
	.file	"v2-nested_loop.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$104, %rsp
	.cfi_def_cfa_offset 112
	callq	read@PLT
	movl	%eax, 88(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	movl	%eax, 100(%rsp)                 # 4-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movl	96(%rsp), %ecx                  # 4-byte Reload
	movl	100(%rsp), %edx                 # 4-byte Reload
	movl	%edx, 56(%rsp)                  # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movslq	%edx, %rsi
	shlq	$7, %rsi
	addq	%rsi, %rax
	addl	%edx, %ecx
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movq	%rax, %rcx
	addq	$128, %rcx
	movq	%rcx, 64(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	80(%rsp), %rax                  # 8-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movq	64(%rsp), %rdx                  # 8-byte Reload
	movl	60(%rsp), %esi                  # 4-byte Reload
	imull	$3, %ecx, %edi
	addl	%edi, %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jne	.LBB0_2
# %bb.3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	56(%rsp), %eax                  # 4-byte Reload
	addl	$1, %eax
	cmpl	$16, %eax
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
# %bb.4:                                # %while.end.1
	movl	88(%rsp), %ecx                  # 4-byte Reload
	movl	92(%rsp), %edx                  # 4-byte Reload
	xorl	%eax, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 47(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB0_8
.LBB0_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	movb	47(%rsp), %dl                   # 1-byte Reload
	movl	48(%rsp), %edi                  # 4-byte Reload
	movl	52(%rsp), %eax                  # 4-byte Reload
	movl	%edi, 12(%rsp)                  # 4-byte Spill
	movl	%edi, %esi
	sarl	$31, %esi
	andl	$15, %esi
	movl	%edi, %ecx
	addl	%esi, %ecx
	andl	$-16, %ecx
	subl	%ecx, %edi
	movl	%edi, %esi
	addl	$3, %esi
	movl	%esi, %r8d
	sarl	$31, %r8d
	andl	$15, %r8d
	movl	%esi, %ecx
	addl	%r8d, %ecx
	andl	$-16, %ecx
	subl	%ecx, %esi
	movq	spl.global.data@GOTPCREL(%rip), %rcx
	movslq	%edi, %rdi
	shlq	$7, %rdi
	addq	%rdi, %rcx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rcx
	movslq	%esi, %rsi
	shlq	$7, %rsi
	addq	%rsi, %rcx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%eax, %edx
	movl	%edx, 32(%rsp)                  # 4-byte Spill
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movl	92(%rsp), %ecx                  # 4-byte Reload
	movl	32(%rsp), %edx                  # 4-byte Reload
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	%eax, (%rsp)                    # 4-byte Spill
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_9
	jmp	.LBB0_10
.LBB0_7:                                # %while.end.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	88(%rsp), %edx                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	40(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jl	.LBB0_5
.LBB0_8:                                # %while.end.5
	movl	52(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	384(%rax), %edi
	callq	write@PLT
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	1020(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$104, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_9:                                # %partial.93
                                        #   in Loop: Header=BB0_6 Depth=2
	.cfi_def_cfa_offset 112
	movl	8(%rsp), %eax                   # 4-byte Reload
	movq	24(%rsp), %rsi                  # 8-byte Reload
	movq	16(%rsp), %rdx                  # 8-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	(%rsp), %r8d                    # 4-byte Reload
	movslq	%r8d, %rdi
	movl	(%rdx,%rdi,4), %edi
	movslq	%r8d, %r8
	movl	(%rsi,%r8,4), %r8d
	addl	%edi, %ecx
	addl	%r8d, %ecx
	addl	%edi, %ecx
	movslq	%eax, %rdi
	movl	(%rdx,%rdi,4), %edx
	movslq	%eax, %rdi
	movl	(%rsi,%rdi,4), %esi
	addl	%edx, %ecx
	addl	%esi, %ecx
	addl	%edx, %ecx
	addl	$1, %eax
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB0_6
.LBB0_10:                               # %partial.94
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	(%rsp), %ecx                    # 4-byte Reload
	movl	92(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jge	.LBB0_7
# %bb.11:                               # %partial.95
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	4(%rsp), %eax                   # 4-byte Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movl	(%rsp), %esi                    # 4-byte Reload
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movslq	%esi, %rdi
	movl	(%rcx,%rdi,4), %ecx
	movslq	%esi, %rsi
	movl	(%rdx,%rsi,4), %edx
	addl	%ecx, %eax
	addl	%edx, %eax
	addl	%ecx, %eax
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	jmp	.LBB0_7
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.data,@object         # @spl.global.data
	.bss
	.globl	spl.global.data
	.p2align	4, 0x0
spl.global.data:
	.zero	2048
	.size	spl.global.data, 2048

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.data
