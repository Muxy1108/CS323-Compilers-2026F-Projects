	.text
	.file	"short.ll"
	.globl	spl.fn.mark                     # -- Begin function spl.fn.mark
	.p2align	4, 0x90
	.type	spl.fn.mark,@function
spl.fn.mark:                            # @spl.fn.mark
	.cfi_startproc
# %bb.0:                                # %entry
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	(%rax), %ecx
	addl	$1, %ecx
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	%ecx, (%rax)
	cmpl	$3, %edi
	jge	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	$1, %eax
	retq
.LBB0_2:                                # %if.end.1
	xorl	%eax, %eax
	retq
.Lfunc_end0:
	.size	spl.fn.mark, .Lfunc_end0-spl.fn.mark
	.cfi_endproc
                                        # -- End function
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	callq	read@PLT
	movl	%eax, 4(%rsp)                   # 4-byte Spill
	cmpl	$0, %eax
	jne	.LBB1_2
# %bb.1:                                # %logic.rhs.2
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	(%rax), %ecx
	addl	$1, %ecx
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	%ecx, (%rax)
	movl	$99, %edi
	callq	write@PLT
.LBB1_2:                                # %if.end.1
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$4, %eax
	je	.LBB1_4
# %bb.3:                                # %logic.rhs.5
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	(%rax), %ecx
	addl	$1, %ecx
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	%ecx, (%rax)
.LBB1_4:                                # %if.then.3
	movl	$7, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	cmpl	$0, %eax
	jle	.LBB1_9
# %bb.5:                                # %logic.rhs.8
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	(%rax), %edx
	addl	$1, %edx
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	%edx, (%rax)
	movl	$1, %eax
	cmpl	$3, %ecx
	movl	%eax, (%rsp)                    # 4-byte Spill
	jl	.LBB1_7
# %bb.6:                                # %ipo.28.if.end.1
	xorl	%eax, %eax
	movl	%eax, (%rsp)                    # 4-byte Spill
	jmp	.LBB1_7
.LBB1_7:                                # %ipo.28.return
	movl	(%rsp), %eax                    # 4-byte Reload
	cmpl	$0, %eax
	je	.LBB1_9
# %bb.8:                                # %if.then.6
	movl	$8, %edi
	callq	write@PLT
.LBB1_9:                                # %if.end.7
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main0, .Lfunc_end1-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.hits,@object         # @spl.global.hits
	.bss
	.globl	spl.global.hits
	.p2align	2, 0x0
spl.global.hits:
	.long	0                               # 0x0
	.size	spl.global.hits, 4

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.hits
