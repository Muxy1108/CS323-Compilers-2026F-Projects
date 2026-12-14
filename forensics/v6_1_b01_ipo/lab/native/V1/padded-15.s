	.text
	.file	"padded-15.spl.ll"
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
	movl	$1, %esi
	cmpl	%eax, %esi
	setl	%sil
	movb	%sil, 63(%rsp)                  # 1-byte Spill
	addl	$2, %edx
	movl	%edx, 64(%rsp)                  # 4-byte Spill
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
	movb	63(%rsp), %dil                  # 1-byte Reload
	movl	68(%rsp), %r8d                  # 4-byte Reload
	movl	64(%rsp), %r9d                  # 4-byte Reload
	movl	56(%rsp), %edx                  # 4-byte Reload
	movl	72(%rsp), %r11d                 # 4-byte Reload
	movl	76(%rsp), %esi                  # 4-byte Reload
	movl	%r11d, 4(%rsp)                  # 4-byte Spill
	movslq	%r11d, %rax
	movabsq	$2216757315, %r10               # imm = 0x84210843
	movq	%rax, %rcx
	imulq	%r10, %rcx
	sarq	$36, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	movl	%r11d, %ebx
	sarl	$31, %ebx
	subl	%ebx, %ecx
	imull	$31, %ecx, %r10d
	movl	%r11d, %ecx
	subl	%r10d, %ecx
	movl	%r11d, %r10d
	addl	%edx, %r10d
	movslq	%r10d, %rdx
	movabsq	$2216757315, %r14               # imm = 0x84210843
	imulq	%r14, %rdx
	sarq	$36, %rdx
                                        # kill: def $edx killed $edx killed $rdx
	movl	%r10d, %ebp
	sarl	$31, %ebp
	subl	%ebp, %edx
	imull	$31, %edx, %edx
	subl	%edx, %r10d
	movq	spl.global.x@GOTPCREL(%rip), %rdx
	movslq	%ecx, %rcx
	imulq	$524, %rcx, %rcx                # imm = 0x20C
	addq	%rcx, %rdx
	imulq	$1808407283, %rax, %rcx         # imm = 0x6BCA1AF3
	sarq	$35, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	subl	%ebx, %ecx
	imull	$19, %ecx, %ebp
	movl	%r11d, %ecx
	subl	%ebp, %ecx
	movl	%r11d, %ebp
	addl	%esi, %ebp
	movslq	%ecx, %rcx
	movl	%ebp, (%rdx,%rcx,4)
	movq	spl.global.y@GOTPCREL(%rip), %rcx
	movslq	%r10d, %r14
	imulq	$524, %r14, %r14                # imm = 0x20C
	addq	%r14, %rcx
	movabsq	$2987803337, %r14               # imm = 0xB21642C9
	imulq	%r14, %rax
	sarq	$36, %rax
                                        # kill: def $eax killed $eax killed $rax
	subl	%ebx, %eax
	imull	$23, %eax, %ebx
	movl	%r11d, %eax
	subl	%ebx, %eax
	subl	%esi, %r11d
	cltq
	movl	%r11d, (%rcx,%rax,4)
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movslq	%r10d, %r10
	imulq	$524, %r10, %r10                # imm = 0x20C
	addq	%r10, %rax
	addq	$4, %rdx
	movslq	%r9d, %r9
	shlq	$2, %r9
	addq	%r9, %rcx
	addq	$8, %rax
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
	movl	(%rcx), %r8d
	imull	(%rax), %r8d
	addl	%r8d, %esi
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
	.zero	33536
	.size	spl.global.x, 33536

	.type	spl.global.y,@object            # @spl.global.y
	.globl	spl.global.y
	.p2align	4, 0x0
spl.global.y:
	.zero	33536
	.size	spl.global.y, 33536

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.x
	.addrsig_sym spl.global.y
