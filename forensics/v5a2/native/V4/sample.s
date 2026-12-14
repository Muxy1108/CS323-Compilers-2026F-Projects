	.text
	.file	"sample.spl.ll"
	.globl	main0                           # -- Begin function main0
	.p2align	4, 0x90
	.type	main0,@function
main0:                                  # @main0
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	callq	read@PLT
	movl	%eax, 20(%rsp)                  # 4-byte Spill
	callq	read@PLT
	movl	20(%rsp), %edx                  # 4-byte Reload
	movl	%eax, %ecx
	xorl	%eax, %eax
	cmpl	%edx, %eax
	movl	%ecx, 24(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, %ecx
	movl	%ecx, 32(%rsp)                  # 4-byte Spill
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
.LBB0_1:                                # %while.body.0
                                        # =>This Inner Loop Header: Depth=1
	movl	20(%rsp), %ecx                  # 4-byte Reload
	movl	24(%rsp), %edx                  # 4-byte Reload
	movl	28(%rsp), %eax                  # 4-byte Reload
	movl	32(%rsp), %esi                  # 4-byte Reload
	movl	%esi, 4(%rsp)                   # 4-byte Spill
	movl	%eax, 8(%rsp)                   # 4-byte Spill
	movl	%edx, 12(%rsp)                  # 4-byte Spill
	addl	$1, %eax
	movl	%eax, 16(%rsp)                  # 4-byte Spill
	cmpl	%ecx, %eax
	jl	.LBB0_3
	jmp	.LBB0_4
.LBB0_2:                                # %while.end.1
	movl	36(%rsp), %edi                  # 4-byte Reload
	callq	write@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.LBB0_3:                                # %partial.47
                                        #   in Loop: Header=BB0_1 Depth=1
	.cfi_def_cfa_offset 48
	movl	16(%rsp), %ecx                  # 4-byte Reload
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	8(%rsp), %esi                   # 4-byte Reload
	movl	12(%rsp), %edx                  # 4-byte Reload
	imull	$17, %edx, %edx
	movslq	%esi, %rdi
	imulq	$354224107, %rdi, %rdi          # imm = 0x151D07EB
	sarq	$35, %rdi
                                        # kill: def $edi killed $edi killed $rdi
	movl	%esi, %r8d
	sarl	$31, %r8d
	subl	%r8d, %edi
	imull	$97, %edi, %edi
	subl	%edi, %esi
	addl	%esi, %edx
	movslq	%edx, %rsi
	imulq	$175916583, %rsi, %rsi          # imm = 0xA7C4627
	sarq	$44, %rsi
                                        # kill: def $esi killed $esi killed $rsi
	movl	%edx, %edi
	sarl	$31, %edi
	subl	%edi, %esi
	imull	$100003, %esi, %esi             # imm = 0x186A3
	subl	%esi, %edx
	addl	%edx, %eax
	movslq	%eax, %rsi
	imulq	$175916583, %rsi, %rsi          # imm = 0xA7C4627
	sarq	$44, %rsi
                                        # kill: def $esi killed $esi killed $rsi
	movl	%eax, %edi
	sarl	$31, %edi
	subl	%edi, %esi
	imull	$100003, %esi, %esi             # imm = 0x186A3
	subl	%esi, %eax
	imull	$17, %edx, %edx
	movslq	%ecx, %rsi
	imulq	$354224107, %rsi, %rsi          # imm = 0x151D07EB
	sarq	$35, %rsi
                                        # kill: def $esi killed $esi killed $rsi
	movl	%ecx, %edi
	sarl	$31, %edi
	subl	%edi, %esi
	imull	$97, %esi, %edi
	movl	%ecx, %esi
	subl	%edi, %esi
	addl	%esi, %edx
	movslq	%edx, %rsi
	imulq	$175916583, %rsi, %rsi          # imm = 0xA7C4627
	sarq	$44, %rsi
                                        # kill: def $esi killed $esi killed $rsi
	movl	%edx, %edi
	sarl	$31, %edi
	subl	%edi, %esi
	imull	$100003, %esi, %esi             # imm = 0x186A3
	subl	%esi, %edx
	addl	%edx, %eax
	movslq	%eax, %rsi
	imulq	$175916583, %rsi, %rsi          # imm = 0xA7C4627
	sarq	$44, %rsi
                                        # kill: def $esi killed $esi killed $rsi
	movl	%eax, %edi
	sarl	$31, %edi
	subl	%edi, %esi
	imull	$100003, %esi, %esi             # imm = 0x186A3
	subl	%esi, %eax
	addl	$1, %ecx
	movl	%edx, 24(%rsp)                  # 4-byte Spill
	movl	%ecx, 28(%rsp)                  # 4-byte Spill
	movl	%eax, 32(%rsp)                  # 4-byte Spill
	jmp	.LBB0_1
.LBB0_4:                                # %partial.48
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	8(%rsp), %ecx                   # 4-byte Reload
	movl	20(%rsp), %edx                  # 4-byte Reload
	cmpl	%edx, %ecx
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jge	.LBB0_2
# %bb.5:                                # %partial.49
	movl	4(%rsp), %eax                   # 4-byte Reload
	movl	8(%rsp), %edx                   # 4-byte Reload
	movl	12(%rsp), %ecx                  # 4-byte Reload
	imull	$17, %ecx, %ecx
	movslq	%edx, %rsi
	imulq	$354224107, %rsi, %rsi          # imm = 0x151D07EB
	sarq	$35, %rsi
                                        # kill: def $esi killed $esi killed $rsi
	movl	%edx, %edi
	sarl	$31, %edi
	subl	%edi, %esi
	imull	$97, %esi, %esi
	subl	%esi, %edx
	addl	%edx, %ecx
	movslq	%ecx, %rdx
	imulq	$175916583, %rdx, %rdx          # imm = 0xA7C4627
	sarq	$44, %rdx
                                        # kill: def $edx killed $edx killed $rdx
	movl	%ecx, %esi
	sarl	$31, %esi
	subl	%esi, %edx
	imull	$100003, %edx, %edx             # imm = 0x186A3
	subl	%edx, %ecx
	addl	%ecx, %eax
	movslq	%eax, %rcx
	imulq	$175916583, %rcx, %rcx          # imm = 0xA7C4627
	sarq	$44, %rcx
                                        # kill: def $ecx killed $ecx killed $rcx
	movl	%eax, %edx
	sarl	$31, %edx
	subl	%edx, %ecx
	imull	$100003, %ecx, %ecx             # imm = 0x186A3
	subl	%ecx, %eax
	movl	%eax, 36(%rsp)                  # 4-byte Spill
	jmp	.LBB0_2
.Lfunc_end0:
	.size	main0, .Lfunc_end0-main0
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym read
	.addrsig_sym write
