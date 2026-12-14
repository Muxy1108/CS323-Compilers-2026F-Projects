	.text
	.file	"vector_offset_example.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$88, %rsp
	.cfi_def_cfa_offset 96
	callq	read@PLT
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	cmpl	%eax, %ecx
	setl	%dl
	movb	%dl, 63(%rsp)                   # 1-byte Spill
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	addq	%rsi, %rax
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	testb	$1, %dl
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movq	80(%rsp), %rax                  # 8-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movl	56(%rsp), %edx                  # 4-byte Reload
	movl	%ecx, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpl	%edx, %ecx
	movl	%ecx, 76(%rsp)                  # 4-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jl	.LBB0_1
.LBB0_2:                                # %while.end.1
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	movb	63(%rsp), %sil                  # 1-byte Reload
	xorl	%ecx, %ecx
	testb	$1, %sil
	movl	%edx, 32(%rsp)                  # 4-byte Spill
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB0_3
	jmp	.LBB0_4
.LBB0_3:                                # %while.body.2
                                        # =>This Inner Loop Header: Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	32(%rsp), %edx                  # 4-byte Reload
	movl	56(%rsp), %esi                  # 4-byte Reload
	imull	$3, (%rax), %edi
	addl	%edi, %ecx
	addl	$1, %edx
	addq	$4, %rax
	cmpl	%esi, %edx
	movl	%edx, 32(%rsp)                  # 4-byte Spill
	movl	%ecx, 36(%rsp)                  # 4-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jl	.LBB0_3
.LBB0_4:                                # %while.end.3
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	52(%rsp), %edx                  # 4-byte Reload
	movb	63(%rsp), %sil                  # 1-byte Reload
	movl	36(%rsp), %ecx                  # 4-byte Reload
	movl	%ecx, 8(%rsp)                   # 4-byte Spill
	movq	spl.global.result@GOTPCREL(%rip), %rcx
	movslq	%edx, %rdi
	shlq	$2, %rdi
	addq	%rdi, %rcx
	testb	$1, %sil
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_5:                                # %while.body.4
                                        # =>This Inner Loop Header: Depth=1
	movq	24(%rsp), %rax                  # 8-byte Reload
	movq	16(%rsp), %rcx                  # 8-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	movl	56(%rsp), %esi                  # 4-byte Reload
	movl	(%rax), %edi
	shll	%edi
	addl	$1, %edi
	movl	%edi, (%rcx)
	addl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpl	%esi, %edx
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	movq	%rcx, 16(%rsp)                  # 8-byte Spill
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	jl	.LBB0_5
.LBB0_6:                                # %while.end.5
	movl	8(%rsp), %edi                   # 4-byte Reload
	callq	write@PLT
	movq	spl.global.result@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	movq	spl.global.result@GOTPCREL(%rip), %rax
	movl	64(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$88, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.data,@object         # @spl.global.data
	.bss
	.globl	spl.global.data
	.p2align	4, 0x0
spl.global.data:
	.zero	256
	.size	spl.global.data, 256

	.type	spl.global.result,@object       # @spl.global.result
	.globl	spl.global.result
	.p2align	4, 0x0
spl.global.result:
	.zero	256
	.size	spl.global.result, 256

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.data
	.addrsig_sym spl.global.result
