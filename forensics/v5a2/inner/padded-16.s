	.text
	.file	"padded-16.ll"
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
	movl	%eax, 116(%rsp)                 # 4-byte Spill
	movl	%edx, %esi
	addl	%eax, %esi
	movl	%esi, 120(%rsp)                 # 4-byte Spill
	movl	$1, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 126(%rsp)                  # 1-byte Spill
	movl	%edx, %edi
	subl	$2, %edi
	cmpl	$191, %edx
	setle	%al
	cmpl	$0, %esi
	setge	%r9b
	cmpl	$192, %esi
	setle	%r8b
	cmpl	$193, %edx
	setle	%dl
	andb	%r9b, %al
	imull	$-1, %edi, %edi
	andb	%r8b, %al
	addl	%edi, %esi
	cmpl	$0, %esi
	setge	%sil
	andb	%sil, %al
	andb	%dl, %al
	movb	%al, 127(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 128(%rsp)                 # 4-byte Spill
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	jge	.LBB0_6
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_4 Depth 2
	movb	126(%rsp), %cl                  # 1-byte Reload
	movl	116(%rsp), %edx                 # 4-byte Reload
	movl	128(%rsp), %r8d                 # 4-byte Reload
	movl	132(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	movl	%r8d, 76(%rsp)                  # 4-byte Spill
	movslq	%r8d, %rdi
	movabsq	$2216757315, %r9                # imm = 0x84210843
	movq	%rdi, %rsi
	imulq	%r9, %rsi
	sarq	$36, %rsi
                                        # kill: def $esi killed $esi killed $rsi
	movl	%r8d, %r9d
	sarl	$31, %r9d
	subl	%r9d, %esi
	imull	$31, %esi, %esi
	movl	%r8d, %r10d
	subl	%esi, %r10d
	movl	%r8d, %esi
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
	movslq	%r10d, %r10
	imulq	$772, %r10, %r10                # imm = 0x304
	addq	%r10, %rdx
	movq	%rdx, 80(%rsp)                  # 8-byte Spill
	imulq	$1808407283, %rdi, %r10         # imm = 0x6BCA1AF3
	sarq	$35, %r10
                                        # kill: def $r10d killed $r10d killed $r10
	subl	%r9d, %r10d
	imull	$19, %r10d, %r11d
	movl	%r8d, %r10d
	subl	%r11d, %r10d
	movl	%r8d, %r11d
	addl	%eax, %r11d
	movslq	%r10d, %r10
	movl	%r11d, (%rdx,%r10,4)
	movq	spl.global.y@GOTPCREL(%rip), %rdx
	movslq	%esi, %r10
	imulq	$772, %r10, %r10                # imm = 0x304
	addq	%r10, %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	movabsq	$2987803337, %r10               # imm = 0xB21642C9
	imulq	%r10, %rdi
	sarq	$36, %rdi
                                        # kill: def $edi killed $edi killed $rdi
	subl	%r9d, %edi
	imull	$23, %edi, %r9d
	movl	%r8d, %edi
	subl	%r9d, %edi
	subl	%eax, %r8d
	movslq	%edi, %rdi
	movl	%r8d, (%rdx,%rdi,4)
	movq	spl.global.x@GOTPCREL(%rip), %rdx
	movslq	%esi, %rsi
	imulq	$772, %rsi, %rsi                # imm = 0x304
	addq	%rsi, %rdx
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
	testb	$1, %cl
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_5
.LBB0_2:                                # %offset.dispatch.113
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	120(%rsp), %ecx                 # 4-byte Reload
	movl	72(%rsp), %esi                  # 4-byte Reload
	movb	127(%rsp), %dil                 # 1-byte Reload
	movq	96(%rsp), %rax                  # 8-byte Reload
	addq	$4, %rax
	movq	%rax, 40(%rsp)                  # 8-byte Spill
	movl	$1, %edx
	testb	$1, %dil
	movl	%esi, 52(%rsp)                  # 4-byte Spill
	movl	%edx, 56(%rsp)                  # 4-byte Spill
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB0_3
	jmp	.LBB0_7
.LBB0_3:                                # %offset.entry.113
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	40(%rsp), %rax                  # 8-byte Reload
	movl	72(%rsp), %esi                  # 4-byte Reload
	movl	108(%rsp), %edi                 # 4-byte Reload
	movq	80(%rsp), %rcx                  # 8-byte Reload
	movl	120(%rsp), %r8d                 # 4-byte Reload
	movq	88(%rsp), %rdx                  # 8-byte Reload
	addq	$12, %rdx
	movslq	%r8d, %r8
	shlq	$2, %r8
	addq	%r8, %rcx
	subl	$1, %edi
	movslq	%edi, %r8
	shlq	$2, %r8
	movq	%rdx, %rdi
	addq	%r8, %rdi
	movq	%rdi, (%rsp)                    # 8-byte Spill
	movl	%esi, 12(%rsp)                  # 4-byte Spill
	movq	%rdx, 16(%rsp)                  # 8-byte Spill
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
.LBB0_4:                                # %offset.fast.113
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movq	16(%rsp), %rsi                  # 8-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	movq	(%rsp), %rdi                    # 8-byte Reload
	addl	(%rsi), %eax
	addl	(%rdx), %eax
	addl	(%rcx), %eax
	addq	$4, %rsi
	addq	$-4, %rdx
	addq	$4, %rcx
	cmpq	%rdi, %rsi
	movl	%eax, %edi
	movl	%edi, 12(%rsp)                  # 4-byte Spill
	movq	%rsi, 16(%rsp)                  # 8-byte Spill
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	jne	.LBB0_4
.LBB0_5:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %edx                 # 4-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movl	104(%rsp), %eax                 # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 128(%rsp)                 # 4-byte Spill
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
.LBB0_6:                                # %while.end.1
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
.LBB0_7:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	.cfi_def_cfa_offset 144
	movq	64(%rsp), %rax                  # 8-byte Reload
	movl	60(%rsp), %ecx                  # 4-byte Reload
	movl	56(%rsp), %edx                  # 4-byte Reload
	movl	52(%rsp), %esi                  # 4-byte Reload
	movl	108(%rsp), %edi                 # 4-byte Reload
	movq	80(%rsp), %r8                   # 8-byte Reload
	movq	88(%rsp), %r9                   # 8-byte Reload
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
	cmpl	%edi, %edx
	movl	%esi, %edi
	movl	%edi, 104(%rsp)                 # 4-byte Spill
	movl	%esi, 52(%rsp)                  # 4-byte Spill
	movl	%edx, 56(%rsp)                  # 4-byte Spill
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jl	.LBB0_7
	jmp	.LBB0_5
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
