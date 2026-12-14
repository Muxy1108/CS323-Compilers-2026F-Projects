	.text
	.file	"memory_dse_call_read.spl.ll"
	.globl	spl.fn.observe                  # -- Begin function spl.fn.observe
	.p2align	4, 0x90
	.type	spl.fn.observe,@function
spl.fn.observe:                         # @spl.fn.observe
	.cfi_startproc
# %bb.0:                                # %entry
	movq	spl.global.cells@GOTPCREL(%rip), %rax
	movl	8(%rax), %eax
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	$0, %edi
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jle	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	movl	-8(%rsp), %ecx                  # 4-byte Reload
	movl	-12(%rsp), %edx                 # 4-byte Reload
	addl	%edx, %eax
	subl	$1, %ecx
	cmpl	$0, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jg	.LBB0_1
.LBB0_2:                                # %while.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	retq
.Lfunc_end0:
	.size	spl.fn.observe, .Lfunc_end0-spl.fn.observe
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	callq	read@PLT
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movq	spl.global.cells@GOTPCREL(%rip), %rcx
	addq	$8, %rcx
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movq	spl.global.cells@GOTPCREL(%rip), %rcx
	movl	$5, 8(%rcx)
	cmpl	$0, %eax
	jle	.LBB1_2
# %bb.1:                                # %if.then.0
	movl	12(%rsp), %edi                  # 4-byte Reload
	callq	spl.fn.observe@PLT
	movl	%eax, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	$7, (%rax)
	jmp	.LBB1_3
.LBB1_2:                                # %if.else.2
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	$9, (%rax)
.LBB1_3:                                # %if.end.1
	movq	16(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.cells,@object        # @spl.global.cells
	.bss
	.globl	spl.global.cells
	.p2align	2, 0x0
spl.global.cells:
	.zero	16
	.size	spl.global.cells, 16

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.observe
	.addrsig_sym spl.global.cells
