	.text
	.file	"v1-nested_loop.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$136, %rsp
	.cfi_def_cfa_offset 144
	callq	read@PLT
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 108(%rsp)                 # 4-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movq	%rax, %rcx
	addq	$2048, %rcx                     # imm = 0x800
	movq	%rcx, 112(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 124(%rsp)                 # 4-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movl	108(%rsp), %ecx                 # 4-byte Reload
	movl	124(%rsp), %edx                 # 4-byte Reload
	movq	128(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	movl	%edx, 64(%rsp)                  # 4-byte Spill
	addl	%edx, %ecx
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movq	%rax, %rcx
	addq	$128, %rcx
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	movq	%rax, 88(%rsp)                  # 8-byte Spill
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	88(%rsp), %rax                  # 8-byte Reload
	movl	84(%rsp), %ecx                  # 4-byte Reload
	movq	72(%rsp), %rdx                  # 8-byte Reload
	movl	68(%rsp), %esi                  # 4-byte Reload
	imull	$3, %ecx, %edi
	addl	%edi, %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 84(%rsp)                  # 4-byte Spill
	movq	%rax, 88(%rsp)                  # 8-byte Spill
	jne	.LBB0_2
# %bb.3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	112(%rsp), %rdx                 # 8-byte Reload
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	64(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	addq	$128, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 124(%rsp)                 # 4-byte Spill
	movq	%rax, 128(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
# %bb.4:                                # %while.end.1
	movl	100(%rsp), %ecx                 # 4-byte Reload
	movl	104(%rsp), %edx                 # 4-byte Reload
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
	movb	47(%rsp), %sil                  # 1-byte Reload
	movl	104(%rsp), %edi                 # 4-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movl	%eax, %r8d
	sarl	$31, %r8d
	andl	$15, %r8d
	movl	%eax, %ecx
	addl	%r8d, %ecx
	andl	$-16, %ecx
	subl	%ecx, %eax
	movl	%eax, %r8d
	addl	$3, %r8d
	movl	%r8d, %r9d
	sarl	$31, %r9d
	andl	$15, %r9d
	movl	%r8d, %ecx
	addl	%r9d, %ecx
	andl	$-16, %ecx
	subl	%ecx, %r8d
	movq	spl.global.data@GOTPCREL(%rip), %rcx
	cltq
	shlq	$7, %rax
	addq	%rax, %rcx
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movslq	%r8d, %r8
	shlq	$7, %r8
	addq	%r8, %rax
	movslq	%edi, %r8
	shlq	$2, %r8
	movq	%rcx, %rdi
	addq	%r8, %rdi
	movq	%rdi, 8(%rsp)                   # 8-byte Spill
	testb	$1, %sil
	movl	%edx, 20(%rsp)                  # 4-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	movq	8(%rsp), %rsi                   # 8-byte Reload
	movl	(%rcx), %edi
	movl	(%rax), %r8d
	addl	%edi, %edx
	addl	%r8d, %edx
	addl	%edi, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rsi, %rcx
	movl	%edx, 20(%rsp)                  # 4-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jne	.LBB0_6
.LBB0_7:                                # %while.end.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movl	100(%rsp), %edx                 # 4-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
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
	addq	$136, %rsp
	.cfi_def_cfa_offset 8
	retq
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
