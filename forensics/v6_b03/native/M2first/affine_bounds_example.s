	.text
	.file	"affine_bounds_example.spl.ll"
	.globl	spl.fn.ascending                # -- Begin function spl.fn.ascending
	.p2align	4, 0x90
	.type	spl.fn.ascending,@function
spl.fn.ascending:                       # @spl.fn.ascending
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -4(%rsp)                  # 4-byte Spill
	cmpl	$2147483646, %edi               # imm = 0x7FFFFFFE
	jle	.LBB0_2
# %bb.1:                                # %if.then.0
	movl	$99, %eax
	retq
.LBB0_2:                                # %if.end.1
	movl	-4(%rsp), %edi                  # 4-byte Reload
	movq	spl.global.data@GOTPCREL(%rip), %rcx
	movq	spl.global.data@GOTPCREL(%rip), %rax
	addq	$4, %rax
	movl	$2147483643, %esi               # imm = 0x7FFFFFFB
	xorl	%edx, %edx
	cmpl	%edi, %esi
	movl	%esi, -32(%rsp)                 # 4-byte Spill
	movl	%edx, -28(%rsp)                 # 4-byte Spill
	movq	%rcx, -24(%rsp)                 # 8-byte Spill
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	jge	.LBB0_4
.LBB0_3:                                # %while.body.2
                                        # =>This Inner Loop Header: Depth=1
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movl	-28(%rsp), %edx                 # 4-byte Reload
	movl	-32(%rsp), %esi                 # 4-byte Reload
	movl	-4(%rsp), %edi                  # 4-byte Reload
	addl	(%rcx), %edx
	addl	(%rax), %edx
	addl	$2, %esi
	addq	$8, %rcx
	addq	$8, %rax
	cmpl	%edi, %esi
	movl	%esi, -32(%rsp)                 # 4-byte Spill
	movl	%edx, -28(%rsp)                 # 4-byte Spill
	movq	%rcx, -24(%rsp)                 # 8-byte Spill
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	jl	.LBB0_3
.LBB0_4:                                # %while.end.3
	movl	-28(%rsp), %eax                 # 4-byte Reload
	retq
.Lfunc_end0:
	.size	spl.fn.ascending, .Lfunc_end0-spl.fn.ascending
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.descending               # -- Begin function spl.fn.descending
	.p2align	4, 0x90
	.type	spl.fn.descending,@function
spl.fn.descending:                      # @spl.fn.descending
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -4(%rsp)                  # 4-byte Spill
	cmpl	$-2147483646, %edi              # imm = 0x80000002
	jge	.LBB1_2
# %bb.1:                                # %if.then.0
	movl	$88, %eax
	retq
.LBB1_2:                                # %if.end.1
	movl	-4(%rsp), %edi                  # 4-byte Reload
	movq	spl.global.data@GOTPCREL(%rip), %rcx
	addq	$12, %rcx
	movq	spl.global.data@GOTPCREL(%rip), %rax
	addq	$8, %rax
	movl	$2147483651, %esi               # imm = 0x80000003
	xorl	%edx, %edx
	cmpl	%edi, %esi
	movl	%esi, -32(%rsp)                 # 4-byte Spill
	movl	%edx, -28(%rsp)                 # 4-byte Spill
	movq	%rcx, -24(%rsp)                 # 8-byte Spill
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	jl	.LBB1_4
.LBB1_3:                                # %while.body.2
                                        # =>This Inner Loop Header: Depth=1
	movq	-16(%rsp), %rax                 # 8-byte Reload
	movq	-24(%rsp), %rcx                 # 8-byte Reload
	movl	-28(%rsp), %edx                 # 4-byte Reload
	movl	-32(%rsp), %esi                 # 4-byte Reload
	movl	-4(%rsp), %edi                  # 4-byte Reload
	addl	(%rcx), %edx
	addl	(%rax), %edx
	subl	$2, %esi
	addq	$-8, %rcx
	addq	$-8, %rax
	cmpl	%edi, %esi
	movl	%esi, -32(%rsp)                 # 4-byte Spill
	movl	%edx, -28(%rsp)                 # 4-byte Spill
	movq	%rcx, -24(%rsp)                 # 8-byte Spill
	movq	%rax, -16(%rsp)                 # 8-byte Spill
	jge	.LBB1_3
.LBB1_4:                                # %while.end.3
	movl	-28(%rsp), %eax                 # 4-byte Reload
	retq
.Lfunc_end1:
	.size	spl.fn.descending, .Lfunc_end1-spl.fn.descending
	.cfi_endproc
                                        # -- End function
	.globl	spl.fn.wrapping                 # -- Begin function spl.fn.wrapping
	.p2align	4, 0x90
	.type	spl.fn.wrapping,@function
spl.fn.wrapping:                        # @spl.fn.wrapping
	.cfi_startproc
# %bb.0:                                # %entry
	movl	%edi, -12(%rsp)                 # 4-byte Spill
	movl	$2147483648, %ecx               # imm = 0x80000000
	xorl	%eax, %eax
	cmpl	%edi, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jge	.LBB2_2
.LBB2_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	movl	-8(%rsp), %ecx                  # 4-byte Reload
	movl	-12(%rsp), %edx                 # 4-byte Reload
	movl	%ecx, %edi
	subl	$2147483647, %edi               # imm = 0x7FFFFFFF
	movq	spl.global.data@GOTPCREL(%rip), %rsi
	movslq	%edi, %rdi
	addl	(%rsi,%rdi,4), %eax
	movl	%ecx, %edi
	subl	$2147483646, %edi               # imm = 0x7FFFFFFE
	movq	spl.global.data@GOTPCREL(%rip), %rsi
	movslq	%edi, %rdi
	addl	(%rsi,%rdi,4), %eax
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, -8(%rsp)                  # 4-byte Spill
	movl	%eax, -4(%rsp)                  # 4-byte Spill
	jl	.LBB2_1
.LBB2_2:                                # %while.end.1
	movl	-4(%rsp), %eax                  # 4-byte Reload
	retq
.Lfunc_end2:
	.size	spl.fn.wrapping, .Lfunc_end2-spl.fn.wrapping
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
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$10, (%rax)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$11, 4(%rax)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$12, 8(%rax)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$13, 12(%rax)
	movq	spl.global.data@GOTPCREL(%rip), %rax
	movl	$14, 16(%rax)
	callq	read@PLT
	movl	%eax, %edi
	callq	spl.fn.ascending@PLT
	movl	%eax, %edi
	callq	write@PLT
	callq	read@PLT
	movl	%eax, %edi
	callq	spl.fn.descending@PLT
	movl	%eax, %edi
	callq	write@PLT
	callq	read@PLT
	movl	%eax, %edi
	callq	spl.fn.wrapping@PLT
	movl	%eax, %edi
	callq	write@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end3:
	.size	main0, .Lfunc_end3-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.data,@object         # @spl.global.data
	.bss
	.globl	spl.global.data
	.p2align	4, 0x0
spl.global.data:
	.zero	32
	.size	spl.global.data, 32

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.fn.ascending
	.addrsig_sym spl.fn.descending
	.addrsig_sym spl.fn.wrapping
	.addrsig_sym spl.global.data
