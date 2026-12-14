	.text
	.file	"recurrence_nested_base.spl.ll"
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
	movq	spl.global.grid@GOTPCREL(%rip), %rax
	movl	52(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %partial.23
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 32
	movl	12(%rsp), %eax                  # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	movl	8(%rsp), %esi                   # 4-byte Reload
	movl	%edx, %edi
	subl	%esi, %edi
	movq	spl.global.grid@GOTPCREL(%rip), %rcx
	movslq	%edi, %rdi
	imulq	$24, %rdi, %rdi
	addq	%rdi, %rcx
	movl	%esi, %edi
	addl	$5, %edi
	movslq	%esi, %rsi
	movl	%edi, (%rcx,%rsi,4)
	subl	%eax, %edx
	movq	spl.global.grid@GOTPCREL(%rip), %rcx
	movslq	%edx, %rdx
	imulq	$24, %rdx, %rdx
	addq	%rdx, %rcx
	movl	%eax, %esi
	addl	$5, %esi
	movslq	%eax, %rdx
	movl	%esi, (%rcx,%rdx,4)
	addl	$1, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.24
	movl	8(%rsp), %eax                   # 4-byte Reload
	movl	16(%rsp), %ecx                  # 4-byte Reload
	cmpl	%ecx, %eax
	jge	.LBB0_2
# %bb.5:                                # %partial.25
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	16(%rsp), %edx                  # 4-byte Reload
	subl	%ecx, %edx
	movq	spl.global.grid@GOTPCREL(%rip), %rax
	movslq	%edx, %rdx
	imulq	$24, %rdx, %rdx
	addq	%rdx, %rax
	movl	%ecx, %edx
	addl	$5, %edx
	movslq	%ecx, %rcx
	movl	%edx, (%rax,%rcx,4)
	jmp	.LBB0_2
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.grid,@object         # @spl.global.grid
	.bss
	.globl	spl.global.grid
	.p2align	4, 0x0
spl.global.grid:
	.zero	144
	.size	spl.global.grid, 144

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.grid
