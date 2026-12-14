	.text
	.file	"constant_remainder_example.spl.ll"
	.globl	spl.fn.mark                     # -- Begin function spl.fn.mark
	.p2align	4, 0x90
	.type	spl.fn.mark,@function
spl.fn.mark:                            # @spl.fn.mark
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	4(%rsp), %eax                   # 4-byte Reload
	popq	%rcx
	.cfi_def_cfa_offset 8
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
	subq	$56, %rsp
	.cfi_def_cfa_offset 64
	callq	read@PLT
	movl	%eax, 44(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	44(%rsp), %edi                  # 4-byte Reload
	movl	%eax, 28(%rsp)                  # 4-byte Spill
	movslq	%edi, %rax
	movq	%rax, (%rsp)                    # 8-byte Spill
	imulq	$354224107, %rax, %rax          # imm = 0x151D07EB
	sarq	$35, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%edi, %ecx
	sarl	$31, %ecx
	movl	%ecx, 40(%rsp)                  # 4-byte Spill
	subl	%ecx, %eax
	imull	$97, %eax, %eax
	subl	%eax, %edi
	callq	write@PLT
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %edi                  # 4-byte Reload
                                        # kill: def $edx killed $eax
	movq	(%rsp), %rax                    # 8-byte Reload
	imulq	$175916583, %rax, %rax          # imm = 0xA7C4627
	sarq	$44, %rax
                                        # kill: def $eax killed $eax killed $rax
	subl	%ecx, %eax
	imull	$100003, %eax, %eax             # imm = 0x186A3
	subl	%eax, %edi
	callq	write@PLT
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %edi                  # 4-byte Reload
                                        # kill: def $edx killed $eax
	movq	(%rsp), %rax                    # 8-byte Reload
	movabsq	$2863311531, %rdx               # imm = 0xAAAAAAAB
	imulq	%rdx, %rax
	sarq	$33, %rax
                                        # kill: def $eax killed $eax killed $rax
	subl	%ecx, %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	imull	$3, %eax, %eax
	subl	%eax, %edi
	callq	write@PLT
	movl	44(%rsp), %edi                  # 4-byte Reload
	movl	%edi, %ecx
	shrl	$31, %ecx
	movl	%edi, %eax
	addl	%ecx, %eax
	andl	$-2, %eax
	subl	%eax, %edi
	callq	write@PLT
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %edi                  # 4-byte Reload
	andl	$1073741823, %ecx               # imm = 0x3FFFFFFF
	movl	%edi, %eax
	addl	%ecx, %eax
	andl	$-1073741824, %eax              # imm = 0xC0000000
	subl	%eax, %edi
	callq	write@PLT
	movl	40(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %edi                  # 4-byte Reload
                                        # kill: def $edx killed $eax
	movq	(%rsp), %rax                    # 8-byte Reload
	imulq	$1073741825, %rax, %rax         # imm = 0x40000001
	sarq	$61, %rax
                                        # kill: def $eax killed $eax killed $rax
	subl	%ecx, %eax
	imull	$2147483647, %eax, %eax         # imm = 0x7FFFFFFF
	subl	%eax, %edi
	callq	write@PLT
	movl	28(%rsp), %edi                  # 4-byte Reload
	movslq	%edi, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	imulq	$175916583, %rax, %rax          # imm = 0xA7C4627
	sarq	$44, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%edi, %ecx
	sarl	$31, %ecx
	movl	%ecx, 12(%rsp)                  # 4-byte Spill
	subl	%ecx, %eax
	imull	$100003, %eax, %eax             # imm = 0x186A3
	subl	%eax, %edi
	callq	write@PLT
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	28(%rsp), %edi                  # 4-byte Reload
                                        # kill: def $edx killed $eax
	movq	16(%rsp), %rax                  # 8-byte Reload
	imulq	$354224107, %rax, %rax          # imm = 0x151D07EB
	sarq	$35, %rax
                                        # kill: def $eax killed $eax killed $rax
	subl	%ecx, %eax
	imull	$97, %eax, %eax
	subl	%eax, %edi
	movl	%edi, 24(%rsp)                  # 4-byte Spill
	callq	write@PLT
	movl	24(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movl	28(%rsp), %edi                  # 4-byte Reload
	addl	$1, %edi
	movl	%edi, 32(%rsp)                  # 4-byte Spill
	callq	write@PLT
	movl	32(%rsp), %edi                  # 4-byte Reload
	movslq	%edi, %rax
	imulq	$354224107, %rax, %rax          # imm = 0x151D07EB
	sarq	$35, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%edi, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	imull	$97, %eax, %eax
	subl	%eax, %edi
	callq	write@PLT
	movl	32(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movl	$11, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	32(%rsp), %eax                  # 4-byte Reload
	movl	$11, %ecx
	cltd
	idivl	%ecx
	movl	%edx, %edi
	callq	write@PLT
	movl	32(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%edi, %edi
	callq	write@PLT
	movl	32(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%edi, %edi
	callq	write@PLT
	movl	44(%rsp), %edi                  # 4-byte Reload
	cmpl	$-2147483648, %edi              # imm = 0x80000000
	sete	%al
	movb	%al, 39(%rsp)                   # 1-byte Spill
	xorl	%eax, %eax
	cmpl	$-2147483648, %edi              # imm = 0x80000000
	cmovel	%eax, %edi
	callq	write@PLT
	movl	32(%rsp), %edi                  # 4-byte Reload
	xorl	%eax, %eax
	cmpl	$-2147483648, %edi              # imm = 0x80000000
	cmovel	%eax, %edi
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movb	39(%rsp), %al                   # 1-byte Reload
	andb	$1, %al
	movzbl	%al, %edi
	callq	write@PLT
	movl	40(%rsp), %ecx                  # 4-byte Reload
                                        # kill: def $edx killed $eax
	movl	44(%rsp), %eax                  # 4-byte Reload
	andl	$7, %ecx
	addl	%ecx, %eax
	sarl	$3, %eax
	xorl	%edi, %edi
	subl	%eax, %edi
	callq	write@PLT
	movl	48(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
                                        # kill: def $ecx killed $eax
	movl	52(%rsp), %eax                  # 4-byte Reload
	xorl	%edi, %edi
	subl	%eax, %edi
	callq	write@PLT
	movl	$4294967291, %edi               # imm = 0xFFFFFFFB
	callq	write@PLT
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
	.globl	spl.fn.mark.const.0             # -- Begin function spl.fn.mark.const.0
	.p2align	4, 0x90
	.type	spl.fn.mark.const.0,@function
spl.fn.mark.const.0:                    # @spl.fn.mark.const.0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$11, %edi
	callq	write@PLT
	movl	$11, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	spl.fn.mark.const.0, .Lfunc_end2-spl.fn.mark.const.0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
