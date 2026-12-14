--- R/matrix_tiles-6.s	2026-12-14 18:40:51.401725303 +0800
+++ A/matrix_tiles-6.s	2026-12-14 18:40:59.149701785 +0800
@@ -6,71 +6,66 @@
 main0:                                  # @main0
 	.cfi_startproc
 # %bb.0:                                # %entry
-	subq	$232, %rsp
-	.cfi_def_cfa_offset 240
+	subq	$216, %rsp
+	.cfi_def_cfa_offset 224
 	callq	read@PLT
-	movl	%eax, 156(%rsp)                 # 4-byte Spill
+	movl	%eax, 148(%rsp)                 # 4-byte Spill
 	callq	read@PLT
-	movl	%eax, 160(%rsp)                 # 4-byte Spill
+	movl	%eax, 152(%rsp)                 # 4-byte Spill
 	callq	read@PLT
-	movl	160(%rsp), %edx                 # 4-byte Reload
-	movl	%eax, 164(%rsp)                 # 4-byte Spill
-	movl	%edx, %eax
+	movl	152(%rsp), %ecx                 # 4-byte Reload
+	movl	%eax, 156(%rsp)                 # 4-byte Spill
+	movl	%ecx, %eax
 	addl	$1, %eax
-	movl	%eax, 168(%rsp)                 # 4-byte Spill
+	movl	%eax, 160(%rsp)                 # 4-byte Spill
 	xorl	%eax, %eax
-	cmpl	%edx, %eax
+	cmpl	%ecx, %eax
 	setl	%sil
-	movb	%sil, 175(%rsp)                 # 1-byte Spill
+	movb	%sil, 167(%rsp)                 # 1-byte Spill
 	movq	spl.global.left@GOTPCREL(%rip), %rcx
-	movq	%rcx, 176(%rsp)                 # 8-byte Spill
+	movq	%rcx, 168(%rsp)                 # 8-byte Spill
 	movq	spl.global.right@GOTPCREL(%rip), %rax
-	movslq	%edx, %rdi
-	shlq	$8, %rdi
-	movq	%rcx, %rdx
-	addq	%rdi, %rdx
-	movq	%rdx, 184(%rsp)                 # 8-byte Spill
 	xorl	%edx, %edx
 	testb	$1, %sil
-	movl	%edx, 196(%rsp)                 # 4-byte Spill
-	movq	%rcx, 200(%rsp)                 # 8-byte Spill
-	movq	%rax, 208(%rsp)                 # 8-byte Spill
+	movl	%edx, 180(%rsp)                 # 4-byte Spill
+	movq	%rcx, 184(%rsp)                 # 8-byte Spill
+	movq	%rax, 192(%rsp)                 # 8-byte Spill
 	jne	.LBB0_1
 	jmp	.LBB0_4
 .LBB0_1:                                # %while.body.0
                                         # =>This Loop Header: Depth=1
                                         #     Child Loop BB0_2 Depth 2
-	movb	175(%rsp), %sil                 # 1-byte Reload
-	movl	160(%rsp), %edx                 # 4-byte Reload
-	movl	196(%rsp), %edi                 # 4-byte Reload
-	movq	200(%rsp), %rcx                 # 8-byte Reload
-	movq	208(%rsp), %rax                 # 8-byte Reload
-	movq	%rax, 96(%rsp)                  # 8-byte Spill
-	movq	%rcx, 104(%rsp)                 # 8-byte Spill
-	movl	%edi, 112(%rsp)                 # 4-byte Spill
+	movb	167(%rsp), %sil                 # 1-byte Reload
+	movl	152(%rsp), %edx                 # 4-byte Reload
+	movl	180(%rsp), %edi                 # 4-byte Reload
+	movq	184(%rsp), %rcx                 # 8-byte Reload
+	movq	192(%rsp), %rax                 # 8-byte Reload
+	movq	%rax, 88(%rsp)                  # 8-byte Spill
+	movq	%rcx, 96(%rsp)                  # 8-byte Spill
+	movl	%edi, 104(%rsp)                 # 4-byte Spill
 	imull	$0, %edi, %edi
-	movl	%edi, 116(%rsp)                 # 4-byte Spill
+	movl	%edi, 108(%rsp)                 # 4-byte Spill
 	movslq	%edx, %rdi
 	shlq	$2, %rdi
 	movq	%rcx, %rdx
 	addq	%rdi, %rdx
-	movq	%rdx, 120(%rsp)                 # 8-byte Spill
+	movq	%rdx, 112(%rsp)                 # 8-byte Spill
 	xorl	%edx, %edx
 	testb	$1, %sil
-	movl	%edx, 132(%rsp)                 # 4-byte Spill
-	movq	%rcx, 136(%rsp)                 # 8-byte Spill
-	movq	%rax, 144(%rsp)                 # 8-byte Spill
+	movl	%edx, 124(%rsp)                 # 4-byte Spill
+	movq	%rcx, 128(%rsp)                 # 8-byte Spill
+	movq	%rax, 136(%rsp)                 # 8-byte Spill
 	jne	.LBB0_2
 	jmp	.LBB0_3
 .LBB0_2:                                # %while.body.2
                                         #   Parent Loop BB0_1 Depth=1
                                         # =>  This Inner Loop Header: Depth=2
-	movq	144(%rsp), %rax                 # 8-byte Reload
-	movq	136(%rsp), %rcx                 # 8-byte Reload
-	movl	132(%rsp), %edx                 # 4-byte Reload
-	movq	120(%rsp), %rsi                 # 8-byte Reload
-	movl	112(%rsp), %edi                 # 4-byte Reload
-	movl	116(%rsp), %r8d                 # 4-byte Reload
+	movq	136(%rsp), %rax                 # 8-byte Reload
+	movq	128(%rsp), %rcx                 # 8-byte Reload
+	movl	124(%rsp), %edx                 # 4-byte Reload
+	movq	112(%rsp), %rsi                 # 8-byte Reload
+	movl	104(%rsp), %edi                 # 4-byte Reload
+	movl	108(%rsp), %r8d                 # 4-byte Reload
 	addl	%edx, %r8d
 	movl	%r8d, (%rcx)
 	imull	$11, %edx, %r8d
@@ -81,71 +76,68 @@
 	addq	$4, %rcx
 	addq	$4, %rax
 	cmpq	%rsi, %rcx
-	movl	%edx, 132(%rsp)                 # 4-byte Spill
-	movq	%rcx, 136(%rsp)                 # 8-byte Spill
-	movq	%rax, 144(%rsp)                 # 8-byte Spill
+	movl	%edx, 124(%rsp)                 # 4-byte Spill
+	movq	%rcx, 128(%rsp)                 # 8-byte Spill
+	movq	%rax, 136(%rsp)                 # 8-byte Spill
 	jne	.LBB0_2
 .LBB0_3:                                # %while.end.3
                                         #   in Loop: Header=BB0_1 Depth=1
-	movq	184(%rsp), %rsi                 # 8-byte Reload
-	movq	96(%rsp), %rax                  # 8-byte Reload
-	movq	104(%rsp), %rcx                 # 8-byte Reload
-	movl	112(%rsp), %edx                 # 4-byte Reload
+	movl	152(%rsp), %esi                 # 4-byte Reload
+	movq	88(%rsp), %rax                  # 8-byte Reload
+	movq	96(%rsp), %rcx                  # 8-byte Reload
+	movl	104(%rsp), %edx                 # 4-byte Reload
 	addl	$1, %edx
 	addq	$256, %rcx                      # imm = 0x100
 	addq	$256, %rax                      # imm = 0x100
-	cmpq	%rsi, %rcx
-	movl	%edx, 196(%rsp)                 # 4-byte Spill
-	movq	%rcx, 200(%rsp)                 # 8-byte Spill
-	movq	%rax, 208(%rsp)                 # 8-byte Spill
-	jne	.LBB0_1
+	cmpl	%esi, %edx
+	movl	%edx, 180(%rsp)                 # 4-byte Spill
+	movq	%rcx, 184(%rsp)                 # 8-byte Spill
+	movq	%rax, 192(%rsp)                 # 8-byte Spill
+	jl	.LBB0_1
 .LBB0_4:                                # %while.end.1
-	movl	156(%rsp), %ecx                 # 4-byte Reload
-	movq	176(%rsp), %rax                 # 8-byte Reload
-	movl	168(%rsp), %edx                 # 4-byte Reload
-	xorl	%esi, %esi
-	cmpl	%edx, %esi
-	setl	%sil
-	movb	%sil, 71(%rsp)                  # 1-byte Spill
-	movq	spl.global.out@GOTPCREL(%rip), %rsi
-	movq	%rsi, 72(%rsp)                  # 8-byte Spill
-	movslq	%edx, %rdx
-	shlq	$8, %rdx
-	addq	%rdx, %rax
-	movq	%rax, 80(%rsp)                  # 8-byte Spill
+	movl	148(%rsp), %ecx                 # 4-byte Reload
+	movl	160(%rsp), %edx                 # 4-byte Reload
+	xorl	%eax, %eax
+	cmpl	%edx, %eax
+	setl	%al
+	movb	%al, 71(%rsp)                   # 1-byte Spill
+	movq	spl.global.out@GOTPCREL(%rip), %rax
+	movq	%rax, 72(%rsp)                  # 8-byte Spill
 	xorl	%eax, %eax
 	cmpl	%ecx, %eax
 	movl	%eax, %ecx
-	movl	%ecx, 88(%rsp)                  # 4-byte Spill
-	movl	%eax, 92(%rsp)                  # 4-byte Spill
+	movl	%ecx, 80(%rsp)                  # 4-byte Spill
+	movl	%eax, 84(%rsp)                  # 4-byte Spill
 	jge	.LBB0_12
 .LBB0_5:                                # %while.body.4
                                         # =>This Loop Header: Depth=1
                                         #     Child Loop BB0_6 Depth 2
                                         #       Child Loop BB0_7 Depth 3
                                         #         Child Loop BB0_8 Depth 4
-	movq	176(%rsp), %rcx                 # 8-byte Reload
-	movl	164(%rsp), %r8d                 # 4-byte Reload
-	movl	160(%rsp), %esi                 # 4-byte Reload
-	movl	88(%rsp), %edi                  # 4-byte Reload
-	movl	92(%rsp), %eax                  # 4-byte Reload
-	movl	%eax, 32(%rsp)                  # 4-byte Spill
-	movl	%edi, 36(%rsp)                  # 4-byte Spill
+	movq	168(%rsp), %rcx                 # 8-byte Reload
+	movb	71(%rsp), %sil                  # 1-byte Reload
+	movl	156(%rsp), %r8d                 # 4-byte Reload
+	movl	152(%rsp), %r9d                 # 4-byte Reload
+	movl	80(%rsp), %edi                  # 4-byte Reload
+	movl	84(%rsp), %eax                  # 4-byte Reload
+	movl	%eax, 28(%rsp)                  # 4-byte Spill
+	movl	%edi, 32(%rsp)                  # 4-byte Spill
 	movl	%edi, %eax
 	cltd
-	idivl	%esi
+	idivl	%r9d
 	movq	72(%rsp), %rax                  # 8-byte Reload
 	movl	%edx, %r9d
-	movb	71(%rsp), %dl                   # 1-byte Reload
-	movl	%r9d, 40(%rsp)                  # 4-byte Spill
-	movq	spl.global.left@GOTPCREL(%rip), %rsi
+	movl	%r9d, 36(%rsp)                  # 4-byte Spill
+	movq	spl.global.left@GOTPCREL(%rip), %rdx
 	movslq	%r9d, %r9
 	shlq	$8, %r9
-	addq	%r9, %rsi
+	addq	%r9, %rdx
 	addl	%r8d, %edi
-	movl	%edi, 44(%rsp)                  # 4-byte Spill
-	movl	%edi, (%rsi)
-	testb	$1, %dl
+	movl	%edi, 40(%rsp)                  # 4-byte Spill
+	movl	%edi, (%rdx)
+	xorl	%edx, %edx
+	testb	$1, %sil
+	movl	%edx, 44(%rsp)                  # 4-byte Spill
 	movq	%rcx, 48(%rsp)                  # 8-byte Spill
 	movq	%rax, 56(%rsp)                  # 8-byte Spill
 	jne	.LBB0_6
@@ -155,12 +147,14 @@
                                         # =>  This Loop Header: Depth=2
                                         #       Child Loop BB0_7 Depth 3
                                         #         Child Loop BB0_8 Depth 4
-	movb	175(%rsp), %al                  # 1-byte Reload
-	movq	48(%rsp), %rcx                  # 8-byte Reload
-	movq	56(%rsp), %rdx                  # 8-byte Reload
+	movb	167(%rsp), %al                  # 1-byte Reload
+	movl	44(%rsp), %ecx                  # 4-byte Reload
+	movq	48(%rsp), %rdx                  # 8-byte Reload
+	movq	56(%rsp), %rsi                  # 8-byte Reload
+	movq	%rsi, 8(%rsp)                   # 8-byte Spill
 	movq	%rdx, 16(%rsp)                  # 8-byte Spill
-	movq	%rcx, 24(%rsp)                  # 8-byte Spill
-	movl	$0, 228(%rsp)
+	movl	%ecx, 24(%rsp)                  # 4-byte Spill
+	movl	$0, 212(%rsp)
 	testb	$1, %al
 	jne	.LBB0_7
 	jmp	.LBB0_10
@@ -169,11 +163,11 @@
                                         #     Parent Loop BB0_6 Depth=2
                                         # =>    This Loop Header: Depth=3
                                         #         Child Loop BB0_8 Depth 4
-	movb	175(%rsp), %al                  # 1-byte Reload
-	movl	$0, 224(%rsp)
-	movl	$0, 220(%rsp)
-	movl	228(%rsp), %ecx
-	movl	%ecx, 12(%rsp)                  # 4-byte Spill
+	movb	167(%rsp), %al                  # 1-byte Reload
+	movl	$0, 208(%rsp)
+	movl	$0, 204(%rsp)
+	movl	212(%rsp), %ecx
+	movl	%ecx, 4(%rsp)                   # 4-byte Spill
 	testb	$1, %al
 	jne	.LBB0_8
 	jmp	.LBB0_9
@@ -182,11 +176,11 @@
                                         #     Parent Loop BB0_6 Depth=2
                                         #       Parent Loop BB0_7 Depth=3
                                         # =>      This Inner Loop Header: Depth=4
-	movl	160(%rsp), %ecx                 # 4-byte Reload
-	movl	12(%rsp), %r8d                  # 4-byte Reload
-	movq	24(%rsp), %rsi                  # 8-byte Reload
-	movl	220(%rsp), %edx
-	movl	224(%rsp), %eax
+	movl	152(%rsp), %ecx                 # 4-byte Reload
+	movl	4(%rsp), %r8d                   # 4-byte Reload
+	movq	16(%rsp), %rsi                  # 8-byte Reload
+	movl	204(%rsp), %edx
+	movl	208(%rsp), %eax
 	movslq	%eax, %rdi
 	movl	(%rsi,%rdi,4), %esi
 	movq	spl.global.right@GOTPCREL(%rip), %rdi
@@ -196,65 +190,68 @@
 	movslq	%r8d, %r8
 	imull	(%rdi,%r8,4), %esi
 	addl	%esi, %edx
-	movl	%edx, 220(%rsp)
+	movl	%edx, 204(%rsp)
 	addl	$1, %eax
-	movl	%eax, 224(%rsp)
+	movl	%eax, 208(%rsp)
 	cmpl	%ecx, %eax
 	jl	.LBB0_8
 .LBB0_9:                                # %while.end.11
                                         #   in Loop: Header=BB0_7 Depth=3
-	movl	160(%rsp), %ecx                 # 4-byte Reload
-	movq	16(%rsp), %rdx                  # 8-byte Reload
-	movl	228(%rsp), %eax
-	movl	220(%rsp), %edi
+	movl	152(%rsp), %ecx                 # 4-byte Reload
+	movq	8(%rsp), %rdx                   # 8-byte Reload
+	movl	212(%rsp), %eax
+	movl	204(%rsp), %edi
 	movslq	%eax, %rsi
 	movl	%edi, (%rdx,%rsi,4)
 	addl	$1, %eax
-	movl	%eax, 228(%rsp)
+	movl	%eax, 212(%rsp)
 	cmpl	%ecx, %eax
 	jl	.LBB0_7
 .LBB0_10:                               # %while.end.9
                                         #   in Loop: Header=BB0_6 Depth=2
-	movq	80(%rsp), %rdx                  # 8-byte Reload
-	movq	16(%rsp), %rax                  # 8-byte Reload
-	movq	24(%rsp), %rcx                  # 8-byte Reload
+	movl	160(%rsp), %esi                 # 4-byte Reload
+	movq	8(%rsp), %rax                   # 8-byte Reload
+	movq	16(%rsp), %rcx                  # 8-byte Reload
+	movl	24(%rsp), %edx                  # 4-byte Reload
+	addl	$1, %edx
 	addq	$256, %rcx                      # imm = 0x100
 	addq	$256, %rax                      # imm = 0x100
-	cmpq	%rdx, %rcx
+	cmpl	%esi, %edx
+	movl	%edx, 44(%rsp)                  # 4-byte Spill
 	movq	%rcx, 48(%rsp)                  # 8-byte Spill
 	movq	%rax, 56(%rsp)                  # 8-byte Spill
-	jne	.LBB0_6
+	jl	.LBB0_6
 .LBB0_11:                               # %while.end.7
                                         #   in Loop: Header=BB0_5 Depth=1
-	movl	36(%rsp), %ecx                  # 4-byte Reload
-	movl	160(%rsp), %edi                 # 4-byte Reload
-	movl	44(%rsp), %eax                  # 4-byte Reload
-	movl	40(%rsp), %edx                  # 4-byte Reload
+	movl	32(%rsp), %ecx                  # 4-byte Reload
+	movl	152(%rsp), %edi                 # 4-byte Reload
+	movl	40(%rsp), %eax                  # 4-byte Reload
+	movl	36(%rsp), %edx                  # 4-byte Reload
 	movq	spl.global.out@GOTPCREL(%rip), %rsi
 	movslq	%edx, %rdx
 	shlq	$8, %rdx
 	addq	%rdx, %rsi
 	cltd
 	idivl	%edi
-	movl	32(%rsp), %eax                  # 4-byte Reload
+	movl	28(%rsp), %eax                  # 4-byte Reload
 	movl	%edx, %edi
-	movl	156(%rsp), %edx                 # 4-byte Reload
+	movl	148(%rsp), %edx                 # 4-byte Reload
 	movslq	%edi, %rdi
 	addl	(%rsi,%rdi,4), %eax
 	addl	$1, %ecx
 	cmpl	%edx, %ecx
-	movl	%ecx, 88(%rsp)                  # 4-byte Spill
-	movl	%eax, 92(%rsp)                  # 4-byte Spill
+	movl	%ecx, 80(%rsp)                  # 4-byte Spill
+	movl	%eax, 84(%rsp)                  # 4-byte Spill
 	jl	.LBB0_5
 .LBB0_12:                               # %while.end.5
-	movl	92(%rsp), %edi                  # 4-byte Reload
+	movl	84(%rsp), %edi                  # 4-byte Reload
 	callq	write@PLT
                                         # kill: def $ecx killed $eax
 	movq	72(%rsp), %rax                  # 8-byte Reload
 	movl	(%rax), %edi
 	callq	write@PLT
                                         # kill: def $ecx killed $eax
-	movl	160(%rsp), %eax                 # 4-byte Reload
+	movl	152(%rsp), %eax                 # 4-byte Reload
 	subl	$1, %eax
 	movq	spl.global.out@GOTPCREL(%rip), %rcx
 	movslq	%eax, %rdx
@@ -265,7 +262,7 @@
 	cltq
 	callq	write@PLT
 	xorl	%eax, %eax
-	addq	$232, %rsp
+	addq	$216, %rsp
 	.cfi_def_cfa_offset 8
 	retq
 .Lfunc_end0:
