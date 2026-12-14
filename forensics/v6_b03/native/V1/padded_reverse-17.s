	.text
	.file	"padded_reverse-17.spl.ll"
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
	subq	$80, %rsp
	.cfi_def_cfa_offset 112
	.cfi_offset %rbx, -32
	.cfi_offset %r14, -24
	.cfi_offset %rbp, -16
	callq	read@PLT
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	%eax, 52(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	48(%rsp), %ecx                  # 4-byte Reload
	movl	%eax, %esi
	movl	52(%rsp), %eax                  # 4-byte Reload
	movl	%esi, 56(%rsp)                  # 4-byte Spill
	movl	%eax, %edx
	addl	%esi, %edx
	movl	%edx, 60(%rsp)                  # 4-byte Spill
	movl	$1, %edx
	cmpl	%eax, %edx
	setl	%dl
	movb	%dl, 67(%rsp)                   # 1-byte Spill
	subl	$1, %eax
	movl	%eax, 68(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 72(%rsp)                  # 4-byte Spill
	movl	%eax, 76(%rsp)                  # 4-byte Spill
	jge	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movb	67(%rsp), %dil                  # 1-byte Reload
	movl	68(%rsp), %r8d                  # 4-byte Reload
	movl	60(%rsp), %r9d                  # 4-byte Reload
	movl	56(%rsp), %eax                  # 4-byte Reload
	movl	72(%rsp), %r11d                 # 4-byte Reload
	movl	76(%rsp), %esi                  # 4-byte Reload
	movl	%r11d, 4(%rsp)                  # 4-byte Spill
	movslq	%r11d, %r10
	movabsq	$2216757315, %rdx               # imm = 0x84210843
	movq	%r10, %rcx
	imulq	%rdx, %rcx
	sarq	$36, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	movl	%r11d, %ebx
	sarl	$31, %ebx
	subl	%ebx, %ecx
	imull	$31, %ecx, %ecx
	movl	%r11d, %edx
	subl	%ecx, %edx
	movl	%r11d, %ecx
	addl	%eax, %ecx
	movslq	%ecx, %rax
	movabsq	$2216757315, %r14               # imm = 0x84210843
	imulq	%r14, %rax
	sarq	$36, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%ecx, %ebp
	sarl	$31, %ebp
	subl	%ebp, %eax
	imull	$31, %eax, %eax
	subl	%eax, %ecx
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movslq	%edx, %r14
	imulq	$1284, %r14, %r14               # imm = 0x504
	addq	%r14, %rax
	imulq	$1808407283, %r10, %r14         # imm = 0x6BCA1AF3
	sarq	$35, %r14
	movl	%r14d, %ebp
	subl	%ebx, %ebp
	imull	$19, %ebp, %ebp
	movl	%r11d, %r14d
	subl	%ebp, %r14d
	movl	%r11d, %ebp
	addl	%esi, %ebp
	movslq	%r14d, %r14
	movl	%ebp, (%rax,%r14,4)
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movslq	%ecx, %r14
	imulq	$1284, %r14, %r14               # imm = 0x504
	addq	%r14, %rax
	movabsq	$2987803337, %r14               # imm = 0xB21642C9
	imulq	%r14, %r10
	sarq	$36, %r10
                                        # kill: def $r10d killed $r10d killed $r10
	subl	%ebx, %r10d
	imull	$23, %r10d, %ebx
	movl	%r11d, %r10d
	subl	%ebx, %r10d
	subl	%esi, %r11d
	movslq	%r10d, %r10
	movl	%r11d, (%rax,%r10,4)
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	imulq	$1284, %rcx, %rcx               # imm = 0x504
	addq	%rcx, %rax
	movq	spl.global.y@GOTPCREL(%rip), %rcx
	movslq	%edx, %rdx
	imulq	$1284, %rdx, %rdx               # imm = 0x504
	addq	%rdx, %rcx
	movq	%rax, %rdx
	addq	$4, %rdx
	movslq	%r9d, %r9
	shlq	$2, %r9
	addq	%r9, %rcx
	addq	$16, %rax
	movslq	%r8d, %r9
	shlq	$2, %r9
	movq	%rdx, %r8
	addq	%r9, %r8
	movq	%r8, 8(%rsp)                    # 8-byte Spill
	testb	$1, %dil
	movl	%esi, 20(%rsp)                  # 4-byte Spill
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movl	20(%rsp), %esi                  # 4-byte Reload
	movq	8(%rsp), %rdi                   # 8-byte Reload
	addl	(%rdx), %esi
	addl	(%rcx), %esi
	subl	(%rax), %esi
	addq	$4, %rdx
	addq	$-4, %rcx
	addq	$4, %rax
	cmpq	%rdi, %rdx
	movl	%esi, 20(%rsp)                  # 4-byte Spill
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB0_2
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	48(%rsp), %edx                  # 4-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	20(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 72(%rsp)                  # 4-byte Spill
	movl	%eax, 76(%rsp)                  # 4-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movl	76(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$80, %rsp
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
	.zero	82176
	.size	spl.global.x, 82176

	.type	spl.global.y,@object            # @spl.global.y
	.globl	spl.global.y
	.p2align	4, 0x0
spl.global.y:
	.zero	82176
	.size	spl.global.y, 82176

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.x
	.addrsig_sym spl.global.y
