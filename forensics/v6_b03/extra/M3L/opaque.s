	.text
	.file	"opaque.ll"
	.globl	spl.fn.alias                    # -- Begin function spl.fn.alias
	.p2align	4, 0x90
	.type	spl.fn.alias,@function
spl.fn.alias:                           # @spl.fn.alias
	.cfi_startproc
# %bb.0:                                # %entry
	movl	$11, (%rdi)
	movl	$22, (%rsi)
	movl	(%rdi), %eax
	retq
.Lfunc_end0:
	.size	spl.fn.alias, .Lfunc_end0-spl.fn.alias
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.overlap                  # -- Begin function spl.fn.overlap
	.p2align	4, 0x90
	.type	spl.fn.overlap,@function
spl.fn.overlap:                         # @spl.fn.overlap
	.cfi_startproc
# %bb.0:                                # %entry
	movabsq	$8589934593, %rax               # imm = 0x200000001
	movq	%rax, (%rdi)
	movl	$33, 4(%rdi)
	movq	(%rdi), %rcx
	movl	%ecx, %eax
	shrq	$32, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	addl	%ecx, %eax
	retq
.Lfunc_end1:
	.size	spl.fn.overlap, .Lfunc_end1-spl.fn.overlap
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.opaque                   # -- Begin function spl.fn.opaque
	.p2align	4, 0x90
	.type	spl.fn.opaque,@function
spl.fn.opaque:                          # @spl.fn.opaque
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rax
	.cfi_def_cfa_offset 16
	movq	%rdi, (%rsp)                    # 8-byte Spill
	movl	$9, (%rdi)
	callq	opaque@PLT
	movq	(%rsp), %rdi                    # 8-byte Reload
	addl	(%rdi), %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	spl.fn.opaque, .Lfunc_end2-spl.fn.opaque
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.phi                      # -- Begin function spl.fn.phi
	.p2align	4, 0x90
	.type	spl.fn.phi,@function
spl.fn.phi:                             # @spl.fn.phi
	.cfi_startproc
# %bb.0:                                # %entry
	movq	%rsi, -16(%rsp)                 # 8-byte Spill
	movq	%rdi, -8(%rsp)                  # 8-byte Spill
	movb	%dl, %al
	movl	$43, (%rdi)
	testb	$1, %al
	jne	.LBB3_1
	jmp	.LBB3_2
.LBB3_1:                                # %left
	movq	-8(%rsp), %rax                  # 8-byte Reload
	movq	%rax, -24(%rsp)                 # 8-byte Spill
	jmp	.LBB3_3
.LBB3_2:                                # %right
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movq	%rax, -24(%rsp)                 # 8-byte Spill
	jmp	.LBB3_3
.LBB3_3:                                # %join
	movq	-8(%rsp), %rax                  # 8-byte Reload
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movl	$5, (%rcx)
	movl	(%rax), %eax
	retq
.Lfunc_end3:
	.size	spl.fn.phi, .Lfunc_end3-spl.fn.phi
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
	leaq	16(%rsp), %rsi
	addq	$4, %rsi
	movq	%rsi, 8(%rsp)                   # 8-byte Spill
	leaq	16(%rsp), %rdi
	callq	spl.fn.alias@PLT
	movl	%eax, %edi
	callq	write@PLT
	leaq	16(%rsp), %rsi
	movq	%rsi, %rdi
	callq	spl.fn.alias@PLT
	movl	%eax, %edi
	callq	write@PLT
	leaq	16(%rsp), %rdi
	callq	spl.fn.overlap@PLT
	movl	%eax, %edi
	callq	write@PLT
	leaq	16(%rsp), %rdi
	callq	spl.fn.opaque@PLT
	movl	%eax, %edi
	callq	write@PLT
	movq	8(%rsp), %rsi                   # 8-byte Reload
	leaq	16(%rsp), %rdi
	movl	$1, %edx
	callq	spl.fn.phi@PLT
	movl	%eax, %edi
	callq	write@PLT
	movq	8(%rsp), %rsi                   # 8-byte Reload
	leaq	16(%rsp), %rdi
	xorl	%edx, %edx
	callq	spl.fn.phi@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$24, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end4:
	.size	main0, .Lfunc_end4-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.x,@object            # @spl.global.x
	.bss
	.globl	spl.global.x
	.p2align	2, 0x0
spl.global.x:
	.zero	8
	.size	spl.global.x, 8

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym write
	.addrsig_sym opaque
	.addrsig_sym spl.fn.alias
	.addrsig_sym spl.fn.overlap
	.addrsig_sym spl.fn.opaque
	.addrsig_sym spl.fn.phi
