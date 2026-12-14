	.text
	.file	"cross_block_load_example.spl.ll"
	.globl	spl.fn.choose                   # -- Begin function spl.fn.choose
	.p2align	4, 0x90
	.type	spl.fn.choose,@function
spl.fn.choose:                          # @spl.fn.choose
	.cfi_startproc
# %bb.0:                                # %entry
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movq	%rax, -8(%rsp)                  # 8-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$3, (%rax)
	cmpl	$0, %edi
	je	.LBB0_2
# %bb.1:                                # %if.then.0
	movq	-8(%rsp), %rax                  # 8-byte Reload
	movl	$9, (%rax)
.LBB0_2:                                # %if.end.1
	movq	-8(%rsp), %rax                  # 8-byte Reload
	movl	(%rax), %eax
	retq
.Lfunc_end0:
	.size	spl.fn.choose, .Lfunc_end0-spl.fn.choose
	.cfi_endproc
                                        # -- End function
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
	movl	%ecx, 20(%rsp)                  # 4-byte Spill
	movl	$0, 52(%rsp)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	addq	$8, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jge	.LBB1_5
.LBB1_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	52(%rsp), %eax
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	addl	$3, %edx
	movl	%edx, 16(%rsp)                  # 4-byte Spill
	movl	%edx, (%rcx)
	movl	%eax, %edx
	shrl	$31, %edx
	movl	%eax, %ecx
	addl	%edx, %ecx
	andl	$-2, %ecx
	subl	%ecx, %eax
	cmpl	$0, %eax
	je	.LBB1_3
# %bb.2:                                # %if.then.2
                                        #   in Loop: Header=BB1_1 Depth=1
	movq	32(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, (%rax)
	jmp	.LBB1_4
.LBB1_3:                                # %if.else.4
                                        #   in Loop: Header=BB1_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, (%rax)
.LBB1_4:                                # %if.end.3
                                        #   in Loop: Header=BB1_1 Depth=1
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	16(%rsp), %esi                  # 4-byte Reload
	movl	8(%rsp), %eax                   # 4-byte Reload
	addl	%esi, %eax
	addl	%esi, %eax
	addl	$1, %ecx
	movl	%ecx, 52(%rsp)
	cmpl	%edx, %ecx
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jl	.LBB1_1
.LBB1_5:                                # %while.end.1
	movl	48(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	$9, (%rax)
	movl	$9, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movq	24(%rsp), %rax                  # 8-byte Reload
	movl	$3, (%rax)
	movl	$3, %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.choose.const.0           # -- Begin function spl.fn.choose.const.0
	.p2align	4, 0x90
	.type	spl.fn.choose.const.0,@function
spl.fn.choose.const.0:                  # @spl.fn.choose.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$9, (%rax)
	movl	$9, %eax
	retq
.Lfunc_end2:
	.size	spl.fn.choose.const.0, .Lfunc_end2-spl.fn.choose.const.0
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.choose.const.1           # -- Begin function spl.fn.choose.const.1
	.p2align	4, 0x90
	.type	spl.fn.choose.const.1,@function
spl.fn.choose.const.1:                  # @spl.fn.choose.const.1
	.cfi_startproc
# %bb.0:                                # %entry
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$3, (%rax)
	movl	$3, %eax
	retq
.Lfunc_end3:
	.size	spl.fn.choose.const.1, .Lfunc_end3-spl.fn.choose.const.1
	.cfi_endproc
                                        # -- End function
	.type	spl.global.data,@object         # @spl.global.data
	.bss
	.globl	spl.global.data
	.p2align	2, 0x0
spl.global.data:
	.zero	12
	.size	spl.global.data, 12

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.data
