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
	subq	$144, %rsp
	.cfi_def_cfa_offset 176
	.cfi_offset %rbx, -32
	.cfi_offset %r14, -24
	.cfi_offset %rbp, -16
	callq	read@PLT
	movl	%eax, 120(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	120(%rsp), %esi                 # 4-byte Reload
	movl	124(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	xorl	%edx, %edx
	cmpl	%esi, %edx
	setl	%dl
	movb	%dl, 135(%rsp)                  # 1-byte Spill
	movl	%ecx, %edx
	addl	%eax, %edx
	movl	%edx, 136(%rsp)                 # 4-byte Spill
	movl	$1, %eax
	cmpl	%ecx, %eax
	setl	%al
	movb	%al, 143(%rsp)                  # 1-byte Spill
	movl	%ecx, %esi
	subl	$2, %esi
	cmpl	$131, %ecx
	setle	%al
	cmpl	$-2, %edx
	setge	%dil
	andb	%dil, %al
	cmpl	$128, %edx
	setle	%dil
	andb	%dil, %al
	imull	$-1, %esi, %esi
	addl	%esi, %edx
	cmpl	$-2, %edx
	setge	%dl
	andb	%dl, %al
	cmpl	$130, %ecx
	setle	%cl
	andb	%cl, %al
	testb	$1, %al
	jne	.LBB0_1
	jmp	.LBB0_6
.LBB0_1:                                # %fast.entry
	movb	135(%rsp), %cl                  # 1-byte Reload
	movl	124(%rsp), %eax                 # 4-byte Reload
	movl	136(%rsp), %edx                 # 4-byte Reload
	addl	$2, %edx
	movl	%edx, 104(%rsp)                 # 4-byte Spill
	subl	$1, %eax
	movl	%eax, 108(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 112(%rsp)                 # 4-byte Spill
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_5
.LBB0_2:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_3 Depth 2
	movb	143(%rsp), %dil                 # 1-byte Reload
	movl	108(%rsp), %r8d                 # 4-byte Reload
	movl	104(%rsp), %r9d                 # 4-byte Reload
	movl	128(%rsp), %edx                 # 4-byte Reload
	movl	112(%rsp), %r11d                # 4-byte Reload
	movl	116(%rsp), %esi                 # 4-byte Reload
	movl	%r11d, 60(%rsp)                 # 4-byte Spill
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
	movq	%r8, 64(%rsp)                   # 8-byte Spill
	testb	$1, %dil
	movl	%esi, 76(%rsp)                  # 4-byte Spill
	movq	%rdx, 80(%rsp)                  # 8-byte Spill
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jne	.LBB0_3
	jmp	.LBB0_4
.LBB0_3:                                # %while.body.2
                                        #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movq	80(%rsp), %rdx                  # 8-byte Reload
	movl	76(%rsp), %esi                  # 4-byte Reload
	movq	64(%rsp), %rdi                  # 8-byte Reload
	addl	(%rdx), %esi
	movl	(%rcx), %r8d
	imull	(%rax), %r8d
	addl	%r8d, %esi
	addq	$4, %rdx
	addq	$-4, %rcx
	addq	$4, %rax
	cmpq	%rdi, %rdx
	movl	%esi, 76(%rsp)                  # 4-byte Spill
	movq	%rdx, 80(%rsp)                  # 8-byte Spill
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	movq	%rax, 96(%rsp)                  # 8-byte Spill
	jne	.LBB0_3
.LBB0_4:                                # %while.end.3
                                        #   in Loop: Header=BB0_2 Depth=1
	movl	120(%rsp), %edx                 # 4-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movl	76(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 112(%rsp)                 # 4-byte Spill
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	jl	.LBB0_2
.LBB0_5:                                # %while.end.1
	movl	116(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$144, %rsp
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.LBB0_6:                                # %slow.entry
	.cfi_def_cfa_offset 176
	movb	135(%rsp), %cl                  # 1-byte Reload
	movl	124(%rsp), %eax                 # 4-byte Reload
	subl	$1, %eax
	movl	%eax, 48(%rsp)                  # 4-byte Spill
	xorl	%eax, %eax
	testb	$1, %cl
	movl	%eax, %ecx
	movl	%ecx, 52(%rsp)                  # 4-byte Spill
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	jne	.LBB0_7
	jmp	.LBB0_10
.LBB0_7:                                # %slow.while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_8 Depth 2
	movl	136(%rsp), %edx                 # 4-byte Reload
	movb	143(%rsp), %dil                 # 1-byte Reload
	movl	48(%rsp), %r8d                  # 4-byte Reload
	movl	128(%rsp), %ecx                 # 4-byte Reload
	movl	52(%rsp), %r11d                 # 4-byte Reload
	movl	56(%rsp), %esi                  # 4-byte Reload
	movl	%r11d, 4(%rsp)                  # 4-byte Spill
	movslq	%r11d, %r10
	movabsq	$2216757315, %r9                # imm = 0x84210843
	movq	%r10, %rax
	imulq	%r9, %rax
	sarq	$36, %rax
                                        # kill: def $eax killed $eax killed $rax
	movl	%r11d, %ebx
	sarl	$31, %ebx
	subl	%ebx, %eax
	imull	$31, %eax, %r9d
	movl	%r11d, %eax
	subl	%r9d, %eax
	movl	%r11d, %r9d
	addl	%ecx, %r9d
	movslq	%r9d, %rcx
	movabsq	$2216757315, %r14               # imm = 0x84210843
	imulq	%r14, %rcx
	sarq	$36, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	movl	%r9d, %ebp
	sarl	$31, %ebp
	subl	%ebp, %ecx
	imull	$31, %ecx, %ecx
	subl	%ecx, %r9d
	movq	spl.global.x@GOTPCREL(%rip), %rcx
	cltq
	imulq	$524, %rax, %rax                # imm = 0x20C
	addq	%rax, %rcx
	imulq	$1808407283, %r10, %rax         # imm = 0x6BCA1AF3
	sarq	$35, %rax
                                        # kill: def $eax killed $eax killed $rax
	subl	%ebx, %eax
	imull	$19, %eax, %ebp
	movl	%r11d, %eax
	subl	%ebp, %eax
	movl	%r11d, %ebp
	addl	%esi, %ebp
	cltq
	movl	%ebp, (%rcx,%rax,4)
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movslq	%r9d, %r14
	imulq	$524, %r14, %r14                # imm = 0x20C
	addq	%r14, %rax
	movq	%rax, 8(%rsp)                   # 8-byte Spill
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
	movslq	%r9d, %r9
	imulq	$524, %r9, %r9                  # imm = 0x20C
	addq	%r9, %rax
	addq	$4, %rcx
	addq	$8, %rax
	movslq	%r8d, %r9
	shlq	$2, %r9
	movq	%rcx, %r8
	addq	%r9, %r8
	movq	%r8, 16(%rsp)                   # 8-byte Spill
	testb	$1, %dil
	movl	%esi, 24(%rsp)                  # 4-byte Spill
	movl	%edx, 28(%rsp)                  # 4-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB0_8
	jmp	.LBB0_9
.LBB0_8:                                # %slow.while.body.2
                                        #   Parent Loop BB0_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movl	28(%rsp), %edx                  # 4-byte Reload
	movl	24(%rsp), %esi                  # 4-byte Reload
	movq	16(%rsp), %rdi                  # 8-byte Reload
	movq	8(%rsp), %r8                    # 8-byte Reload
	addl	(%rcx), %esi
	movl	%edx, %r9d
	addl	$2, %r9d
	movslq	%r9d, %r9
	movl	(%r8,%r9,4), %r8d
	imull	(%rax), %r8d
	addl	%r8d, %esi
	subl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpq	%rdi, %rcx
	movl	%esi, 24(%rsp)                  # 4-byte Spill
	movl	%edx, 28(%rsp)                  # 4-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB0_8
.LBB0_9:                                # %slow.while.end.3
                                        #   in Loop: Header=BB0_7 Depth=1
	movl	120(%rsp), %edx                 # 4-byte Reload
	movl	4(%rsp), %ecx                   # 4-byte Reload
	movl	24(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 52(%rsp)                  # 4-byte Spill
	movl	%eax, 56(%rsp)                  # 4-byte Spill
	jl	.LBB0_7
.LBB0_10:                               # %slow.while.end.1
	movl	56(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$144, %rsp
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
