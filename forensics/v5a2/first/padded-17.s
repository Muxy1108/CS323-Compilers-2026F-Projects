	.text
	.file	"padded-17.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rbx
	.cfi_def_cfa_offset 16
	subq	$144, %rsp
	.cfi_def_cfa_offset 160
	.cfi_offset %rbx, -16
	callq	read@PLT
	movl	%eax, 120(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	116(%rsp), %edx                 # 4-byte Reload
	movl	120(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, %esi
	movl	%esi, 124(%rsp)                 # 4-byte Spill
	movl	%edx, %eax
	addl	%esi, %eax
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	movl	$1, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 135(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 136(%rsp)                 # 4-byte Spill
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	jge	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
                                        #     Child Loop BB0_7 Depth 2
	movb	135(%rsp), %cl                  # 1-byte Reload
	movl	124(%rsp), %edx                 # 4-byte Reload
	movl	136(%rsp), %r9d                 # 4-byte Reload
	movl	140(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 80(%rsp)                  # 4-byte Spill
	movl	%r9d, 84(%rsp)                  # 4-byte Spill
	movslq	%r9d, %r8
	movabsq	$2216757315, %rdi               # imm = 0x84210843
	movq	%r8, %rsi
	imulq	%rdi, %rsi
	sarq	$36, %rsi
                                        # kill: def $esi killed $esi killed $rsi
	movl	%r9d, %r10d
	sarl	$31, %r10d
	subl	%r10d, %esi
	imull	$31, %esi, %esi
	movl	%r9d, %edi
	subl	%esi, %edi
	movl	%r9d, %esi
	addl	%edx, %esi
	movslq	%esi, %rdx
	movabsq	$2216757315, %r11               # imm = 0x84210843
	imulq	%r11, %rdx
	sarq	$36, %rdx
                                        # kill: def $edx killed $edx killed $rdx
	movl	%esi, %r11d
	sarl	$31, %r11d
	subl	%r11d, %edx
	imull	$31, %edx, %edx
	subl	%edx, %esi
	movq	spl.global.x@GOTPCREL(%rip), %rdx
	movslq	%edi, %r11
	imulq	$1284, %r11, %r11               # imm = 0x504
	addq	%r11, %rdx
	imulq	$1808407283, %r8, %r11          # imm = 0x6BCA1AF3
	sarq	$35, %r11
                                        # kill: def $r11d killed $r11d killed $r11
	subl	%r10d, %r11d
	imull	$19, %r11d, %ebx
	movl	%r9d, %r11d
	subl	%ebx, %r11d
	movl	%r9d, %ebx
	addl	%eax, %ebx
	movslq	%r11d, %r11
	movl	%ebx, (%rdx,%r11,4)
	movq	spl.global.y@GOTPCREL(%rip), %rdx
	movslq	%esi, %r11
	imulq	$1284, %r11, %r11               # imm = 0x504
	addq	%r11, %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movabsq	$2987803337, %r11               # imm = 0xB21642C9
	imulq	%r11, %r8
	sarq	$36, %r8
                                        # kill: def $r8d killed $r8d killed $r8
	subl	%r10d, %r8d
	imull	$23, %r8d, %r10d
	movl	%r9d, %r8d
	subl	%r10d, %r8d
	subl	%eax, %r9d
	movslq	%r8d, %r8
	movl	%r9d, (%rdx,%r8,4)
	movq	spl.global.y@GOTPCREL(%rip), %rdx
	movslq	%edi, %rdi
	imulq	$1284, %rdi, %rdi               # imm = 0x504
	addq	%rdi, %rdx
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
	movq	spl.global.x@GOTPCREL(%rip), %rdx
	movslq	%esi, %rsi
	imulq	$1284, %rsi, %rsi               # imm = 0x504
	addq	%rsi, %rdx
	movq	%rdx, 104(%rsp)                 # 8-byte Spill
	testb	$1, %cl
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movl	68(%rsp), %edx                  # 4-byte Reload
	movl	64(%rsp), %esi                  # 4-byte Reload
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	116(%rsp), %edi                 # 4-byte Reload
	movq	88(%rsp), %r9                   # 8-byte Reload
	movq	104(%rsp), %r8                  # 8-byte Reload
	addl	(%rcx), %eax
	movslq	%edx, %r10
	movl	(%r8,%r10,4), %r8d
	movl	%esi, %r10d
	addl	$3, %r10d
	movslq	%r10d, %r10
	imull	(%r9,%r10,4), %r8d
	addl	%r8d, %eax
	addl	$1, %esi
	subl	$1, %edx
	addq	$4, %rcx
	cmpl	%edi, %esi
	movl	%eax, %edi
	movl	%edi, 60(%rsp)                  # 4-byte Spill
	movl	%esi, 64(%rsp)                  # 4-byte Spill
	movl	%edx, 68(%rsp)                  # 4-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	jl	.LBB0_2
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	120(%rsp), %edx                 # 4-byte Reload
	movl	84(%rsp), %ecx                  # 4-byte Reload
	movl	112(%rsp), %eax                 # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 136(%rsp)                 # 4-byte Spill
	movl	%eax, 140(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movl	140(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$144, %rsp
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	retq
.LBB0_5:                                # %offset.dispatch.113
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 160
	movl	128(%rsp), %ecx                 # 4-byte Reload
	movl	80(%rsp), %esi                  # 4-byte Reload
	movq	96(%rsp), %rax                  # 8-byte Reload
	movl	116(%rsp), %edx                 # 4-byte Reload
	movl	%edx, %r8d
	subl	$2, %r8d
	cmpl	$321, %edx                      # imm = 0x141
	setle	%dil
	cmpl	$0, %ecx
	setge	%r9b
	andb	%r9b, %dil
	cmpl	$320, %ecx                      # imm = 0x140
	setle	%r9b
	andb	%r9b, %dil
	imull	$-1, %r8d, %r9d
	movl	%ecx, %r8d
	addl	%r9d, %r8d
	cmpl	$0, %r8d
	setge	%r8b
	andb	%r8b, %dil
	cmpl	$318, %edx                      # imm = 0x13E
	setle	%dl
	andb	%dl, %dil
	addq	$4, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movl	$1, %edx
	testb	$1, %dil
	movl	%esi, 60(%rsp)                  # 4-byte Spill
	movl	%edx, 64(%rsp)                  # 4-byte Spill
	movl	%ecx, 68(%rsp)                  # 4-byte Spill
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_2
.LBB0_6:                                # %offset.entry.113
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movl	80(%rsp), %esi                  # 4-byte Reload
	movl	116(%rsp), %edi                 # 4-byte Reload
	movq	88(%rsp), %rax                  # 8-byte Reload
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movl	128(%rsp), %r8d                 # 4-byte Reload
	movslq	%r8d, %r8
	shlq	$2, %r8
	addq	%r8, %rcx
	addq	$16, %rax
	subl	$1, %edi
	movslq	%edi, %r8
	shlq	$2, %r8
	movq	%rdx, %rdi
	addq	%r8, %rdi
	movq	%rdi, 8(%rsp)                   # 8-byte Spill
	movl	%esi, 20(%rsp)                  # 4-byte Spill
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
.LBB0_7:                                # %offset.fast.113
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
	movl	%esi, %edi
	movl	%edi, 112(%rsp)                 # 4-byte Spill
	movl	%esi, 20(%rsp)                  # 4-byte Spill
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	jne	.LBB0_7
	jmp	.LBB0_3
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
