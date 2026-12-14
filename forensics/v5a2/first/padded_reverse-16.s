	.text
	.file	"padded_reverse-16.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$136, %rsp
	.cfi_def_cfa_offset 144
	callq	read@PLT
	movl	%eax, 112(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 108(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	108(%rsp), %edx                 # 4-byte Reload
	movl	112(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, %esi
	movl	%esi, 116(%rsp)                 # 4-byte Spill
	movl	%edx, %eax
	addl	%esi, %eax
	movl	%eax, 120(%rsp)                 # 4-byte Spill
	movl	$1, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 127(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 128(%rsp)                 # 4-byte Spill
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	jge	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
                                        #     Child Loop BB0_7 Depth 2
	movb	127(%rsp), %cl                  # 1-byte Reload
	movl	116(%rsp), %edx                 # 4-byte Reload
	movl	128(%rsp), %edi                 # 4-byte Reload
	movl	132(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 80(%rsp)                  # 4-byte Spill
	movl	%edi, 84(%rsp)                  # 4-byte Spill
	movslq	%edi, %rsi
	movabsq	$2216757315, %r9                # imm = 0x84210843
	movq	%rsi, %r8
	imulq	%r9, %r8
	sarq	$36, %r8
	movl	%r8d, %r9d
	movl	%edi, %r8d
	sarl	$31, %r8d
	subl	%r8d, %r9d
	imull	$31, %r9d, %r9d
	movl	%edi, %r10d
	subl	%r9d, %r10d
	movl	%edi, %r9d
	addl	%edx, %r9d
	movslq	%r9d, %rdx
	movabsq	$2216757315, %r11               # imm = 0x84210843
	imulq	%r11, %rdx
	sarq	$36, %rdx
                                        # kill: def $edx killed $edx killed $rdx
	movl	%r9d, %r11d
	sarl	$31, %r11d
	subl	%r11d, %edx
	imull	$31, %edx, %edx
	subl	%edx, %r9d
	movq	spl.global.x@GOTPCREL(%rip), %rdx
	movslq	%r10d, %r10
	imulq	$772, %r10, %r10                # imm = 0x304
	addq	%r10, %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	imulq	$1808407283, %rsi, %r10         # imm = 0x6BCA1AF3
	sarq	$35, %r10
                                        # kill: def $r10d killed $r10d killed $r10
	subl	%r8d, %r10d
	imull	$19, %r10d, %r11d
	movl	%edi, %r10d
	subl	%r11d, %r10d
	movl	%edi, %r11d
	addl	%eax, %r11d
	movslq	%r10d, %r10
	movl	%r11d, (%rdx,%r10,4)
	movq	spl.global.y@GOTPCREL(%rip), %rdx
	movslq	%r9d, %r9
	imulq	$772, %r9, %r9                  # imm = 0x304
	addq	%r9, %rdx
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
	movabsq	$2987803337, %r9                # imm = 0xB21642C9
	imulq	%r9, %rsi
	sarq	$36, %rsi
                                        # kill: def $esi killed $esi killed $rsi
	subl	%r8d, %esi
	imull	$23, %esi, %r8d
	movl	%edi, %esi
	subl	%r8d, %esi
	subl	%eax, %edi
	movslq	%esi, %rsi
	movl	%edi, (%rdx,%rsi,4)
	testb	$1, %cl
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movl	68(%rsp), %edx                  # 4-byte Reload
	movl	64(%rsp), %esi                  # 4-byte Reload
	movl	60(%rsp), %eax                  # 4-byte Reload
	movl	108(%rsp), %edi                 # 4-byte Reload
	movq	96(%rsp), %r8                   # 8-byte Reload
	movq	88(%rsp), %r9                   # 8-byte Reload
	addl	(%rcx), %eax
	movl	%edx, %r10d
	addl	$1, %r10d
	movslq	%r10d, %r10
	addl	(%r9,%r10,4), %eax
	movl	%esi, %r9d
	addl	$2, %r9d
	movslq	%r9d, %r10
	movl	(%r8,%r10,4), %r8d
	movslq	%r9d, %r9
	shll	%r8d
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
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	jl	.LBB0_2
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %edx                 # 4-byte Reload
	movl	84(%rsp), %ecx                  # 4-byte Reload
	movl	104(%rsp), %eax                 # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 128(%rsp)                 # 4-byte Spill
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
.LBB0_4:                                # %while.end.1
	movl	132(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$136, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_5:                                # %offset.dispatch.115
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 144
	movl	120(%rsp), %ecx                 # 4-byte Reload
	movl	80(%rsp), %esi                  # 4-byte Reload
	movq	96(%rsp), %rax                  # 8-byte Reload
	movl	108(%rsp), %edx                 # 4-byte Reload
	movl	%edx, %r8d
	subl	$2, %r8d
	cmpl	$193, %edx
	setle	%dil
	cmpl	$-1, %ecx
	setge	%r9b
	andb	%r9b, %dil
	cmpl	$191, %ecx
	setle	%r9b
	andb	%r9b, %dil
	imull	$-1, %r8d, %r9d
	movl	%ecx, %r8d
	addl	%r9d, %r8d
	cmpl	$-1, %r8d
	setge	%r8b
	andb	%r8b, %dil
	cmpl	$191, %edx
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
.LBB0_6:                                # %offset.entry.115
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movl	80(%rsp), %esi                  # 4-byte Reload
	movl	108(%rsp), %edi                 # 4-byte Reload
	movq	96(%rsp), %rax                  # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movl	120(%rsp), %r8d                 # 4-byte Reload
	addl	$1, %r8d
	movslq	%r8d, %r8
	shlq	$2, %r8
	addq	%r8, %rcx
	addq	$12, %rax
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
.LBB0_7:                                # %offset.fast.115
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	40(%rsp), %rax                  # 8-byte Reload
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movl	20(%rsp), %esi                  # 4-byte Reload
	movq	8(%rsp), %rdi                   # 8-byte Reload
	addl	(%rdx), %esi
	addl	(%rcx), %esi
	movl	(%rax), %r8d
	shll	%r8d
	addl	%r8d, %esi
	addq	$4, %rdx
	addq	$-4, %rcx
	addq	$4, %rax
	cmpq	%rdi, %rdx
	movl	%esi, %edi
	movl	%edi, 104(%rsp)                 # 4-byte Spill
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
