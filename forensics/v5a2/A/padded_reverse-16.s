	.text
	.file	"padded_reverse-16.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	subq	$96, %rsp
	.cfi_def_cfa_offset 128
	.cfi_offset %rbx, -32
	.cfi_offset %r14, -24
	.cfi_offset %rbp, -16
	callq	read@PLT
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	64(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, %esi
	movl	68(%rsp), %eax                  # 4-byte Reload
	movl	%esi, 72(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	addl	%esi, %edx
	movl	%edx, 76(%rsp)                  # 4-byte Spill
	movl	$1, %edx
	cmpl	%eax, %edx
	setl	%dl
	movb	%dl, 83(%rsp)                   # 1-byte Spill
	subl	$1, %eax
	movl	%eax, 84(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jge	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movb	83(%rsp), %dil                  # 1-byte Reload
	movl	84(%rsp), %edx                  # 4-byte Reload
	movl	72(%rsp), %eax                  # 4-byte Reload
	movl	88(%rsp), %r9d                  # 4-byte Reload
	movl	92(%rsp), %esi                  # 4-byte Reload
	movl	%r9d, 12(%rsp)                  # 4-byte Spill
	movslq	%r9d, %r8
	movabsq	$2216757315, %r11               # imm = 0x84210843
	movq	%r8, %r10
	imulq	%r11, %r10
	sarq	$36, %r10
	movl	%r10d, %r11d
	movl	%r9d, %r10d
	sarl	$31, %r10d
	subl	%r10d, %r11d
	imull	$31, %r11d, %r11d
	movl	%r9d, %ebx
	subl	%r11d, %ebx
	movl	%r9d, %r11d
	addl	%eax, %r11d
	movslq	%r11d, %rax
	movabsq	$2216757315, %r14               # imm = 0x84210843
	imulq	%r14, %rax
	sarq	$36, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%r11d, %ebp
	sarl	$31, %ebp
	subl	%ebp, %eax
	imull	$31, %eax, %eax
	subl	%eax, %r11d
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movslq	%ebx, %rbx
	imulq	$772, %rbx, %rbx                # imm = 0x304
	addq	%rbx, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	imulq	$1808407283, %r8, %rbx          # imm = 0x6BCA1AF3
	sarq	$35, %rbx
                                        # kill: def $ebx killed $ebx killed $rbx
	subl	%r10d, %ebx
	imull	$19, %ebx, %ebp
	movl	%r9d, %ebx
	subl	%ebp, %ebx
	movl	%r9d, %ebp
	addl	%esi, %ebp
	movslq	%ebx, %rbx
	movl	%ebp, (%rax,%rbx,4)
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movslq	%r11d, %r11
	imulq	$772, %r11, %r11                # imm = 0x304
	addq	%r11, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movabsq	$2987803337, %r11               # imm = 0xB21642C9
	imulq	%r11, %r8
	sarq	$36, %r8
                                        # kill: def $r8d killed $r8d killed $r8
	subl	%r10d, %r8d
	imull	$23, %r8d, %r10d
	movl	%r9d, %r8d
	subl	%r10d, %r8d
	subl	%esi, %r9d
	movslq	%r8d, %r8
	movl	%r9d, (%rax,%r8,4)
	addq	$4, %rax
	movslq	%edx, %r8
	shlq	$2, %r8
	movq	%rax, %rdx
	addq	%r8, %rdx
	movq	%rdx, 32(%rsp)                  # 8-byte Spill
	movl	$1, %edx
	testb	$1, %dil
	movl	%esi, 44(%rsp)                  # 4-byte Spill
	movl	%edx, 48(%rsp)                  # 4-byte Spill
	movl	%ecx, 52(%rsp)                  # 4-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	48(%rsp), %edx                  # 4-byte Reload
	movl	44(%rsp), %esi                  # 4-byte Reload
	movq	32(%rsp), %rdi                  # 8-byte Reload
	movq	24(%rsp), %r8                   # 8-byte Reload
	movq	16(%rsp), %r9                   # 8-byte Reload
	addl	(%rax), %esi
	movl	%ecx, %r10d
	addl	$1, %r10d
	movslq	%r10d, %r10
	addl	(%r9,%r10,4), %esi
	movl	%edx, %r9d
	addl	$2, %r9d
	movslq	%r9d, %r10
	movl	(%r8,%r10,4), %r8d
	movslq	%r9d, %r9
	shll	%r8d
	addl	%r8d, %esi
	addl	$1, %edx
	subl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdi, %rax
	movl	%esi, 44(%rsp)                  # 4-byte Spill
	movl	%edx, 48(%rsp)                  # 4-byte Spill
	movl	%ecx, 52(%rsp)                  # 4-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jne	.LBB0_2
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	64(%rsp), %edx                  # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 88(%rsp)                  # 4-byte Spill
	movl	%eax, 92(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movl	92(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$96, %rsp
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.x,@object            # @spl.global.x
	.bss
	.globl	spl.global.x
	.p2align	4, 0x0
spl.global.x:
	.zero	49408
	.size	spl.global.x, 49408

	.type	spl.global.y,@object            # @spl.global.y
	.globl	spl.global.y
	.p2align	4, 0x0
spl.global.y:
	.zero	49408
	.size	spl.global.y, 49408

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.x
	.addrsig_sym spl.global.y
