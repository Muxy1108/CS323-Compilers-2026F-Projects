	.text
	.file	"padded_reverse-17.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rbx
	.cfi_def_cfa_offset 16
	subq	$128, %rsp
	.cfi_def_cfa_offset 144
	.cfi_offset %rbx, -16
	callq	read@PLT
	movl	%eax, 104(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	%eax, 100(%rsp)                 # 4-byte Spill
	callq	read@PLT
	movl	100(%rsp), %edx                 # 4-byte Reload
	movl	104(%rsp), %ecx                 # 4-byte Reload
	movl	%eax, 108(%rsp)                 # 4-byte Spill
	movl	%edx, %esi
	addl	%eax, %esi
	movl	%esi, 112(%rsp)                 # 4-byte Spill
	movl	$1, %eax
	cmpl	%edx, %eax
	setl	%al
	movb	%al, 118(%rsp)                  # 1-byte Spill
	movl	%edx, %edi
	subl	$2, %edi
	cmpl	$321, %edx                      # imm = 0x141
	setle	%al
	cmpl	$0, %esi
	setge	%r9b
	cmpl	$320, %esi                      # imm = 0x140
	setle	%r8b
	cmpl	$318, %edx                      # imm = 0x13E
	setle	%dl
	andb	%r9b, %al
	imull	$-1, %edi, %edi
	andb	%r8b, %al
	addl	%edi, %esi
	cmpl	$0, %esi
	setge	%sil
	andb	%sil, %al
	andb	%dl, %al
	movb	%al, 119(%rsp)                  # 1-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	movl	%eax, %ecx
	movl	%ecx, 120(%rsp)                 # 4-byte Spill
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	jge	.LBB0_6
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
                                        #     Child Loop BB0_4 Depth 2
	movb	118(%rsp), %cl                  # 1-byte Reload
	movl	108(%rsp), %edx                 # 4-byte Reload
	movl	120(%rsp), %r9d                 # 4-byte Reload
	movl	124(%rsp), %eax                 # 4-byte Reload
	movl	%eax, 72(%rsp)                  # 4-byte Spill
	movl	%r9d, 76(%rsp)                  # 4-byte Spill
	movslq	%r9d, %r8
	movabsq	$2216757315, %rdi               # imm = 0x84210843
	movq	%r8, %rsi
	imulq	%rdi, %rsi
	sarq	$36, %rsi
                                        # kill: def $esi killed $esi killed $rsi
	movl	%r9d, %r10d
	sarl	$31, %r10d
	subl	%r10d, %esi
	imull	$31, %esi, %edi
	movl	%r9d, %esi
	subl	%edi, %esi
	movl	%r9d, %edi
	addl	%edx, %edi
	movslq	%edi, %rdx
	movabsq	$2216757315, %r11               # imm = 0x84210843
	imulq	%r11, %rdx
	sarq	$36, %rdx
                                        # kill: def $edx killed $edx killed $rdx
	movl	%edi, %r11d
	sarl	$31, %r11d
	subl	%r11d, %edx
	imull	$31, %edx, %edx
	subl	%edx, %edi
	movq	spl.global.x@GOTPCREL(%rip), %rdx
	movslq	%esi, %r11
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
	movslq	%edi, %r11
	imulq	$1284, %r11, %r11               # imm = 0x504
	addq	%r11, %rdx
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
	movq	spl.global.x@GOTPCREL(%rip), %rdx
	movslq	%edi, %rdi
	imulq	$1284, %rdi, %rdi               # imm = 0x504
	addq	%rdi, %rdx
	movq	%rdx, 80(%rsp)                  # 8-byte Spill
	movq	spl.global.y@GOTPCREL(%rip), %rdx
	movslq	%esi, %rsi
	imulq	$1284, %rsi, %rsi               # imm = 0x504
	addq	%rsi, %rdx
	movq	%rdx, 88(%rsp)                  # 8-byte Spill
	testb	$1, %cl
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_5
.LBB0_2:                                # %offset.dispatch.113
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	112(%rsp), %ecx                 # 4-byte Reload
	movl	72(%rsp), %esi                  # 4-byte Reload
	movb	119(%rsp), %dil                 # 1-byte Reload
	movq	80(%rsp), %rax                  # 8-byte Reload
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
	movq	40(%rsp), %rdx                  # 8-byte Reload
	movl	72(%rsp), %esi                  # 4-byte Reload
	movl	100(%rsp), %edi                 # 4-byte Reload
	movq	80(%rsp), %rax                  # 8-byte Reload
	movq	88(%rsp), %rcx                  # 8-byte Reload
	movl	112(%rsp), %r8d                 # 4-byte Reload
	movslq	%r8d, %r8
	shlq	$2, %r8
	addq	%r8, %rcx
	addq	$16, %rax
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
	subl	(%rcx), %eax
	addq	$4, %rsi
	addq	$-4, %rdx
	addq	$4, %rcx
	cmpq	%rdi, %rsi
	movl	%eax, %edi
	movl	%edi, 12(%rsp)                  # 4-byte Spill
	movq	%rsi, 16(%rsp)                  # 8-byte Spill
	movq	%rdx, 24(%rsp)                  # 8-byte Spill
	movq	%rcx, 32(%rsp)                  # 8-byte Spill
	movl	%eax, 96(%rsp)                  # 4-byte Spill
	jne	.LBB0_4
.LBB0_5:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movl	104(%rsp), %edx                 # 4-byte Reload
	movl	76(%rsp), %ecx                  # 4-byte Reload
	movl	96(%rsp), %eax                  # 4-byte Reload
	addl	$1, %ecx
	cmpl	%edx, %ecx
	movl	%ecx, 120(%rsp)                 # 4-byte Spill
	movl	%eax, 124(%rsp)                 # 4-byte Spill
	jl	.LBB0_1
.LBB0_6:                                # %while.end.1
	movl	124(%rsp), %edi                 # 4-byte Reload
	callq	write@PLT
	movq	spl.global.x@GOTPCREL(%rip), %rax
	movl	(%rax), %edi
	callq	write@PLT
	movq	spl.global.y@GOTPCREL(%rip), %rax
	movl	4(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$128, %rsp
	.cfi_def_cfa_offset 16
	popq	%rbx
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
	movl	100(%rsp), %edi                 # 4-byte Reload
	movq	80(%rsp), %r8                   # 8-byte Reload
	movq	88(%rsp), %r9                   # 8-byte Reload
	addl	(%rax), %esi
	movslq	%ecx, %r10
	addl	(%r9,%r10,4), %esi
	movl	%edx, %r9d
	addl	$3, %r9d
	movslq	%r9d, %r9
	subl	(%r8,%r9,4), %esi
	addl	$1, %edx
	subl	$1, %ecx
	addq	$4, %rax
	cmpl	%edi, %edx
	movl	%esi, %edi
	movl	%edi, 96(%rsp)                  # 4-byte Spill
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
