	.text
	.file	"indices.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	addq	$16, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	%eax, %edx
	sarl	$31, %edx
	andl	$3, %edx
	movl	%eax, %esi
	addl	%edx, %esi
	andl	$-4, %esi
	movl	%eax, %edx
	subl	%esi, %edx
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movslq	%edx, %rdi
	shlq	$2, %rdi
	movq	%rcx, %rsi
	addq	%rdi, %rsi
	movq	%rsi, 16(%rsp)                  # 8-byte Spill
	movslq	%edx, %rdx
	movl	%eax, (%rcx,%rdx,4)
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	je	.LBB0_3
# %bb.2:                                # %if.then.2
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	addl	$4, %ecx
	movl	%ecx, %esi
	sarl	$31, %esi
	andl	$3, %esi
	movl	%ecx, %edx
	addl	%esi, %edx
	andl	$-4, %edx
	subl	%edx, %ecx
	movslq	%ecx, %rcx
	movl	$100, (%rax,%rcx,4)
.LBB0_3:                                # %if.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	28(%rsp), %edx                  # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movq	40(%rsp), %rsi                  # 8-byte Reload
	movl	12(%rsp), %edi                  # 4-byte Reload
	movq	16(%rsp), %r8                   # 8-byte Reload
	movl	4(%rsp), %eax                   # 4-byte Reload
	movslq	%edi, %r9
	movl	$2, (%rsi,%r9,4)
	addl	(%r8), %eax
	movslq	%edi, %rdi
	addl	(%rsi,%rdi,4), %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movl	52(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	4, 0x0
spl.global.a:
	.zero	32
	.size	spl.global.a, 32

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.a
