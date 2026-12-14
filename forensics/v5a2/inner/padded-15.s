	.text
	.file	"padded-15.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$152, %rsp
	.cfi_def_cfa_offset 160
	callq	read@PLT
	movl	%eax, 128(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	124(%rsp), %edx                 # 4-byte Reload
	movl	128(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, 132(%rsp)                 # 4-byte Spill
	movl	%edx, %esi
	addl	%eax, %esi
	movl	%esi, 136(%rsp)                 # 4-byte Spill
	movl	$1, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 142(%rsp)                  # 1-byte Spill
	movl	%edx, %edi
	subl	$2, %edi
	cmpl	$131, %edx
	setle	%al
	cmpl	$-2, %esi
	setge	%r9b
	cmpl	$128, %esi
	setle	%r8b
	cmpl	$130, %edx
	setle	%dl
	andb	%r9b, %al
	imull	$-1, %edi, %edi
	andb	%r8b, %al
	addl	%edi, %esi
	cmpl	$-2, %esi
	setge	%sil
	andb	%sil, %al
	andb	%dl, %al
	movb	%al, 143(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 144(%rsp)                 # 4-byte Spill
	movl	%eax, 148(%rsp)                 # 4-byte Spill
	jge	.LBB0_6
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_4 Depth 2
	movb	142(%rsp), %cl                  # 1-byte Reload
	movl	132(%rsp), %edx                 # 4-byte Reload
	movl	144(%rsp), %r8d                 # 4-byte Reload
	movl	148(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 88(%rsp)                  # 4-byte Spill
	movl	%r8d, 92(%rsp)                  # 4-byte Spill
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
	imulq	$524, %r10, %r10                # imm = 0x20C
	addq	%r10, %rdx
	movq	%rdx, 96(%rsp)                  # 8-byte Spill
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
	imulq	$524, %r10, %r10                # imm = 0x20C
	addq	%r10, %rdx
	movq	%rdx, 104(%rsp)                 # 8-byte Spill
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
	imulq	$524, %rsi, %rsi                # imm = 0x20C
	addq	%rsi, %rdx
	movq	%rdx, 112(%rsp)                 # 8-byte Spill
	testb	$1, %cl
	movl	%eax, 120(%rsp)                 # 4-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_5
.LBB0_2:                                # %offset.dispatch.114
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	136(%rsp), %edx                 # 4-byte Reload
	movl	88(%rsp), %edi                  # 4-byte Reload
	movb	143(%rsp), %r8b                 # 1-byte Reload
	movq	112(%rsp), %rax                 # 8-byte Reload
	movq	96(%rsp), %rcx                  # 8-byte Reload
	addq	$4, %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	addq	$8, %rax
	movq	%rax, 48(%rsp)                  # 8-byte Spill
	movl	$1, %esi
	testb	$1, %r8b
	movl	%edi, 60(%rsp)                  # 4-byte Spill
	movl	%esi, 64(%rsp)                  # 4-byte Spill
	movl	%edx, 68(%rsp)                  # 4-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
	jne	.LBB0_3
	jmp	.LBB0_7
.LBB0_3:                                # %offset.entry.114
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	48(%rsp), %rax                  # 8-byte Reload
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movl	88(%rsp), %esi                  # 4-byte Reload
	movl	124(%rsp), %edi                 # 4-byte Reload
	movq	104(%rsp), %rcx                 # 8-byte Reload
	movl	136(%rsp), %r8d                 # 4-byte Reload
	addl	$2, %r8d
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
.LBB0_4:                                # %offset.fast.114
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	32(%rsp), %rcx                  # 8-byte Reload
	movq	24(%rsp), %rdx                  # 8-byte Reload
	movq	16(%rsp), %rsi                  # 8-byte Reload
	movl	12(%rsp), %eax                  # 4-byte Reload
	movq	(%rsp), %rdi                    # 8-byte Reload
	addl	(%rsi), %eax
	movl	(%rdx), %r8d
	imull	(%rcx), %r8d
	addl	%r8d, %eax
	addq	$4, %rsi
	addq	$-4, %rdx
	addq	$4, %rcx
	cmpq	%rdi, %rsi
	movl	%eax, %edi
	movl	%edi, 12(%rsp)                  # 4-byte Spill
	movq	%rsi, 16(%rsp)                  # 8-byte Spill
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movl	%eax, 120(%rsp)                 # 4-byte Spill
	jne	.LBB0_4
.LBB0_5:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	128(%rsp), %edx                 # 4-byte Reload
	movl	92(%rsp), %ecx                  # 4-byte Reload
	movl	120(%rsp), %eax                 # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 144(%rsp)                 # 4-byte Spill
	movl	%eax, 148(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
.LBB0_6:                                # %while.end.1
	movl	148(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$152, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_7:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	.cfi_def_cfa_offset 160
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	72(%rsp), %rcx                  # 8-byte Reload
	movl	68(%rsp), %edx                  # 4-byte Reload
	movl	64(%rsp), %esi                  # 4-byte Reload
	movl	60(%rsp), %edi                  # 4-byte Reload
	movl	124(%rsp), %r8d                 # 4-byte Reload
	movq	104(%rsp), %r9                  # 8-byte Reload
	addl	(%rcx), %edi
	movl	%edx, %r10d
	addl	$2, %r10d
	movslq	%r10d, %r10
	movl	(%r9,%r10,4), %r9d
	addl	$1, %esi
	imull	(%rax), %r9d
	addl	%r9d, %edi
	subl	$1, %edx
	addq	$4, %rcx
	addq	$4, %rax
	cmpl	%r8d, %esi
	movl	%edi, %r8d
	movl	%r8d, 120(%rsp)                 # 4-byte Spill
	movl	%edi, 60(%rsp)                  # 4-byte Spill
	movl	%esi, 64(%rsp)                  # 4-byte Spill
	movl	%edx, 68(%rsp)                  # 4-byte Spill
	movq	%rcx, 72(%rsp)                  # 8-byte Spill
	movq	%rax, 80(%rsp)                  # 8-byte Spill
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
