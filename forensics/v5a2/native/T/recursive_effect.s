	.text
	.file	"recursive_effect.spl.ll"
	.globl	spl.fn.recur                    # -- Begin function spl.fn.recur
	.p2align	4, 0x90
	.type	spl.fn.recur,@function
spl.fn.recur:                           # @spl.fn.recur
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_1:                                # %tail.loop
                                        # =>This Inner Loop Header: Depth=1
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, -16(%rsp)                 # 4-byte Spill
	movl	%eax, -12(%rsp)                 # 4-byte Spill
	cmpl	$0, %eax
	jg	.LBB0_3
# %bb.2:                                # %if.then.0
	movl	-16(%rsp), %eax                 # 4-byte Reload
	retq
.LBB0_3:                                # %if.end.1
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	-12(%rsp), %edx                 # 4-byte Reload
	movl	-16(%rsp), %eax                 # 4-byte Reload
	movl	%edx, %ecx
	subl	$1, %ecx
	imull	$3, %eax, %eax
	addl	%edx, %eax
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.Lfunc_end0:
	.size	spl.fn.recur, .Lfunc_end0-spl.fn.recur
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.choose                   # -- Begin function spl.fn.choose
	.p2align	4, 0x90
	.type	spl.fn.choose,@function
spl.fn.choose:                          # @spl.fn.choose
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	movslq	%edi, %rax
	movabsq	$2863311531, %rcx               # imm = 0xAAAAAAAB
	imulq	%rcx, %rax
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%edi, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	imull	$3, %eax, %eax
	subl	%eax, %edi
	cmpl	$0, %edi
	jne	.LBB1_2
# %bb.1:                                # %if.then.0
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.out@GOTPCREL(%rip), %rdx
	movl	4(%rdx), %esi
	addl	$1, %esi
	movq	spl.global.out@GOTPCREL(%rip), %rdx
	movl	%esi, 4(%rdx)
	addl	%ecx, %eax
	movq	spl.global.out@GOTPCREL(%rip), %rcx
	addl	4(%rcx), %eax
	retq
.LBB1_2:                                # %if.end.1
	movl	-4(%rsp), %ecx                  # 4-byte Reload
	movl	-8(%rsp), %eax                  # 4-byte Reload
	subl	%ecx, %eax
	retq
.Lfunc_end1:
	.size	spl.fn.choose, .Lfunc_end1-spl.fn.choose
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.chain                    # -- Begin function spl.fn.chain
	.p2align	4, 0x90
	.type	spl.fn.chain,@function
spl.fn.chain:                           # @spl.fn.chain
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$24, %rsp
	.cfi_def_cfa_offset 32
	movl	%edi, 12(%rsp)                  # 4-byte Spill
	movl	%esi, 16(%rsp)                  # 4-byte Spill
	callq	spl.fn.choose@PLT
	movl	12(%rsp), %edi                  # 4-byte Reload
	movl	16(%rsp), %esi                  # 4-byte Reload
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	movslq	%edi, %rax
	imulq	$780903145, %rax, %rax          # imm = 0x2E8BA2E9
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%edi, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	imull	$11, %eax, %eax
	subl	%eax, %edi
	callq	spl.fn.recur@PLT
	movl	%eax, %ecx
	movl	20(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	spl.fn.chain, .Lfunc_end2-spl.fn.chain
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, 24(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	24(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB3_2
.LBB3_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	36(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %edi                  # 4-byte Reload
	movl	28(%rsp), %esi                  # 4-byte Reload
	movl	%eax, 12(%rsp)                  # 4-byte Spill
	movl	%edi, 16(%rsp)                  # 4-byte Spill
	callq	spl.fn.chain@PLT
	movl	16(%rsp), %edi                  # 4-byte Reload
	movl	%eax, %ecx
	movl	12(%rsp), %eax                  # 4-byte Reload
	addl	%ecx, %eax
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	movl	$7, %esi
	callq	spl.fn.chain@PLT
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	movl	%eax, %esi
	movl	20(%rsp), %eax                  # 4-byte Reload
	addl	%esi, %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jl	.LBB3_1
.LBB3_2:                                # %while.end.1
	movl	36(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.out@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end3:
	.size	main0, .Lfunc_end3-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.out,@object          # @spl.global.out
	.bss
	.globl	spl.global.out
	.p2align	2, 0x0
spl.global.out:
	.zero	16
	.size	spl.global.out, 16

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.recur
	.addrsig_sym spl.fn.choose
	.addrsig_sym spl.fn.chain
	.addrsig_sym spl.global.out
