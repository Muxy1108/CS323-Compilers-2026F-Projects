	.text
	.file	"micro_forward.ll"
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
	movl	%ecx, 4(%rsp)                   # 4-byte Spill
	movl	$0, 20(%rsp)
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jge	.LBB0_5
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movl	16(%rsp), %eax                  # 4-byte Reload
	movl	%eax, (%rsp)                    # 4-byte Spill
	movl	20(%rsp), %eax
	movl	%eax, (%rcx)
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
	movl	20(%rsp), %ecx
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	%ecx, 4(%rax)
	jmp	.LBB0_4
.LBB0_3:                                # %if.else.4
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	20(%rsp), %ecx
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	%ecx, 8(%rax)
.LBB0_4:                                # %if.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	4(%rsp), %edx                   # 4-byte Reload
	movq	8(%rsp), %rcx                   # 8-byte Reload
	movl	(%rsp), %eax                    # 4-byte Reload
	addl	(%rcx), %eax
	addl	(%rcx), %eax
	addl	(%rcx), %eax
	movl	20(%rsp), %ecx
	addl	$1, %ecx
	movl	%ecx, 20(%rsp)
	cmpl	%edx, %ecx
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_5:                                # %while.end.1
	movl	16(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movl	8(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	2, 0x0
spl.global.a:
	.zero	12
	.size	spl.global.a, 12

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.a
