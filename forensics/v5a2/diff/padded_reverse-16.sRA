--- R/padded_reverse-16.s	2026-12-14 18:40:55.258835776 +0800
+++ A/padded_reverse-16.s	2026-12-14 18:41:02.911508469 +0800
@@ -12,152 +12,158 @@
 	.cfi_def_cfa_offset 24
 	pushq	%rbx
 	.cfi_def_cfa_offset 32
-	subq	$80, %rsp
-	.cfi_def_cfa_offset 112
+	subq	$96, %rsp
+	.cfi_def_cfa_offset 128
 	.cfi_offset %rbx, -32
 	.cfi_offset %r14, -24
 	.cfi_offset %rbp, -16
 	callq	read@PLT
-	movl	%eax, 48(%rsp)                  # 4-byte Spill
+	movl	%eax, 64(%rsp)                  # 4-byte Spill
 	callq	read@PLT
-	movl	%eax, 52(%rsp)                  # 4-byte Spill
+	movl	%eax, 68(%rsp)                  # 4-byte Spill
 	callq	read@PLT
-	movl	48(%rsp), %ecx                  # 4-byte Reload
+	movl	64(%rsp), %ecx                  # 4-byte Reload
 	movl	%eax, %esi
-	movl	52(%rsp), %eax                  # 4-byte Reload
-	movl	%esi, 56(%rsp)                  # 4-byte Spill
+	movl	68(%rsp), %eax                  # 4-byte Reload
+	movl	%esi, 72(%rsp)                  # 4-byte Spill
 	movl	%eax, %edx
 	addl	%esi, %edx
-	movl	$1, %esi
-	cmpl	%eax, %esi
-	setl	%sil
-	movb	%sil, 63(%rsp)                  # 1-byte Spill
-	addl	$1, %edx
-	movl	%edx, 64(%rsp)                  # 4-byte Spill
+	movl	%edx, 76(%rsp)                  # 4-byte Spill
+	movl	$1, %edx
+	cmpl	%eax, %edx
+	setl	%dl
+	movb	%dl, 83(%rsp)                   # 1-byte Spill
 	subl	$1, %eax
-	movl	%eax, 68(%rsp)                  # 4-byte Spill
+	movl	%eax, 84(%rsp)                  # 4-byte Spill
 	xorl	%eax, %eax
 	cmpl	%ecx, %eax
 	movl	%eax, %ecx
-	movl	%ecx, 72(%rsp)                  # 4-byte Spill
-	movl	%eax, 76(%rsp)                  # 4-byte Spill
+	movl	%ecx, 88(%rsp)                  # 4-byte Spill
+	movl	%eax, 92(%rsp)                  # 4-byte Spill
 	jge	.LBB0_4
 .LBB0_1:                                # %while.body.0
                                         # =>This Loop Header: Depth=1
                                         #     Child Loop BB0_2 Depth 2
-	movb	63(%rsp), %dil                  # 1-byte Reload
-	movl	68(%rsp), %r8d                  # 4-byte Reload
-	movl	64(%rsp), %r9d                  # 4-byte Reload
-	movl	56(%rsp), %ecx                  # 4-byte Reload
-	movl	72(%rsp), %r10d                 # 4-byte Reload
-	movl	76(%rsp), %esi                  # 4-byte Reload
-	movl	%r10d, 4(%rsp)                  # 4-byte Spill
-	movslq	%r10d, %rdx
+	movl	76(%rsp), %ecx                  # 4-byte Reload
+	movb	83(%rsp), %dil                  # 1-byte Reload
+	movl	84(%rsp), %edx                  # 4-byte Reload
+	movl	72(%rsp), %eax                  # 4-byte Reload
+	movl	88(%rsp), %r9d                  # 4-byte Reload
+	movl	92(%rsp), %esi                  # 4-byte Reload
+	movl	%r9d, 12(%rsp)                  # 4-byte Spill
+	movslq	%r9d, %r8
 	movabsq	$2216757315, %r11               # imm = 0x84210843
-	movq	%rdx, %rax
-	imulq	%r11, %rax
-	sarq	$36, %rax
-                                        # kill: def $eax killed $eax killed $rax
+	movq	%r8, %r10
+	imulq	%r11, %r10
+	sarq	$36, %r10
 	movl	%r10d, %r11d
-	sarl	$31, %r11d
-	subl	%r11d, %eax
-	imull	$31, %eax, %ebx
-	movl	%r10d, %eax
-	subl	%ebx, %eax
-	movl	%r10d, %ebx
-	addl	%ecx, %ebx
-	movslq	%ebx, %rcx
+	movl	%r9d, %r10d
+	sarl	$31, %r10d
+	subl	%r10d, %r11d
+	imull	$31, %r11d, %r11d
+	movl	%r9d, %ebx
+	subl	%r11d, %ebx
+	movl	%r9d, %r11d
+	addl	%eax, %r11d
+	movslq	%r11d, %rax
 	movabsq	$2216757315, %r14               # imm = 0x84210843
-	imulq	%r14, %rcx
-	sarq	$36, %rcx
-                                        # kill: def $ecx killed $ecx killed $rcx
-	movl	%ebx, %ebp
-	sarl	$31, %ebp
-	subl	%ebp, %ecx
-	imull	$31, %ecx, %ecx
-	subl	%ecx, %ebx
-	movq	spl.global.x@GOTPCREL(%rip), %rcx
-	cltq
-	imulq	$772, %rax, %rax                # imm = 0x304
-	addq	%rax, %rcx
-	imulq	$1808407283, %rdx, %rax         # imm = 0x6BCA1AF3
-	sarq	$35, %rax
+	imulq	%r14, %rax
+	sarq	$36, %rax
                                         # kill: def $eax killed $eax killed $rax
-	subl	%r11d, %eax
-	imull	$19, %eax, %ebp
-	movl	%r10d, %eax
+	movl	%r11d, %ebp
+	sarl	$31, %ebp
 	subl	%ebp, %eax
-	movl	%r10d, %ebp
-	addl	%esi, %ebp
-	cltq
-	movl	%ebp, (%rcx,%rax,4)
-	movq	spl.global.y@GOTPCREL(%rip), %rax
+	imull	$31, %eax, %eax
+	subl	%eax, %r11d
+	movq	spl.global.x@GOTPCREL(%rip), %rax
 	movslq	%ebx, %rbx
 	imulq	$772, %rbx, %rbx                # imm = 0x304
 	addq	%rbx, %rax
-	movabsq	$2987803337, %rbx               # imm = 0xB21642C9
-	imulq	%rbx, %rdx
-	sarq	$36, %rdx
-                                        # kill: def $edx killed $edx killed $rdx
-	subl	%r11d, %edx
-	imull	$23, %edx, %r11d
-	movl	%r10d, %edx
-	subl	%r11d, %edx
-	subl	%esi, %r10d
-	movslq	%edx, %rdx
-	movl	%r10d, (%rax,%rdx,4)
+	movq	%rax, 16(%rsp)                  # 8-byte Spill
+	imulq	$1808407283, %r8, %rbx          # imm = 0x6BCA1AF3
+	sarq	$35, %rbx
+                                        # kill: def $ebx killed $ebx killed $rbx
+	subl	%r10d, %ebx
+	imull	$19, %ebx, %ebp
+	movl	%r9d, %ebx
+	subl	%ebp, %ebx
+	movl	%r9d, %ebp
+	addl	%esi, %ebp
+	movslq	%ebx, %rbx
+	movl	%ebp, (%rax,%rbx,4)
+	movq	spl.global.y@GOTPCREL(%rip), %rax
+	movslq	%r11d, %r11
+	imulq	$772, %r11, %r11                # imm = 0x304
+	addq	%r11, %rax
+	movq	%rax, 24(%rsp)                  # 8-byte Spill
+	movabsq	$2987803337, %r11               # imm = 0xB21642C9
+	imulq	%r11, %r8
+	sarq	$36, %r8
+                                        # kill: def $r8d killed $r8d killed $r8
+	subl	%r10d, %r8d
+	imull	$23, %r8d, %r10d
+	movl	%r9d, %r8d
+	subl	%r10d, %r8d
+	subl	%esi, %r9d
+	movslq	%r8d, %r8
+	movl	%r9d, (%rax,%r8,4)
+	addq	$4, %rax
+	movslq	%edx, %r8
+	shlq	$2, %r8
 	movq	%rax, %rdx
-	addq	$4, %rdx
-	movslq	%r9d, %r9
-	shlq	$2, %r9
-	addq	%r9, %rcx
-	addq	$12, %rax
-	movslq	%r8d, %r9
-	shlq	$2, %r9
-	movq	%rdx, %r8
-	addq	%r9, %r8
-	movq	%r8, 8(%rsp)                    # 8-byte Spill
+	addq	%r8, %rdx
+	movq	%rdx, 32(%rsp)                  # 8-byte Spill
+	movl	$1, %edx
 	testb	$1, %dil
-	movl	%esi, 20(%rsp)                  # 4-byte Spill
-	movq	%rdx, 24(%rsp)                  # 8-byte Spill
-	movq	%rcx, 32(%rsp)                  # 8-byte Spill
-	movq	%rax, 40(%rsp)                  # 8-byte Spill
+	movl	%esi, 44(%rsp)                  # 4-byte Spill
+	movl	%edx, 48(%rsp)                  # 4-byte Spill
+	movl	%ecx, 52(%rsp)                  # 4-byte Spill
+	movq	%rax, 56(%rsp)                  # 8-byte Spill
 	jne	.LBB0_2
 	jmp	.LBB0_3
 .LBB0_2:                                # %while.body.2
                                         #   Parent Loop BB0_1 Depth=1
                                         # =>  This Inner Loop Header: Depth=2
-	movq	40(%rsp), %rax                  # 8-byte Reload
-	movq	32(%rsp), %rcx                  # 8-byte Reload
-	movq	24(%rsp), %rdx                  # 8-byte Reload
-	movl	20(%rsp), %esi                  # 4-byte Reload
-	movq	8(%rsp), %rdi                   # 8-byte Reload
-	addl	(%rdx), %esi
-	addl	(%rcx), %esi
-	movl	(%rax), %r8d
+	movq	56(%rsp), %rax                  # 8-byte Reload
+	movl	52(%rsp), %ecx                  # 4-byte Reload
+	movl	48(%rsp), %edx                  # 4-byte Reload
+	movl	44(%rsp), %esi                  # 4-byte Reload
+	movq	32(%rsp), %rdi                  # 8-byte Reload
+	movq	24(%rsp), %r8                   # 8-byte Reload
+	movq	16(%rsp), %r9                   # 8-byte Reload
+	addl	(%rax), %esi
+	movl	%ecx, %r10d
+	addl	$1, %r10d
+	movslq	%r10d, %r10
+	addl	(%r9,%r10,4), %esi
+	movl	%edx, %r9d
+	addl	$2, %r9d
+	movslq	%r9d, %r10
+	movl	(%r8,%r10,4), %r8d
+	movslq	%r9d, %r9
 	shll	%r8d
 	addl	%r8d, %esi
-	addq	$4, %rdx
-	addq	$-4, %rcx
+	addl	$1, %edx
+	subl	$1, %ecx
 	addq	$4, %rax
-	cmpq	%rdi, %rdx
-	movl	%esi, 20(%rsp)                  # 4-byte Spill
-	movq	%rdx, 24(%rsp)                  # 8-byte Spill
-	movq	%rcx, 32(%rsp)                  # 8-byte Spill
-	movq	%rax, 40(%rsp)                  # 8-byte Spill
+	cmpq	%rdi, %rax
+	movl	%esi, 44(%rsp)                  # 4-byte Spill
+	movl	%edx, 48(%rsp)                  # 4-byte Spill
+	movl	%ecx, 52(%rsp)                  # 4-byte Spill
+	movq	%rax, 56(%rsp)                  # 8-byte Spill
 	jne	.LBB0_2
 .LBB0_3:                                # %while.end.3
                                         #   in Loop: Header=BB0_1 Depth=1
-	movl	48(%rsp), %edx                  # 4-byte Reload
-	movl	4(%rsp), %ecx                   # 4-byte Reload
-	movl	20(%rsp), %eax                  # 4-byte Reload
+	movl	64(%rsp), %edx                  # 4-byte Reload
+	movl	12(%rsp), %ecx                  # 4-byte Reload
+	movl	44(%rsp), %eax                  # 4-byte Reload
 	addl	$1, %ecx
 	cmpl	%edx, %ecx
-	movl	%ecx, 72(%rsp)                  # 4-byte Spill
-	movl	%eax, 76(%rsp)                  # 4-byte Spill
+	movl	%ecx, 88(%rsp)                  # 4-byte Spill
+	movl	%eax, 92(%rsp)                  # 4-byte Spill
 	jl	.LBB0_1
 .LBB0_4:                                # %while.end.1
-	movl	76(%rsp), %edi                  # 4-byte Reload
+	movl	92(%rsp), %edi                  # 4-byte Reload
 	callq	write@PLT
 	movq	spl.global.x@GOTPCREL(%rip), %rax
 	movl	(%rax), %edi
@@ -166,7 +172,7 @@
 	movl	4(%rax), %edi
 	callq	write@PLT
 	xorl	%eax, %eax
-	addq	$80, %rsp
+	addq	$96, %rsp
 	.cfi_def_cfa_offset 32
 	popq	%rbx
 	.cfi_def_cfa_offset 24
