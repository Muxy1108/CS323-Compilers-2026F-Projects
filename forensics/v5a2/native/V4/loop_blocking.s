	.text
	.file	"loop_blocking.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 16(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_3
	jmp	.LBB0_4
.LBB0_2:                                # %while.end.1
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	16(%rsp), %eax                  # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	movq	spl.global.right@GOTPCREL(%rip), %rcx
	movslq	%eax, %rdx
	movl	(%rcx,%rdx,4), %edi
	cltq
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %partial.38
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 32
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movslq	%ecx, %rsi
	movl	%edx, (%rax,%rsi,4)
	movl	%edx, %esi
	addl	%ecx, %esi
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	movl	%esi, (%rax,%rcx,4)
	movl	%edx, %eax
	addl	$1, %eax
	movq	spl.global.left@GOTPCREL(%rip), %rcx
	movslq	%edx, %rsi
	movl	%eax, (%rcx,%rsi,4)
	movl	%eax, %esi
	addl	%edx, %esi
	movq	spl.global.right@GOTPCREL(%rip), %rcx
	movslq	%edx, %rdx
	movl	%esi, (%rcx,%rdx,4)
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.39
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_2
# %bb.5:                                # %partial.40
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movq	spl.global.left@GOTPCREL(%rip), %rax
	movslq	%ecx, %rsi
	movl	%edx, (%rax,%rsi,4)
	addl	%ecx, %edx
	movq	spl.global.right@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_2
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.left,@object         # @spl.global.left
	.bss
	.globl	spl.global.left
	.p2align	4, 0x0
spl.global.left:
	.zero	4000000
	.size	spl.global.left, 4000000

	.type	spl.global.right,@object        # @spl.global.right
	.globl	spl.global.right
	.p2align	4, 0x0
spl.global.right:
	.zero	4000000
	.size	spl.global.right, 4000000

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.left
	.addrsig_sym spl.global.right
