	.text
	.file	"final.ll"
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
	movq	spl.global.pair@GOTPCREL(%rip), %rax
	movl	$3, (%rax)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$5, (%rax)
	movq	spl.global.pair@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 48(%rsp)                  # 4-byte Spill
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_3 Depth 2
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	44(%rsp), %ecx                  # 4-byte Reload
	movl	48(%rsp), %eax                  # 4-byte Reload
	movl	%ecx, %edi
	addl	$4, %edi
	cmpl	%edx, %edi
	movl	%edx, %esi
	cmovll	%edi, %esi
	movl	%esi, 8(%rsp)                   # 4-byte Spill
	cmpl	%edx, %ecx
	movl	%eax, %edx
	movl	%edx, 52(%rsp)                  # 4-byte Spill
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jl	.LBB0_3
.LBB0_2:                                # %while.end.1
	movl	52(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$56, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %block.inner.37
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	.cfi_def_cfa_offset 64
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	%eax, (%rsp)                    # 4-byte Spill
	movl	%edx, 4(%rsp)                   # 4-byte Spill
	cmpl	%ecx, %edx
	movl	%ecx, 44(%rsp)                  # 4-byte Spill
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	jge	.LBB0_1
# %bb.4:                                # %block.body.38
                                        #   in Loop: Header=BB0_3 Depth=2
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	(%rsp), %eax                    # 4-byte Reload
	movq	32(%rsp), %rdi                  # 8-byte Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movl	(%rdx), %esi
	addl	$1, %esi
	movl	%esi, (%rdx)
	movl	(%rdi), %edx
	addl	$1, %edx
	movl	%edx, (%rdi)
	addl	$3, %eax
	addl	$5, %eax
	addl	%esi, %eax
	addl	%edx, %eax
	addl	$1, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jmp	.LBB0_3
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.pair,@object         # @spl.global.pair
	.bss
	.globl	spl.global.pair
	.p2align	3, 0x0
spl.global.pair:
	.zero	8
	.size	spl.global.pair, 8

	.type	spl.global.data,@object         # @spl.global.data
	.globl	spl.global.data
	.p2align	2, 0x0
spl.global.data:
	.zero	16
	.size	spl.global.data, 16

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.pair
	.addrsig_sym spl.global.data
