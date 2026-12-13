	.text
	.file	"v2-loop_address.spl.ll"
	.globl	spl.fn.stride                   # -- Begin function spl.fn.stride
	.p2align	4, 0x90
	.type	spl.fn.stride,@function
spl.fn.stride:                          # @spl.fn.stride
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -20(%rsp)                 # 4-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	addq	$24, %rax
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%edi, %eax
	movl	%eax, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	movl	-8(%rsp), %ecx                  # 4-byte Reload
	movl	-20(%rsp), %edx                 # 4-byte Reload
	movq	-16(%rsp), %rsi                 # 8-byte Reload
	movslq	%ecx, %rdi
	addl	(%rsi,%rdi,4), %eax
	addl	$2, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	retq
.Lfunc_end0:
	.size	spl.fn.stride, .Lfunc_end0-spl.fn.stride
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.affine_offset            # -- Begin function spl.fn.affine_offset
	.p2align	4, 0x90
	.type	spl.fn.affine_offset,@function
spl.fn.affine_offset:                   # @spl.fn.affine_offset
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -28(%rsp)                 # 4-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	addq	$48, %rax
	movq	%rax, -24(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%edi, %eax
	movl	%eax, %ecx
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-28(%rsp), %ecx                 # 4-byte Reload
	movl	-12(%rsp), %eax                 # 4-byte Reload
	movl	-8(%rsp), %edx                  # 4-byte Reload
	movl	%edx, -40(%rsp)                 # 4-byte Spill
	movl	%eax, -36(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, -32(%rsp)                 # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB1_3
	jmp	.LBB1_4
.LBB1_2:                                # %while.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	retq
.LBB1_3:                                # %partial.18
                                        #   in Loop: Header=BB1_1 Depth=1
	movq	-24(%rsp), %rdx                 # 8-byte Reload
	movl	-32(%rsp), %ecx                 # 4-byte Reload
	movl	-40(%rsp), %eax                 # 4-byte Reload
	movslq	%ecx, %rsi
	addl	(%rdx,%rsi,4), %eax
	addl	$1, %ecx
	movslq	%ecx, %rsi
	addl	(%rdx,%rsi,4), %eax
	movl	%ecx, -12(%rsp)                 # 4-byte Spill
	movl	%eax, -8(%rsp)                  # 4-byte Spill
	jmp	.LBB1_1
.LBB1_4:                                # %partial.19
	movl	-40(%rsp), %eax                 # 4-byte Reload
	movl	-36(%rsp), %ecx                 # 4-byte Reload
	movl	-28(%rsp), %edx                 # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jge	.LBB1_2
# %bb.5:                                # %partial.20
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movl	-40(%rsp), %eax                 # 4-byte Reload
	movl	-32(%rsp), %edx                 # 4-byte Reload
	movslq	%edx, %rdx
	addl	(%rcx,%rdx,4), %eax
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB1_2
.Lfunc_end1:
	.size	spl.fn.affine_offset, .Lfunc_end1-spl.fn.affine_offset
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rbx
	.cfi_def_cfa_offset 16
	subq	$160, %rsp
	.cfi_def_cfa_offset 176
	.cfi_offset %rbx, -16
	callq	read@PLT
	movl	%eax, 40(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	40(%rsp), %r10d                 # 4-byte Reload
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %r8
	movq	%r8, 48(%rsp)                   # 8-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rdi
	addq	$4, %rdi
	movq	%rdi, 56(%rsp)                  # 8-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rsi
	addq	$8, %rsi
	movq	%rsi, 64(%rsp)                  # 8-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rdx
	addq	$12, %rdx
	movq	%rdx, 72(%rsp)                  # 8-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rcx
	addq	$16, %rcx
	movq	%rcx, 80(%rsp)                  # 8-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	addq	$20, %rax
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, (%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 4(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 8(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 12(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 16(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 20(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 24(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 28(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 32(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 36(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 40(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 44(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 48(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 52(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 56(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 60(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 64(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 68(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 72(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 76(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 80(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 84(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 88(%r9)
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movl	$0, 92(%r9)
	xorl	%r9d, %r9d
	cmpl	%r10d, %r9d
	movl	%r9d, %r10d
	movl	%r10d, 100(%rsp)                # 4-byte Spill
	movl	%r9d, %r10d
	movl	%r10d, 104(%rsp)                # 4-byte Spill
	movl	%r9d, 108(%rsp)                 # 4-byte Spill
	movq	%r8, 112(%rsp)                  # 8-byte Spill
	movq	%rdi, 120(%rsp)                 # 8-byte Spill
	movq	%rsi, 128(%rsp)                 # 8-byte Spill
	movq	%rdx, 136(%rsp)                 # 8-byte Spill
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	jge	.LBB2_2
.LBB2_1:                                # %while.body.4
                                        # =>This Inner Loop Header: Depth=1
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	100(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB2_4
	jmp	.LBB2_5
.LBB2_2:                                # %while.body.8
                                        # =>This Inner Loop Header: Depth=1
	movq	152(%rsp), %rax                 # 8-byte Reload
	movq	144(%rsp), %rcx                 # 8-byte Reload
	movq	136(%rsp), %rdx                 # 8-byte Reload
	movq	128(%rsp), %rsi                 # 8-byte Reload
	movq	120(%rsp), %rdi                 # 8-byte Reload
	movq	112(%rsp), %r8                  # 8-byte Reload
	movl	108(%rsp), %r9d                 # 4-byte Reload
	movl	104(%rsp), %r10d                # 4-byte Reload
	addl	(%r8), %r9d
	addl	(%rdi), %r9d
	addl	(%rsi), %r9d
	addl	(%rdx), %r9d
	addl	(%rcx), %r9d
	addl	(%rax), %r9d
	movl	%r9d, 28(%rsp)                  # 4-byte Spill
	addl	$1, %r10d
	addq	$24, %r8
	addq	$24, %rdi
	addq	$24, %rsi
	addq	$24, %rdx
	addq	$24, %rcx
	addq	$24, %rax
	cmpl	$4, %r10d
	movl	%r10d, 104(%rsp)                # 4-byte Spill
	movl	%r9d, 108(%rsp)                 # 4-byte Spill
	movq	%r8, 112(%rsp)                  # 8-byte Spill
	movq	%rdi, 120(%rsp)                 # 8-byte Spill
	movq	%rsi, 128(%rsp)                 # 8-byte Spill
	movq	%rdx, 136(%rsp)                 # 8-byte Spill
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	jl	.LBB2_2
# %bb.3:                                # %while.end.9
	movl	28(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	92(%rax), %edi
	callq	write@PLT
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	24(%rax), %edi
	addl	$0, %edi
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	addl	32(%rax), %edi
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	addl	40(%rax), %edi
	callq	write@PLT
	movl	$3, %edi
	callq	spl.fn.affine_offset.const.1@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$160, %rsp
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	retq
.LBB2_4:                                # %partial.262
                                        #   in Loop: Header=BB2_1 Depth=1
	.cfi_def_cfa_offset 176
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	44(%rsp), %edx                  # 4-byte Reload
	movl	32(%rsp), %esi                  # 4-byte Reload
	movl	%esi, %edi
	sarl	$31, %edi
	andl	$3, %edi
	movl	%esi, %ecx
	addl	%edi, %ecx
	andl	$-4, %ecx
	subl	%ecx, %esi
	movq	spl.global.matrix@GOTPCREL(%rip), %rcx
	movslq	%esi, %rsi
	imulq	$24, %rsi, %rsi
	addq	%rsi, %rcx
	movq	%rcx, 8(%rsp)                   # 8-byte Spill
	movl	%edx, %esi
	addl	20(%rcx), %esi
	addl	$5, %esi
	movl	%esi, 20(%rcx)
	movl	%edx, %esi
	addl	16(%rcx), %esi
	addl	$4, %esi
	movl	%esi, 16(%rcx)
	movl	%edx, %esi
	addl	12(%rcx), %esi
	addl	$3, %esi
	movl	%esi, 12(%rcx)
	movl	%edx, %esi
	addl	8(%rcx), %esi
	addl	$2, %esi
	movl	%esi, 8(%rcx)
	movl	%edx, %esi
	addl	4(%rcx), %esi
	addl	$1, %esi
	movl	%esi, 4(%rcx)
	movl	%edx, %esi
	addl	(%rcx), %esi
	addl	$0, %esi
	movl	%esi, (%rcx)
	movl	%eax, %esi
	sarl	$31, %esi
	andl	$3, %esi
	movl	%eax, %ecx
	addl	%esi, %ecx
	andl	$-4, %ecx
	movl	%eax, %esi
	subl	%ecx, %esi
	movq	spl.global.matrix@GOTPCREL(%rip), %rcx
	movslq	%esi, %rsi
	imulq	$24, %rsi, %rsi
	addq	%rsi, %rcx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movl	%edx, %esi
	addl	20(%rcx), %esi
	addl	$5, %esi
	movl	%esi, 20(%rcx)
	movl	%edx, %esi
	addl	16(%rcx), %esi
	addl	$4, %esi
	movl	%esi, 16(%rcx)
	movl	%edx, %esi
	addl	12(%rcx), %esi
	addl	$3, %esi
	movl	%esi, 12(%rcx)
	movl	%edx, %esi
	addl	8(%rcx), %esi
	addl	$2, %esi
	movl	%esi, 8(%rcx)
	movl	%edx, %esi
	addl	4(%rcx), %esi
	addl	$1, %esi
	movl	%esi, 4(%rcx)
	addl	(%rcx), %edx
	addl	$0, %edx
	movl	%edx, (%rcx)
	addl	$1, %eax
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	jmp	.LBB2_1
.LBB2_5:                                # %partial.263
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movq	64(%rsp), %rsi                  # 8-byte Reload
	movq	56(%rsp), %rdi                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movl	32(%rsp), %r10d                 # 4-byte Reload
	movl	40(%rsp), %r11d                 # 4-byte Reload
	xorl	%r9d, %r9d
	cmpl	%r11d, %r10d
	movl	%r9d, %r10d
	movl	%r10d, 104(%rsp)                # 4-byte Spill
	movl	%r9d, 108(%rsp)                 # 4-byte Spill
	movq	%r8, 112(%rsp)                  # 8-byte Spill
	movq	%rdi, 120(%rsp)                 # 8-byte Spill
	movq	%rsi, 128(%rsp)                 # 8-byte Spill
	movq	%rdx, 136(%rsp)                 # 8-byte Spill
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	jge	.LBB2_2
# %bb.6:                                # %partial.264
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movq	64(%rsp), %rsi                  # 8-byte Reload
	movq	56(%rsp), %rdi                  # 8-byte Reload
	movq	48(%rsp), %r8                   # 8-byte Reload
	movl	44(%rsp), %r10d                 # 4-byte Reload
	movl	32(%rsp), %r11d                 # 4-byte Reload
	movl	%r11d, %ebx
	sarl	$31, %ebx
	andl	$3, %ebx
	movl	%r11d, %r9d
	addl	%ebx, %r9d
	andl	$-4, %r9d
	subl	%r9d, %r11d
	movq	spl.global.matrix@GOTPCREL(%rip), %r9
	movslq	%r11d, %r11
	imulq	$24, %r11, %r11
	addq	%r11, %r9
	movq	%r9, (%rsp)                     # 8-byte Spill
	movl	%r10d, %r11d
	addl	20(%r9), %r11d
	addl	$5, %r11d
	movl	%r11d, 20(%r9)
	movl	%r10d, %r11d
	addl	16(%r9), %r11d
	addl	$4, %r11d
	movl	%r11d, 16(%r9)
	movl	%r10d, %r11d
	addl	12(%r9), %r11d
	addl	$3, %r11d
	movl	%r11d, 12(%r9)
	movl	%r10d, %r11d
	addl	8(%r9), %r11d
	addl	$2, %r11d
	movl	%r11d, 8(%r9)
	movl	%r10d, %r11d
	addl	4(%r9), %r11d
	addl	$1, %r11d
	movl	%r11d, 4(%r9)
	addl	(%r9), %r10d
	addl	$0, %r10d
	movl	%r10d, (%r9)
	xorl	%r9d, %r9d
	movl	%r9d, %r10d
	movl	%r10d, 104(%rsp)                # 4-byte Spill
	movl	%r9d, 108(%rsp)                 # 4-byte Spill
	movq	%r8, 112(%rsp)                  # 8-byte Spill
	movq	%rdi, 120(%rsp)                 # 8-byte Spill
	movq	%rsi, 128(%rsp)                 # 8-byte Spill
	movq	%rdx, 136(%rsp)                 # 8-byte Spill
	movq	%rcx, 144(%rsp)                 # 8-byte Spill
	movq	%rax, 152(%rsp)                 # 8-byte Spill
	jmp	.LBB2_2
.Lfunc_end2:
	.size	main0, .Lfunc_end2-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.stride.const.0           # -- Begin function spl.fn.stride.const.0
	.p2align	4, 0x90
	.type	spl.fn.stride.const.0,@function
spl.fn.stride.const.0:                  # @spl.fn.stride.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	movl	24(%rax), %eax
	addl	$0, %eax
	movq	spl.global.matrix@GOTPCREL(%rip), %rcx
	addl	32(%rcx), %eax
	movq	spl.global.matrix@GOTPCREL(%rip), %rcx
	addl	40(%rcx), %eax
	retq
.Lfunc_end3:
	.size	spl.fn.stride.const.0, .Lfunc_end3-spl.fn.stride.const.0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.affine_offset.const.1    # -- Begin function spl.fn.affine_offset.const.1
	.p2align	4, 0x90
	.type	spl.fn.affine_offset.const.1,@function
spl.fn.affine_offset.const.1:           # @spl.fn.affine_offset.const.1
	.cfi_startproc
# %bb.0:                                # %entry
	movq	spl.global.matrix@GOTPCREL(%rip), %rax
	addq	$48, %rax
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	xorl	%eax, %eax
	movl	%eax, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
.LBB4_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, -28(%rsp)                 # 4-byte Spill
	movl	%eax, -24(%rsp)                 # 4-byte Spill
	addl	$1, %eax
	movl	%eax, -20(%rsp)                 # 4-byte Spill
	cmpl	$3, %eax
	jl	.LBB4_3
	jmp	.LBB4_4
.LBB4_2:                                # %while.end.1
	movl	-32(%rsp), %eax                 # 4-byte Reload
	retq
.LBB4_3:                                # %partial.18
                                        #   in Loop: Header=BB4_1 Depth=1
	movq	-16(%rsp), %rdx                 # 8-byte Reload
	movl	-20(%rsp), %ecx                 # 4-byte Reload
	movl	-28(%rsp), %eax                 # 4-byte Reload
	movslq	%ecx, %rsi
	addl	(%rdx,%rsi,4), %eax
	addl	$1, %ecx
	movslq	%ecx, %rsi
	addl	(%rdx,%rsi,4), %eax
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB4_1
.LBB4_4:                                # %partial.19
	movl	-28(%rsp), %eax                 # 4-byte Reload
	movl	-24(%rsp), %ecx                 # 4-byte Reload
	cmpl	$3, %ecx
	movl	%eax, -32(%rsp)                 # 4-byte Spill
	jge	.LBB4_2
# %bb.5:                                # %partial.20
	movq	-16(%rsp), %rcx                 # 8-byte Reload
	movl	-28(%rsp), %eax                 # 4-byte Reload
	movl	-20(%rsp), %edx                 # 4-byte Reload
	movslq	%edx, %rdx
	addl	(%rcx,%rdx,4), %eax
	movl	%eax, -32(%rsp)                 # 4-byte Spill
	jmp	.LBB4_2
.Lfunc_end4:
	.size	spl.fn.affine_offset.const.1, .Lfunc_end4-spl.fn.affine_offset.const.1
	.cfi_endproc
                                        # -- End function
	.type	spl.global.matrix,@object       # @spl.global.matrix
	.bss
	.globl	spl.global.matrix
	.p2align	4, 0x0
spl.global.matrix:
	.zero	96
	.size	spl.global.matrix, 96

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.affine_offset.const.1
	.addrsig_sym spl.global.matrix
