	.text
	.file	"v1-transpose.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$152, %rsp
	.cfi_def_cfa_offset 160
	callq	read@PLT
	movl	%eax, %ecx
	movl	%ecx, 112(%rsp)                 # 4-byte Spill
	xorl	%eax, %eax
	cmpl	%ecx, %eax
	setl	%dl
	movb	%dl, 119(%rsp)                  # 1-byte Spill
	movq	spl.global.a@GOTPCREL(%rip), %rax
	movq	%rax, 120(%rsp)                 # 8-byte Spill
	movslq	%ecx, %rsi
	shlq	$12, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 128(%rsp)                 # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 140(%rsp)                 # 4-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
	jmp	.LBB0_4
.LBB0_1:                                # %while.body.0
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	movb	119(%rsp), %dl                  # 1-byte Reload
	movl	112(%rsp), %ecx                 # 4-byte Reload
	movl	140(%rsp), %esi                 # 4-byte Reload
	movq	144(%rsp), %rax                 # 8-byte Reload
	movq	%rax, 72(%rsp)                  # 8-byte Spill
	movl	%esi, 84(%rsp)                  # 4-byte Spill
	movslq	%ecx, %rsi
	shlq	$2, %rsi
	movq	%rax, %rcx
	addq	%rsi, %rcx
	movq	%rcx, 88(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 100(%rsp)                 # 4-byte Spill
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
	jmp	.LBB0_3
.LBB0_2:                                # %while.body.2
                                        #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	104(%rsp), %rax                 # 8-byte Reload
	movl	100(%rsp), %ecx                 # 4-byte Reload
	movq	88(%rsp), %rdx                  # 8-byte Reload
	movl	84(%rsp), %esi                  # 4-byte Reload
	addl	%ecx, %esi
	movl	%esi, (%rax)
	addl	$1, %ecx
	addq	$4, %rax
	cmpq	%rdx, %rax
	movl	%ecx, 100(%rsp)                 # 4-byte Spill
	movq	%rax, 104(%rsp)                 # 8-byte Spill
	jne	.LBB0_2
.LBB0_3:                                # %while.end.3
                                        #   in Loop: Header=BB0_1 Depth=1
	movq	128(%rsp), %rdx                 # 8-byte Reload
	movq	72(%rsp), %rax                  # 8-byte Reload
	movl	84(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	addq	$4096, %rax                     # imm = 0x1000
	cmpq	%rdx, %rax
	movl	%ecx, 140(%rsp)                 # 4-byte Spill
	movq	%rax, 144(%rsp)                 # 8-byte Spill
	jne	.LBB0_1
.LBB0_4:                                # %while.end.1
	movq	120(%rsp), %rax                 # 8-byte Reload
	movb	119(%rsp), %dl                  # 1-byte Reload
	movl	112(%rsp), %esi                 # 4-byte Reload
	movq	spl.global.b@GOTPCREL(%rip), %rcx
	movq	%rcx, 40(%rsp)                  # 8-byte Spill
	movslq	%esi, %rsi
	shlq	$12, %rsi
	addq	%rsi, %rcx
	movq	%rcx, 48(%rsp)                  # 8-byte Spill
	xorl	%ecx, %ecx
	testb	$1, %dl
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB0_5
	jmp	.LBB0_8
.LBB0_5:                                # %while.body.4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_6 Depth 2
	movq	40(%rsp), %rcx                  # 8-byte Reload
	movb	119(%rsp), %dl                  # 1-byte Reload
	movl	60(%rsp), %esi                  # 4-byte Reload
	movq	64(%rsp), %rax                  # 8-byte Reload
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	movl	%esi, 20(%rsp)                  # 4-byte Spill
	testb	$1, %dl
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jne	.LBB0_6
	jmp	.LBB0_7
.LBB0_6:                                # %while.body.6
                                        #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	32(%rsp), %rax                  # 8-byte Reload
	movq	24(%rsp), %rcx                  # 8-byte Reload
	movq	48(%rsp), %rdx                  # 8-byte Reload
	movl	20(%rsp), %esi                  # 4-byte Reload
	movl	(%rax), %edi
	movslq	%esi, %rsi
	movl	%edi, (%rcx,%rsi,4)
	addq	$4096, %rcx                     # imm = 0x1000
	addq	$4, %rax
	cmpq	%rdx, %rcx
	movq	%rcx, 24(%rsp)                  # 8-byte Spill
	movq	%rax, 32(%rsp)                  # 8-byte Spill
	jne	.LBB0_6
.LBB0_7:                                # %while.end.7
                                        #   in Loop: Header=BB0_5 Depth=1
	movq	128(%rsp), %rdx                 # 8-byte Reload
	movq	8(%rsp), %rax                   # 8-byte Reload
	movl	20(%rsp), %ecx                  # 4-byte Reload
	addl	$1, %ecx
	addq	$4096, %rax                     # imm = 0x1000
	cmpq	%rdx, %rax
	movl	%ecx, 60(%rsp)                  # 4-byte Spill
	movq	%rax, 64(%rsp)                  # 8-byte Spill
	jne	.LBB0_5
.LBB0_8:                                # %while.end.5
	movl	112(%rsp), %ecx                 # 4-byte Reload
	subl	$1, %ecx
	movq	spl.global.b@GOTPCREL(%rip), %rax
	movslq	%ecx, %rcx
	shlq	$12, %rcx
	addq	%rcx, %rax
	movl	(%rax), %edi
	callq	write@PLT
	xorl	%eax, %eax
	addq	$152, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.type	spl.global.a,@object            # @spl.global.a
	.bss
	.globl	spl.global.a
	.p2align	4, 0x0
spl.global.a:
	.zero	4194304
	.size	spl.global.a, 4194304

	.type	spl.global.b,@object            # @spl.global.b
	.globl	spl.global.b
	.p2align	4, 0x0
spl.global.b:
	.zero	4194304
	.size	spl.global.b, 4194304

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
	.addrsig_sym spl.global.a
	.addrsig_sym spl.global.b
