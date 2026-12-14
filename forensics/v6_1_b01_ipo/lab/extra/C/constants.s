	.text
	.file	"constants.ll"
	.globl	spl.fn.mode                     # -- Begin function spl.fn.mode
	.p2align	4, 0x90
	.type	spl.fn.mode,@function
spl.fn.mode:                            # @spl.fn.mode
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -8(%rsp)                  # 4-byte Spill
	movl	%esi, -4(%rsp)                  # 4-byte Spill
	cmpl	$1, %esi
	jne	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.hits@GOTPCREL(%rip), %rcx
	movl	(%rcx), %edx
	addl	$1, %edx
	movq	spl.global.hits@GOTPCREL(%rip), %rcx
	movl	%edx, (%rcx)
	addl	$1, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	cmpl	$2, %eax
	jne	.LBB0_4
# %bb.3:                                # %if.then.2
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.hits@GOTPCREL(%rip), %rcx
	movl	(%rcx), %edx
	addl	$2, %edx
	movq	spl.global.hits@GOTPCREL(%rip), %rcx
	movl	%edx, (%rcx)
	subl	$1, %eax
	retq
.LBB0_4:                                # %if.end.3
	movl	-8(%rsp), %eax                  # 4-byte Reload
	movq	spl.global.hits@GOTPCREL(%rip), %rcx
	movl	(%rcx), %edx
	addl	$4, %edx
	movq	spl.global.hits@GOTPCREL(%rip), %rcx
	movl	%edx, (%rcx)
	shll	%eax
	retq
.Lfunc_end0:
	.size	spl.fn.mode, .Lfunc_end0-spl.fn.mode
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
	movl	%eax, %edi
	movl	%edi, 4(%rsp)                   # 4-byte Spill
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	(%rax), %ecx
	addl	$1, %ecx
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	%ecx, (%rax)
	addl	$1, %edi
	callq	write@PLT
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	(%rax), %ecx
	addl	$1, %ecx
	movq	spl.global.hits@GOTPCREL(%rip), %rax
	movl	%ecx, (%rax)
	movl	$4, %edi
	callq	write@PLT
	movl	4(%rsp), %edi                   # 4-byte Reload
	movl	$2, %esi
	callq	spl.fn.mode@PLT
	movl	%eax, %edi
	callq	write@PLT
	movl	4(%rsp), %esi                   # 4-byte Reload
	movl	$7, %edi
	callq	spl.fn.mode@PLT
	movl	%eax, %edi
	callq	write@PLT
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
	.addrsig_sym spl.fn.mode
	.addrsig_sym spl.global.hits
