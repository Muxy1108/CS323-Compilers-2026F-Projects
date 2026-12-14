	.text
	.file	"recurrence_nested_base.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, (%rsp)                    # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	(%rsp), %ecx                    # 4-byte Reload
	movl	%ecx, %esi
	subl	%eax, %esi
	movq	spl.global.grid@GOTPCREL(%rip), %rdx
	movslq	%esi, %rsi
	imulq	$24, %rsi, %rsi
	addq	%rsi, %rdx
	movl	%eax, %edi
	addl	$5, %edi
	movslq	%eax, %rsi
	movl	%edi, (%rdx,%rsi,4)
	addl	$1, %eax
	cmpl	%ecx, %eax
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movq	spl.global.grid@GOTPCREL(%rip), %rax
	movl	52(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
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
