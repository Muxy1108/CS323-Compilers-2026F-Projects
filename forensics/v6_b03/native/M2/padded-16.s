	.text
	.file	"padded-16.spl.ll"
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
	subq	$160, %rsp
	.cfi_def_cfa_offset 192
	.cfi_offset %rbx, -32
	.cfi_offset %r14, -24
	.cfi_offset %rbp, -16
	callq	read@PLT
	movl	%eax, 136(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	136(%rsp), %esi                 # 4-byte Reload
	movl	140(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, 144(%rsp)                 # 4-byte Spill
	xorl	%edx, %edx
	cmpl	%esi, %edx
	setl	%dl
	movb	%dl, 151(%rsp)                  # 1-byte Spill
	movl	%ecx, %edx
	addl	%eax, %edx
	movl	%edx, 152(%rsp)                 # 4-byte Spill
	movl	$1, %eax
	cmpl	%ecx, %eax
	setl	%al
	movb	%al, 159(%rsp)                  # 1-byte Spill
	movl	%ecx, %esi
	subl	$2, %esi
	cmpl	$191, %ecx
	setle	%al
	cmpl	$0, %edx
	setge	%dil
	andb	%dil, %al
	cmpl	$192, %edx
	setle	%dil
	andb	%dil, %al
	imull	$-1, %esi, %esi
	addl	%esi, %edx
	cmpl	$0, %edx
	setge	%dl
	andb	%dl, %al
	cmpl	$193, %ecx
	setle	%cl
	andb	%cl, %al
	testb	$1, %al
	jne	.LBB0_1
	jmp	.LBB0_6
.LBB0_1:                                # %fast.entry
	movb	151(%rsp), %cl                  # 1-byte Reload
	movl	140(%rsp), %eax                 # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 128(%rsp)                 # 4-byte Spill
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_5
.LBB0_2:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_3 Depth 2
	movb	159(%rsp), %dil                 # 1-byte Reload
	movl	124(%rsp), %r8d                 # 4-byte Reload
	movl	152(%rsp), %r9d                 # 4-byte Reload
	movl	144(%rsp), %ecx                 # 4-byte Reload
	movl	128(%rsp), %r11d                # 4-byte Reload
	movl	132(%rsp), %esi                 # 4-byte Reload
	movl	%r11d, 76(%rsp)                 # 4-byte Spill
	movslq	%r11d, %rax
	movabsq	$2216757315, %r10               # imm = 0x84210843
	movq	%rax, %rdx
	imulq	%r10, %rdx
	sarq	$36, %rdx
                                        # kill: def $edx killed $edx killed $rdx
	movl	%r11d, %ebx
	sarl	$31, %ebx
	subl	%ebx, %edx
	imull	$31, %edx, %r10d
	movl	%r11d, %edx
	subl	%r10d, %edx
	movl	%r11d, %r10d
	addl	%ecx, %r10d
	movslq	%r10d, %rcx
	movabsq	$2216757315, %r14               # imm = 0x84210843
	imulq	%r14, %rcx
	sarq	$36, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	movl	%r10d, %ebp
	sarl	$31, %ebp
	subl	%ebp, %ecx
	imull	$31, %ecx, %ecx
	subl	%ecx, %r10d
	movq	spl.global.x@GOTPCREL(%rip), %rcx
	movslq	%edx, %rdx
	imulq	$772, %rdx, %rdx                # imm = 0x304
	addq	%rdx, %rcx
	imulq	$1808407283, %rax, %rdx         # imm = 0x6BCA1AF3
	sarq	$35, %rdx
                                        # kill: def $edx killed $edx killed $rdx
	subl	%ebx, %edx
	imull	$19, %edx, %ebp
	movl	%r11d, %edx
	subl	%ebp, %edx
	movl	%r11d, %ebp
	addl	%esi, %ebp
	movslq	%edx, %rdx
	movl	%ebp, (%rcx,%rdx,4)
	movq	spl.global.y@GOTPCREL(%rip), %rdx
	movslq	%r10d, %r14
	imulq	$772, %r14, %r14                # imm = 0x304
	addq	%r14, %rdx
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
	movl	%r11d, (%rdx,%rax,4)
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movslq	%r10d, %r10
	imulq	$772, %r10, %r10                # imm = 0x304
	addq	%r10, %rax
	addq	$12, %rdx
	movslq	%r9d, %r9
	shlq	$2, %r9
	addq	%r9, %rcx
	addq	$4, %rax
	movslq	%r8d, %r9
	shlq	$2, %r9
	movq	%rdx, %r8
	addq	%r9, %r8
	movq	%r8, 80(%rsp)                   # 8-byte Spill
	testb	$1, %dil
	movl	%esi, 92(%rsp)                  # 4-byte Spill
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jne	.LBB0_3
	jmp	.LBB0_4
.LBB0_3:                                # %while.body.2
                                        #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movq	96(%rsp), %rdx                  # 8-byte Reload
	movl	92(%rsp), %esi                  # 4-byte Reload
	movq	80(%rsp), %rdi                  # 8-byte Reload
	addl	(%rdx), %esi
	addl	(%rcx), %esi
	addl	(%rax), %esi
	addq	$4, %rdx
	addq	$-4, %rcx
	addq	$4, %rax
	cmpq	%rdi, %rdx
	movl	%esi, 92(%rsp)                  # 4-byte Spill
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
	movq	%rcx, 104(%rsp)                 # 8-byte Spill
	movq	%rax, 112(%rsp)                 # 8-byte Spill
	jne	.LBB0_3
.LBB0_4:                                # %while.end.3
                                        #   in Loop: Header=BB0_2 Depth=1
	movl	136(%rsp), %edx                 # 4-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movl	92(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 128(%rsp)                 # 4-byte Spill
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	jl	.LBB0_2
.LBB0_5:                                # %while.end.1
	movl	132(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$160, %rsp
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.LBB0_6:                                # %slow.entry
	.cfi_def_cfa_offset 192
	movb	151(%rsp), %cl                  # 1-byte Reload
	movl	140(%rsp), %eax                 # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 64(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jne	.LBB0_7
	jmp	.LBB0_10
.LBB0_7:                                # %slow.while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
	movl	152(%rsp), %ecx                 # 4-byte Reload
	movb	159(%rsp), %dil                 # 1-byte Reload
	movl	64(%rsp), %edx                  # 4-byte Reload
	movl	144(%rsp), %eax                 # 4-byte Reload
	movl	68(%rsp), %r10d                 # 4-byte Reload
	movl	72(%rsp), %esi                  # 4-byte Reload
	movl	%r10d, 12(%rsp)                 # 4-byte Spill
	movslq	%r10d, %r9
	movabsq	$2216757315, %r11               # imm = 0x84210843
	movq	%r9, %r8
	imulq	%r11, %r8
	sarq	$36, %r8
                                        # kill: def $r8d killed $r8d killed $r8
	movl	%r10d, %r11d
	sarl	$31, %r11d
	subl	%r11d, %r8d
	imull	$31, %r8d, %r8d
	movl	%r10d, %ebx
	subl	%r8d, %ebx
	movl	%r10d, %r8d
	addl	%eax, %r8d
	movslq	%r8d, %rax
	movabsq	$2216757315, %r14               # imm = 0x84210843
	imulq	%r14, %rax
	sarq	$36, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%r8d, %ebp
	sarl	$31, %ebp
	subl	%ebp, %eax
	imull	$31, %eax, %eax
	subl	%eax, %r8d
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movslq	%ebx, %rbx
	imulq	$772, %rbx, %rbx                # imm = 0x304
	addq	%rbx, %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	imulq	$1808407283, %r9, %rbx          # imm = 0x6BCA1AF3
	sarq	$35, %rbx
                                        # kill: def $ebx killed $ebx killed $rbx
	subl	%r11d, %ebx
	imull	$19, %ebx, %ebp
	movl	%r10d, %ebx
	subl	%ebp, %ebx
	movl	%r10d, %ebp
	addl	%esi, %ebp
	movslq	%ebx, %rbx
	movl	%ebp, (%rax,%rbx,4)
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movslq	%r8d, %rbx
	imulq	$772, %rbx, %rbx                # imm = 0x304
	addq	%rbx, %rax
	movq	%rax, 24(%rsp)                  # 8-byte Spill
	movabsq	$2987803337, %rbx               # imm = 0xB21642C9
	imulq	%rbx, %r9
	sarq	$36, %r9
                                        # kill: def $r9d killed $r9d killed $r9
	subl	%r11d, %r9d
	imull	$23, %r9d, %r11d
	movl	%r10d, %r9d
	subl	%r11d, %r9d
	subl	%esi, %r10d
	movslq	%r9d, %r9
	movl	%r10d, (%rax,%r9,4)
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movslq	%r8d, %r8
	imulq	$772, %r8, %r8                  # imm = 0x304
	addq	%r8, %rax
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
	jne	.LBB0_8
	jmp	.LBB0_9
.LBB0_8:                                # %slow.while.body.2
                                        #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	56(%rsp), %rax                  # 8-byte Reload
	movl	52(%rsp), %ecx                  # 4-byte Reload
	movl	48(%rsp), %edx                  # 4-byte Reload
	movl	44(%rsp), %esi                  # 4-byte Reload
	movq	32(%rsp), %rdi                  # 8-byte Reload
	movq	16(%rsp), %r8                   # 8-byte Reload
	movq	24(%rsp), %r9                   # 8-byte Reload
	movl	%edx, %r10d
	addl	$2, %r10d
	movslq	%r10d, %r10
	addl	(%r9,%r10,4), %esi
	movslq	%ecx, %r9
	addl	(%r8,%r9,4), %esi
	addl	(%rax), %esi
	addl	$1, %edx
	subl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdi, %rax
	movl	%esi, 44(%rsp)                  # 4-byte Spill
	movl	%edx, 48(%rsp)                  # 4-byte Spill
	movl	%ecx, 52(%rsp)                  # 4-byte Spill
	movq	%rax, 56(%rsp)                  # 8-byte Spill
	jne	.LBB0_8
.LBB0_9:                                # %slow.while.end.3
                                        #   in Loop: Header=BB0_7 Depth=1
	movl	136(%rsp), %edx                 # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	movl	44(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	jl	.LBB0_7
.LBB0_10:                               # %slow.while.end.1
	movl	72(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$160, %rsp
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
