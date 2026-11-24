	.file	"original.c"
	.file	1 "<prior-workspace>/zibra" "evidence/numeric-operator-boundaries/original.c"
	.text
	.globl	eval_prog                       # -- Begin function eval_prog
	.p2align	4
	.type	eval_prog,@function
eval_prog:                              # @eval_prog
.Lfunc_begin0:
	.loc	1 3 0                           # evidence/numeric-operator-boundaries/original.c:3:0
	.cfi_startproc
# %bb.0:
	#DEBUG_VALUE: eval_prog:a <- $edi
	#DEBUG_VALUE: eval_prog:b <- $esi
	#DEBUG_VALUE: eval_prog:op <- $edx
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	movl	%edi, %eax
.Ltmp0:
	.loc	1 3 42 prologue_end             # evidence/numeric-operator-boundaries/original.c:3:42
	cmpl	$1, %edx
	je	.LBB0_3
.Ltmp1:
# %bb.1:
	#DEBUG_VALUE: eval_prog:a <- $edi
	#DEBUG_VALUE: eval_prog:b <- $esi
	#DEBUG_VALUE: eval_prog:op <- $edx
	.loc	1 3 42                          # evidence/numeric-operator-boundaries/original.c:3:42
	testl	%edx, %edx
	jne	.LBB0_4
.Ltmp2:
# %bb.2:
	#DEBUG_VALUE: eval_prog:a <- $edi
	#DEBUG_VALUE: eval_prog:b <- $esi
	#DEBUG_VALUE: eval_prog:op <- $edx
	.loc	1 3 55                          # evidence/numeric-operator-boundaries/original.c:3:55
	movl	%esi, %ecx
	shll	%cl, %eax
.Ltmp3:
	.loc	1 3 95 epilogue_begin           # evidence/numeric-operator-boundaries/original.c:3:95
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Ltmp4:
.LBB0_3:
	.cfi_def_cfa %rbp, 16
	#DEBUG_VALUE: eval_prog:a <- $edi
	#DEBUG_VALUE: eval_prog:b <- $esi
	#DEBUG_VALUE: eval_prog:op <- $edx
	.loc	1 3 78                          # evidence/numeric-operator-boundaries/original.c:3:78
	movl	%esi, %ecx
	sarl	%cl, %eax
.Ltmp5:
	.loc	1 3 95 epilogue_begin           # evidence/numeric-operator-boundaries/original.c:3:95
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Ltmp6:
.LBB0_4:
	.cfi_def_cfa %rbp, 16
	#DEBUG_VALUE: eval_prog:a <- $edi
	#DEBUG_VALUE: eval_prog:b <- $esi
	#DEBUG_VALUE: eval_prog:op <- $edx
	.loc	1 3 91                          # evidence/numeric-operator-boundaries/original.c:3:91
	cltd
.Ltmp7:
	#DEBUG_VALUE: eval_prog:op <- [DW_OP_LLVM_entry_value 1] $edx
	idivl	%esi
	movl	%edx, %eax
	.loc	1 3 95 epilogue_begin           # evidence/numeric-operator-boundaries/original.c:3:95
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Ltmp8:
.Lfunc_end0:
	.size	eval_prog, .Lfunc_end0-eval_prog
	.cfi_endproc
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
.Lfunc_begin1:
	.loc	1 4 0                           # evidence/numeric-operator-boundaries/original.c:4:0
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%rbx
	subq	$24, %rsp
	.cfi_offset %rbx, -24
	movl	$-128, %ebx
	#DEBUG_VALUE: value <- [DW_OP_constu 12, DW_OP_minus, DW_OP_deref] $rbp
	#DEBUG_VALUE: shift <- [DW_OP_constu 16, DW_OP_minus, DW_OP_deref] $rbp
	#DEBUG_VALUE: positive <- [DW_OP_constu 24, DW_OP_minus, DW_OP_deref] $rbp
	#DEBUG_VALUE: negative <- [DW_OP_constu 20, DW_OP_minus, DW_OP_deref] $rbp
	#DEBUG_VALUE: count <- -128
	.loc	1 0 0 is_stmt 0                 # :0:0
.Ltmp9:
	.p2align	4
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
.Ltmp10:
	#DEBUG_VALUE: count <- $ebx
	#DEBUG_VALUE: i <- 0
	.loc	1 8 17 prologue_end is_stmt 1   # evidence/numeric-operator-boundaries/original.c:8:17
	movl	$0, -12(%rbp)
.Ltmp11:
	#DEBUG_VALUE: value <- [DW_OP_constu 12, DW_OP_minus, DW_OP_deref] $rbp
	.loc	1 8 34                          # evidence/numeric-operator-boundaries/original.c:8:34
	movl	%ebx, -16(%rbp)
.Ltmp12:
	#DEBUG_VALUE: shift <- [DW_OP_constu 16, DW_OP_minus, DW_OP_deref] $rbp
	.loc	1 8 47                          # evidence/numeric-operator-boundaries/original.c:8:47
	movl	$3, -24(%rbp)
.Ltmp13:
	#DEBUG_VALUE: positive <- [DW_OP_constu 24, DW_OP_minus, DW_OP_deref] $rbp
	.loc	1 8 59                          # evidence/numeric-operator-boundaries/original.c:8:59
	movl	$-3, -20(%rbp)
.Ltmp14:
	#DEBUG_VALUE: negative <- [DW_OP_constu 20, DW_OP_minus, DW_OP_deref] $rbp
	.loc	1 9 39 is_stmt 0                # evidence/numeric-operator-boundaries/original.c:9:39
	movl	-12(%rbp), %r10d
	.loc	1 9 55                          # evidence/numeric-operator-boundaries/original.c:9:55
	movl	-12(%rbp), %r9d
	.loc	1 9 61                          # evidence/numeric-operator-boundaries/original.c:9:61
	movl	-16(%rbp), %ecx
.Ltmp15:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r9d
	#DEBUG_VALUE: eval_prog:op <- 0
                                        # kill: def $cl killed $cl killed $ecx
	.loc	1 3 55 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:55 @[ evidence/numeric-operator-boundaries/original.c:9:45 ]
	shll	%cl, %r9d
.Ltmp16:
	.loc	1 9 80 is_stmt 0                # evidence/numeric-operator-boundaries/original.c:9:80
	movl	-12(%rbp), %r8d
	.loc	1 9 86                          # evidence/numeric-operator-boundaries/original.c:9:86
	movl	-16(%rbp), %ecx
.Ltmp17:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r8d
	#DEBUG_VALUE: eval_prog:op <- 1
                                        # kill: def $cl killed $cl killed $ecx
	.loc	1 3 78 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:78 @[ evidence/numeric-operator-boundaries/original.c:9:70 ]
	sarl	%cl, %r8d
.Ltmp18:
	.loc	1 9 105 is_stmt 0               # evidence/numeric-operator-boundaries/original.c:9:105
	movl	-12(%rbp), %eax
.Ltmp19:
	#DEBUG_VALUE: eval_prog:a <- $eax
	#DEBUG_VALUE: eval_prog:b <- undef
	#DEBUG_VALUE: eval_prog:op <- 2
	.loc	1 3 91 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:95 ]
	cltd
.Ltmp20:
	idivl	-24(%rbp)
	movl	%edx, %r11d
.Ltmp21:
	.loc	1 9 133 is_stmt 0               # evidence/numeric-operator-boundaries/original.c:9:133
	movl	-12(%rbp), %eax
.Ltmp22:
	#DEBUG_VALUE: eval_prog:a <- $eax
	#DEBUG_VALUE: eval_prog:b <- undef
	#DEBUG_VALUE: eval_prog:op <- 2
	.loc	1 3 91 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:123 ]
	cltd
.Ltmp23:
	idivl	-20(%rbp)
.Ltmp24:
	.loc	1 9 4                           # evidence/numeric-operator-boundaries/original.c:9:4
	movl	%edx, (%rsp)
	movl	$.L.str, %edi
	movl	%ebx, %esi
	movl	%r10d, %edx
	movl	%r9d, %ecx
.Ltmp25:
	movl	%r11d, %r9d
	#DEBUG_VALUE: eval_prog:a <- $ecx
	xorl	%eax, %eax
	callq	printf
.Ltmp26:
	#DEBUG_VALUE: i <- 1
	.loc	1 8 17                          # evidence/numeric-operator-boundaries/original.c:8:17
	movl	$1, -12(%rbp)
.Ltmp27:
	#DEBUG_VALUE: value <- 0
	.loc	1 8 34                          # evidence/numeric-operator-boundaries/original.c:8:34
	movl	%ebx, -16(%rbp)
.Ltmp28:
	#DEBUG_VALUE: shift <- $ebx
	.loc	1 8 47                          # evidence/numeric-operator-boundaries/original.c:8:47
	movl	$3, -24(%rbp)
.Ltmp29:
	#DEBUG_VALUE: positive <- 3
	.loc	1 8 59                          # evidence/numeric-operator-boundaries/original.c:8:59
	movl	$-3, -20(%rbp)
.Ltmp30:
	#DEBUG_VALUE: negative <- -3
	.loc	1 9 39 is_stmt 0                # evidence/numeric-operator-boundaries/original.c:9:39
	movl	-12(%rbp), %r10d
	.loc	1 9 55                          # evidence/numeric-operator-boundaries/original.c:9:55
	movl	-12(%rbp), %r9d
	.loc	1 9 61                          # evidence/numeric-operator-boundaries/original.c:9:61
	movl	-16(%rbp), %ecx
.Ltmp31:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r9d
                                        # kill: def $cl killed $cl killed $ecx
	.loc	1 3 55 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:55 @[ evidence/numeric-operator-boundaries/original.c:9:45 ]
	shll	%cl, %r9d
.Ltmp32:
	.loc	1 9 80 is_stmt 0                # evidence/numeric-operator-boundaries/original.c:9:80
	movl	-12(%rbp), %r8d
	.loc	1 9 86                          # evidence/numeric-operator-boundaries/original.c:9:86
	movl	-16(%rbp), %ecx
.Ltmp33:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r8d
                                        # kill: def $cl killed $cl killed $ecx
	.loc	1 3 78 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:78 @[ evidence/numeric-operator-boundaries/original.c:9:70 ]
	sarl	%cl, %r8d
.Ltmp34:
	.loc	1 9 105 is_stmt 0               # evidence/numeric-operator-boundaries/original.c:9:105
	movl	-12(%rbp), %eax
.Ltmp35:
	#DEBUG_VALUE: eval_prog:a <- $eax
	.loc	1 3 91 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:95 ]
	cltd
.Ltmp36:
	idivl	-24(%rbp)
	movl	%edx, %r11d
.Ltmp37:
	.loc	1 9 133 is_stmt 0               # evidence/numeric-operator-boundaries/original.c:9:133
	movl	-12(%rbp), %eax
.Ltmp38:
	#DEBUG_VALUE: eval_prog:a <- $eax
	.loc	1 3 91 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:123 ]
	cltd
.Ltmp39:
	idivl	-20(%rbp)
.Ltmp40:
	.loc	1 9 4                           # evidence/numeric-operator-boundaries/original.c:9:4
	movl	%edx, (%rsp)
	movl	$.L.str, %edi
	movl	%ebx, %esi
	movl	%r10d, %edx
	movl	%r9d, %ecx
.Ltmp41:
	movl	%r11d, %r9d
	#DEBUG_VALUE: eval_prog:a <- $ecx
	xorl	%eax, %eax
	callq	printf
.Ltmp42:
	#DEBUG_VALUE: i <- 2
	.loc	1 8 17                          # evidence/numeric-operator-boundaries/original.c:8:17
	movl	$-128, -12(%rbp)
	.loc	1 8 34                          # evidence/numeric-operator-boundaries/original.c:8:34
	movl	%ebx, -16(%rbp)
	.loc	1 8 47                          # evidence/numeric-operator-boundaries/original.c:8:47
	movl	$3, -24(%rbp)
	.loc	1 8 59                          # evidence/numeric-operator-boundaries/original.c:8:59
	movl	$-3, -20(%rbp)
	.loc	1 9 39 is_stmt 0                # evidence/numeric-operator-boundaries/original.c:9:39
	movl	-12(%rbp), %r10d
	.loc	1 9 55                          # evidence/numeric-operator-boundaries/original.c:9:55
	movl	-12(%rbp), %r9d
	.loc	1 9 61                          # evidence/numeric-operator-boundaries/original.c:9:61
	movl	-16(%rbp), %ecx
.Ltmp43:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r9d
                                        # kill: def $cl killed $cl killed $ecx
	.loc	1 3 55 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:55 @[ evidence/numeric-operator-boundaries/original.c:9:45 ]
	shll	%cl, %r9d
.Ltmp44:
	.loc	1 9 80 is_stmt 0                # evidence/numeric-operator-boundaries/original.c:9:80
	movl	-12(%rbp), %r8d
	.loc	1 9 86                          # evidence/numeric-operator-boundaries/original.c:9:86
	movl	-16(%rbp), %ecx
.Ltmp45:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r8d
                                        # kill: def $cl killed $cl killed $ecx
	.loc	1 3 78 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:78 @[ evidence/numeric-operator-boundaries/original.c:9:70 ]
	sarl	%cl, %r8d
.Ltmp46:
	.loc	1 9 105 is_stmt 0               # evidence/numeric-operator-boundaries/original.c:9:105
	movl	-12(%rbp), %eax
.Ltmp47:
	#DEBUG_VALUE: eval_prog:a <- $eax
	.loc	1 3 91 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:95 ]
	cltd
.Ltmp48:
	idivl	-24(%rbp)
	movl	%edx, %r11d
.Ltmp49:
	.loc	1 9 133 is_stmt 0               # evidence/numeric-operator-boundaries/original.c:9:133
	movl	-12(%rbp), %eax
.Ltmp50:
	#DEBUG_VALUE: eval_prog:a <- $eax
	.loc	1 3 91 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:123 ]
	cltd
.Ltmp51:
	idivl	-20(%rbp)
.Ltmp52:
	.loc	1 9 4                           # evidence/numeric-operator-boundaries/original.c:9:4
	movl	%edx, (%rsp)
	movl	$.L.str, %edi
	movl	%ebx, %esi
	movl	%r10d, %edx
	movl	%r9d, %ecx
.Ltmp53:
	movl	%r11d, %r9d
	#DEBUG_VALUE: eval_prog:a <- $ecx
	xorl	%eax, %eax
	callq	printf
.Ltmp54:
	#DEBUG_VALUE: i <- 3
	.loc	1 8 17                          # evidence/numeric-operator-boundaries/original.c:8:17
	movl	$-2147483648, -12(%rbp)         # imm = 0x80000000
	.loc	1 8 34                          # evidence/numeric-operator-boundaries/original.c:8:34
	movl	%ebx, -16(%rbp)
	.loc	1 8 47                          # evidence/numeric-operator-boundaries/original.c:8:47
	movl	$3, -24(%rbp)
	.loc	1 8 59                          # evidence/numeric-operator-boundaries/original.c:8:59
	movl	$-3, -20(%rbp)
	.loc	1 9 39 is_stmt 0                # evidence/numeric-operator-boundaries/original.c:9:39
	movl	-12(%rbp), %r10d
	.loc	1 9 55                          # evidence/numeric-operator-boundaries/original.c:9:55
	movl	-12(%rbp), %r9d
	.loc	1 9 61                          # evidence/numeric-operator-boundaries/original.c:9:61
	movl	-16(%rbp), %ecx
.Ltmp55:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r9d
                                        # kill: def $cl killed $cl killed $ecx
	.loc	1 3 55 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:55 @[ evidence/numeric-operator-boundaries/original.c:9:45 ]
	shll	%cl, %r9d
.Ltmp56:
	.loc	1 9 80 is_stmt 0                # evidence/numeric-operator-boundaries/original.c:9:80
	movl	-12(%rbp), %r8d
	.loc	1 9 86                          # evidence/numeric-operator-boundaries/original.c:9:86
	movl	-16(%rbp), %ecx
.Ltmp57:
	#DEBUG_VALUE: eval_prog:b <- $ecx
	#DEBUG_VALUE: eval_prog:a <- $r8d
                                        # kill: def $cl killed $cl killed $ecx
	.loc	1 3 78 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:78 @[ evidence/numeric-operator-boundaries/original.c:9:70 ]
	sarl	%cl, %r8d
.Ltmp58:
	.loc	1 9 105 is_stmt 0               # evidence/numeric-operator-boundaries/original.c:9:105
	movl	-12(%rbp), %eax
.Ltmp59:
	#DEBUG_VALUE: eval_prog:a <- $eax
	.loc	1 3 91 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:95 ]
	cltd
.Ltmp60:
	idivl	-24(%rbp)
	movl	%edx, %r11d
.Ltmp61:
	.loc	1 9 133 is_stmt 0               # evidence/numeric-operator-boundaries/original.c:9:133
	movl	-12(%rbp), %eax
.Ltmp62:
	#DEBUG_VALUE: eval_prog:a <- $eax
	.loc	1 3 91 is_stmt 1                # evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:123 ]
	cltd
.Ltmp63:
	idivl	-20(%rbp)
.Ltmp64:
	.loc	1 9 4                           # evidence/numeric-operator-boundaries/original.c:9:4
	movl	%edx, (%rsp)
	movl	$.L.str, %edi
	movl	%ebx, %esi
	movl	%r10d, %edx
	movl	%r9d, %ecx
.Ltmp65:
	movl	%r11d, %r9d
	#DEBUG_VALUE: eval_prog:a <- $ecx
	xorl	%eax, %eax
	callq	printf
.Ltmp66:
	#DEBUG_VALUE: i <- 4
	.loc	1 6 37                          # evidence/numeric-operator-boundaries/original.c:6:37
	addl	$1, %ebx
.Ltmp67:
	#DEBUG_VALUE: count <- $ebx
	.loc	1 6 27                          # evidence/numeric-operator-boundaries/original.c:6:27
	cmpl	$128, %ebx
.Ltmp68:
	.loc	1 6 2                           # evidence/numeric-operator-boundaries/original.c:6:2
	jne	.LBB1_1
.Ltmp69:
# %bb.2:
	.loc	1 13 1                          # evidence/numeric-operator-boundaries/original.c:13:1
	xorl	%eax, %eax
	.loc	1 13 1 epilogue_begin is_stmt 0 # evidence/numeric-operator-boundaries/original.c:13:1
	addq	$24, %rsp
	popq	%rbx
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Ltmp70:
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
	.file	2 "/home/a" "code/phase2-center/dependencies/zig/lib/libc/include/generic-musl/stdio.h"
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %d %d %d %d\n"
	.size	.L.str, 19

	.section	.debug_loc,"",@progbits
.Ldebug_loc0:
	.quad	.Lfunc_begin0-.Lfunc_begin0
	.quad	.Ltmp7-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	81                              # super-register DW_OP_reg1
	.quad	.Ltmp7-.Lfunc_begin0
	.quad	.Lfunc_end0-.Lfunc_begin0
	.short	4                               # Loc expr size
	.byte	243                             # DW_OP_GNU_entry_value
	.byte	1                               # 1
	.byte	81                              # super-register DW_OP_reg1
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc1:
	.quad	.Ltmp11-.Lfunc_begin0
	.quad	.Ltmp27-.Lfunc_begin0
	.short	2                               # Loc expr size
	.byte	118                             # DW_OP_breg6
	.byte	116                             # -12
	.quad	.Ltmp27-.Lfunc_begin0
	.quad	.Ltmp69-.Lfunc_begin0
	.short	2                               # Loc expr size
	.byte	48                              # DW_OP_lit0
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc2:
	.quad	.Ltmp12-.Lfunc_begin0
	.quad	.Ltmp28-.Lfunc_begin0
	.short	2                               # Loc expr size
	.byte	118                             # DW_OP_breg6
	.byte	112                             # -16
	.quad	.Ltmp28-.Lfunc_begin0
	.quad	.Ltmp67-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	83                              # super-register DW_OP_reg3
	.quad	0
	.quad	0
.Ldebug_loc3:
	.quad	.Ltmp13-.Lfunc_begin0
	.quad	.Ltmp29-.Lfunc_begin0
	.short	2                               # Loc expr size
	.byte	118                             # DW_OP_breg6
	.byte	104                             # -24
	.quad	.Ltmp29-.Lfunc_begin0
	.quad	.Ltmp69-.Lfunc_begin0
	.short	2                               # Loc expr size
	.byte	51                              # DW_OP_lit3
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc4:
	.quad	.Ltmp14-.Lfunc_begin0
	.quad	.Ltmp30-.Lfunc_begin0
	.short	2                               # Loc expr size
	.byte	118                             # DW_OP_breg6
	.byte	108                             # -20
	.quad	.Ltmp30-.Lfunc_begin0
	.quad	.Ltmp69-.Lfunc_begin0
	.short	12                              # Loc expr size
	.byte	16                              # DW_OP_constu
	.byte	253                             # 18446744073709551613
	.byte	255                             # 
	.byte	255                             # 
	.byte	255                             # 
	.byte	255                             # 
	.byte	255                             # 
	.byte	255                             # 
	.byte	255                             # 
	.byte	255                             # 
	.byte	1                               # 
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc5:
	.quad	.Ltmp10-.Lfunc_begin0
	.quad	.Ltmp26-.Lfunc_begin0
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	0                               # 0
	.byte	159                             # DW_OP_stack_value
	.quad	.Ltmp26-.Lfunc_begin0
	.quad	.Ltmp42-.Lfunc_begin0
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	1                               # 1
	.byte	159                             # DW_OP_stack_value
	.quad	.Ltmp42-.Lfunc_begin0
	.quad	.Ltmp54-.Lfunc_begin0
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	2                               # 2
	.byte	159                             # DW_OP_stack_value
	.quad	.Ltmp54-.Lfunc_begin0
	.quad	.Ltmp66-.Lfunc_begin0
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	3                               # 3
	.byte	159                             # DW_OP_stack_value
	.quad	.Ltmp66-.Lfunc_begin0
	.quad	.Ltmp69-.Lfunc_begin0
	.short	3                               # Loc expr size
	.byte	17                              # DW_OP_consts
	.byte	4                               # 4
	.byte	159                             # DW_OP_stack_value
	.quad	0
	.quad	0
.Ldebug_loc6:
	.quad	.Ltmp15-.Lfunc_begin0
	.quad	.Ltmp17-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	82                              # super-register DW_OP_reg2
	.quad	.Ltmp31-.Lfunc_begin0
	.quad	.Ltmp33-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	82                              # super-register DW_OP_reg2
	.quad	.Ltmp43-.Lfunc_begin0
	.quad	.Ltmp45-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	82                              # super-register DW_OP_reg2
	.quad	.Ltmp55-.Lfunc_begin0
	.quad	.Ltmp57-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	82                              # super-register DW_OP_reg2
	.quad	0
	.quad	0
.Ldebug_loc7:
	.quad	.Ltmp15-.Lfunc_begin0
	.quad	.Ltmp16-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	89                              # super-register DW_OP_reg9
	.quad	.Ltmp31-.Lfunc_begin0
	.quad	.Ltmp32-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	89                              # super-register DW_OP_reg9
	.quad	.Ltmp43-.Lfunc_begin0
	.quad	.Ltmp44-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	89                              # super-register DW_OP_reg9
	.quad	.Ltmp55-.Lfunc_begin0
	.quad	.Ltmp56-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	89                              # super-register DW_OP_reg9
	.quad	0
	.quad	0
.Ldebug_loc8:
	.quad	.Ltmp17-.Lfunc_begin0
	.quad	.Ltmp25-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	82                              # super-register DW_OP_reg2
	.quad	.Ltmp33-.Lfunc_begin0
	.quad	.Ltmp41-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	82                              # super-register DW_OP_reg2
	.quad	.Ltmp45-.Lfunc_begin0
	.quad	.Ltmp53-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	82                              # super-register DW_OP_reg2
	.quad	.Ltmp57-.Lfunc_begin0
	.quad	.Ltmp65-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	82                              # super-register DW_OP_reg2
	.quad	0
	.quad	0
.Ldebug_loc9:
	.quad	.Ltmp17-.Lfunc_begin0
	.quad	.Ltmp18-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	88                              # super-register DW_OP_reg8
	.quad	.Ltmp33-.Lfunc_begin0
	.quad	.Ltmp34-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	88                              # super-register DW_OP_reg8
	.quad	.Ltmp45-.Lfunc_begin0
	.quad	.Ltmp46-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	88                              # super-register DW_OP_reg8
	.quad	.Ltmp57-.Lfunc_begin0
	.quad	.Ltmp58-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	88                              # super-register DW_OP_reg8
	.quad	0
	.quad	0
.Ldebug_loc10:
	.quad	.Ltmp19-.Lfunc_begin0
	.quad	.Ltmp20-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	80                              # super-register DW_OP_reg0
	.quad	.Ltmp35-.Lfunc_begin0
	.quad	.Ltmp36-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	80                              # super-register DW_OP_reg0
	.quad	.Ltmp47-.Lfunc_begin0
	.quad	.Ltmp48-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	80                              # super-register DW_OP_reg0
	.quad	.Ltmp59-.Lfunc_begin0
	.quad	.Ltmp60-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	80                              # super-register DW_OP_reg0
	.quad	0
	.quad	0
.Ldebug_loc11:
	.quad	.Ltmp22-.Lfunc_begin0
	.quad	.Ltmp23-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	80                              # super-register DW_OP_reg0
	.quad	.Ltmp38-.Lfunc_begin0
	.quad	.Ltmp39-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	80                              # super-register DW_OP_reg0
	.quad	.Ltmp50-.Lfunc_begin0
	.quad	.Ltmp51-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	80                              # super-register DW_OP_reg0
	.quad	.Ltmp62-.Lfunc_begin0
	.quad	.Ltmp63-.Lfunc_begin0
	.short	1                               # Loc expr size
	.byte	80                              # super-register DW_OP_reg0
	.quad	0
	.quad	0
	.section	.debug_abbrev,"",@progbits
	.byte	1                               # Abbreviation Code
	.byte	17                              # DW_TAG_compile_unit
	.byte	1                               # DW_CHILDREN_yes
	.byte	37                              # DW_AT_producer
	.byte	14                              # DW_FORM_strp
	.byte	19                              # DW_AT_language
	.byte	5                               # DW_FORM_data2
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	16                              # DW_AT_stmt_list
	.byte	23                              # DW_FORM_sec_offset
	.byte	27                              # DW_AT_comp_dir
	.byte	14                              # DW_FORM_strp
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	2                               # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	2                               # DW_AT_location
	.byte	24                              # DW_FORM_exprloc
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	3                               # Abbreviation Code
	.byte	1                               # DW_TAG_array_type
	.byte	1                               # DW_CHILDREN_yes
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	4                               # Abbreviation Code
	.byte	33                              # DW_TAG_subrange_type
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	55                              # DW_AT_count
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	5                               # Abbreviation Code
	.byte	36                              # DW_TAG_base_type
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	62                              # DW_AT_encoding
	.byte	11                              # DW_FORM_data1
	.byte	11                              # DW_AT_byte_size
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	6                               # Abbreviation Code
	.byte	36                              # DW_TAG_base_type
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	11                              # DW_AT_byte_size
	.byte	11                              # DW_FORM_data1
	.byte	62                              # DW_AT_encoding
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	7                               # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	64                              # DW_AT_frame_base
	.byte	24                              # DW_FORM_exprloc
	.ascii	"\227B"                         # DW_AT_GNU_all_call_sites
	.byte	25                              # DW_FORM_flag_present
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	8                               # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	24                              # DW_FORM_exprloc
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	9                               # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	23                              # DW_FORM_sec_offset
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	10                              # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	39                              # DW_AT_prototyped
	.byte	25                              # DW_FORM_flag_present
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	63                              # DW_AT_external
	.byte	25                              # DW_FORM_flag_present
	.byte	32                              # DW_AT_inline
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	11                              # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	12                              # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	64                              # DW_AT_frame_base
	.byte	24                              # DW_FORM_exprloc
	.ascii	"\227B"                         # DW_AT_GNU_all_call_sites
	.byte	25                              # DW_FORM_flag_present
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	39                              # DW_AT_prototyped
	.byte	25                              # DW_FORM_flag_present
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	63                              # DW_AT_external
	.byte	25                              # DW_FORM_flag_present
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	13                              # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	14                              # Abbreviation Code
	.byte	11                              # DW_TAG_lexical_block
	.byte	1                               # DW_CHILDREN_yes
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	15                              # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	24                              # DW_FORM_exprloc
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	16                              # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	23                              # DW_FORM_sec_offset
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	17                              # Abbreviation Code
	.byte	29                              # DW_TAG_inlined_subroutine
	.byte	1                               # DW_CHILDREN_yes
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	85                              # DW_AT_ranges
	.byte	23                              # DW_FORM_sec_offset
	.byte	88                              # DW_AT_call_file
	.byte	11                              # DW_FORM_data1
	.byte	89                              # DW_AT_call_line
	.byte	11                              # DW_FORM_data1
	.byte	87                              # DW_AT_call_column
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	18                              # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	28                              # DW_AT_const_value
	.byte	13                              # DW_FORM_sdata
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	19                              # Abbreviation Code
	.ascii	"\211\202\001"                  # DW_TAG_GNU_call_site
	.byte	1                               # DW_CHILDREN_yes
	.byte	49                              # DW_AT_abstract_origin
	.byte	19                              # DW_FORM_ref4
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	20                              # Abbreviation Code
	.ascii	"\212\202\001"                  # DW_TAG_GNU_call_site_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	24                              # DW_FORM_exprloc
	.ascii	"\221B"                         # DW_AT_GNU_call_site_value
	.byte	24                              # DW_FORM_exprloc
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	21                              # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	39                              # DW_AT_prototyped
	.byte	25                              # DW_FORM_flag_present
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	60                              # DW_AT_declaration
	.byte	25                              # DW_FORM_flag_present
	.byte	63                              # DW_AT_external
	.byte	25                              # DW_FORM_flag_present
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	22                              # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	23                              # Abbreviation Code
	.byte	24                              # DW_TAG_unspecified_parameters
	.byte	0                               # DW_CHILDREN_no
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	24                              # Abbreviation Code
	.byte	55                              # DW_TAG_restrict_type
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	25                              # Abbreviation Code
	.byte	15                              # DW_TAG_pointer_type
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	26                              # Abbreviation Code
	.byte	38                              # DW_TAG_const_type
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	27                              # Abbreviation Code
	.byte	53                              # DW_TAG_volatile_type
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	0                               # EOM(3)
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.long	.Ldebug_info_end0-.Ldebug_info_start0 # Length of Unit
.Ldebug_info_start0:
	.short	4                               # DWARF version number
	.long	.debug_abbrev                   # Offset Into Abbrev. Section
	.byte	8                               # Address Size (in bytes)
	.byte	1                               # Abbrev [1] 0xb:0x256 DW_TAG_compile_unit
	.long	.Linfo_string0                  # DW_AT_producer
	.short	29                              # DW_AT_language
	.long	.Linfo_string1                  # DW_AT_name
	.long	.Lline_table_start0             # DW_AT_stmt_list
	.long	.Linfo_string2                  # DW_AT_comp_dir
	.quad	.Lfunc_begin0                   # DW_AT_low_pc
	.long	.Lfunc_end1-.Lfunc_begin0       # DW_AT_high_pc
	.byte	2                               # Abbrev [2] 0x2a:0x11 DW_TAG_variable
	.long	59                              # DW_AT_type
	.byte	1                               # DW_AT_decl_file
	.byte	9                               # DW_AT_decl_line
	.byte	9                               # DW_AT_location
	.byte	3
	.quad	.L.str
	.byte	3                               # Abbrev [3] 0x3b:0xc DW_TAG_array_type
	.long	71                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x40:0x6 DW_TAG_subrange_type
	.long	78                              # DW_AT_type
	.byte	19                              # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0x47:0x7 DW_TAG_base_type
	.long	.Linfo_string3                  # DW_AT_name
	.byte	6                               # DW_AT_encoding
	.byte	1                               # DW_AT_byte_size
	.byte	6                               # Abbrev [6] 0x4e:0x7 DW_TAG_base_type
	.long	.Linfo_string4                  # DW_AT_name
	.byte	8                               # DW_AT_byte_size
	.byte	7                               # DW_AT_encoding
	.byte	7                               # Abbrev [7] 0x55:0x2b DW_TAG_subprogram
	.quad	.Lfunc_begin0                   # DW_AT_low_pc
	.long	.Lfunc_end0-.Lfunc_begin0       # DW_AT_high_pc
	.byte	1                               # DW_AT_frame_base
	.byte	86
                                        # DW_AT_GNU_all_call_sites
	.long	128                             # DW_AT_abstract_origin
	.byte	8                               # Abbrev [8] 0x68:0x7 DW_TAG_formal_parameter
	.byte	1                               # DW_AT_location
	.byte	85
	.long	140                             # DW_AT_abstract_origin
	.byte	8                               # Abbrev [8] 0x6f:0x7 DW_TAG_formal_parameter
	.byte	1                               # DW_AT_location
	.byte	84
	.long	151                             # DW_AT_abstract_origin
	.byte	9                               # Abbrev [9] 0x76:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc0                    # DW_AT_location
	.long	162                             # DW_AT_abstract_origin
	.byte	0                               # End Of Children Mark
	.byte	10                              # Abbrev [10] 0x80:0x2e DW_TAG_subprogram
	.long	.Linfo_string5                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	3                               # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	174                             # DW_AT_type
                                        # DW_AT_external
	.byte	1                               # DW_AT_inline
	.byte	11                              # Abbrev [11] 0x8c:0xb DW_TAG_formal_parameter
	.long	.Linfo_string7                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	3                               # DW_AT_decl_line
	.long	174                             # DW_AT_type
	.byte	11                              # Abbrev [11] 0x97:0xb DW_TAG_formal_parameter
	.long	.Linfo_string8                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	3                               # DW_AT_decl_line
	.long	174                             # DW_AT_type
	.byte	11                              # Abbrev [11] 0xa2:0xb DW_TAG_formal_parameter
	.long	.Linfo_string9                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	3                               # DW_AT_decl_line
	.long	174                             # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0xae:0x7 DW_TAG_base_type
	.long	.Linfo_string6                  # DW_AT_name
	.byte	5                               # DW_AT_encoding
	.byte	4                               # DW_AT_byte_size
	.byte	12                              # Abbrev [12] 0xb5:0x179 DW_TAG_subprogram
	.quad	.Lfunc_begin1                   # DW_AT_low_pc
	.long	.Lfunc_end1-.Lfunc_begin1       # DW_AT_high_pc
	.byte	1                               # DW_AT_frame_base
	.byte	86
                                        # DW_AT_GNU_all_call_sites
	.long	.Linfo_string11                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	4                               # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	174                             # DW_AT_type
                                        # DW_AT_external
	.byte	13                              # Abbrev [13] 0xce:0xb DW_TAG_variable
	.long	.Linfo_string18                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	5                               # DW_AT_decl_line
	.long	596                             # DW_AT_type
	.byte	14                              # Abbrev [14] 0xd9:0x104 DW_TAG_lexical_block
	.quad	.Ltmp10                         # DW_AT_low_pc
	.long	.Ltmp69-.Ltmp10                 # DW_AT_high_pc
	.byte	15                              # Abbrev [15] 0xe6:0xd DW_TAG_variable
	.byte	1                               # DW_AT_location
	.byte	83
	.long	.Linfo_string16                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	6                               # DW_AT_decl_line
	.long	174                             # DW_AT_type
	.byte	14                              # Abbrev [14] 0xf3:0xe9 DW_TAG_lexical_block
	.quad	.Ltmp10                         # DW_AT_low_pc
	.long	.Ltmp66-.Ltmp10                 # DW_AT_high_pc
	.byte	16                              # Abbrev [16] 0x100:0xf DW_TAG_variable
	.long	.Ldebug_loc5                    # DW_AT_location
	.long	.Linfo_string17                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	7                               # DW_AT_decl_line
	.long	174                             # DW_AT_type
	.byte	14                              # Abbrev [14] 0x10f:0xcc DW_TAG_lexical_block
	.quad	.Ltmp10                         # DW_AT_low_pc
	.long	.Ltmp66-.Ltmp10                 # DW_AT_high_pc
	.byte	16                              # Abbrev [16] 0x11c:0xf DW_TAG_variable
	.long	.Ldebug_loc1                    # DW_AT_location
	.long	.Linfo_string12                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	8                               # DW_AT_decl_line
	.long	591                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x12b:0xf DW_TAG_variable
	.long	.Ldebug_loc2                    # DW_AT_location
	.long	.Linfo_string13                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	8                               # DW_AT_decl_line
	.long	591                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x13a:0xf DW_TAG_variable
	.long	.Ldebug_loc3                    # DW_AT_location
	.long	.Linfo_string14                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	8                               # DW_AT_decl_line
	.long	591                             # DW_AT_type
	.byte	16                              # Abbrev [16] 0x149:0xf DW_TAG_variable
	.long	.Ldebug_loc4                    # DW_AT_location
	.long	.Linfo_string15                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	8                               # DW_AT_decl_line
	.long	591                             # DW_AT_type
	.byte	17                              # Abbrev [17] 0x158:0x25 DW_TAG_inlined_subroutine
	.long	128                             # DW_AT_abstract_origin
	.long	.Ldebug_ranges0                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	9                               # DW_AT_call_line
	.byte	45                              # DW_AT_call_column
	.byte	9                               # Abbrev [9] 0x164:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc7                    # DW_AT_location
	.long	140                             # DW_AT_abstract_origin
	.byte	9                               # Abbrev [9] 0x16d:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc6                    # DW_AT_location
	.long	151                             # DW_AT_abstract_origin
	.byte	18                              # Abbrev [18] 0x176:0x6 DW_TAG_formal_parameter
	.byte	0                               # DW_AT_const_value
	.long	162                             # DW_AT_abstract_origin
	.byte	0                               # End Of Children Mark
	.byte	17                              # Abbrev [17] 0x17d:0x25 DW_TAG_inlined_subroutine
	.long	128                             # DW_AT_abstract_origin
	.long	.Ldebug_ranges1                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	9                               # DW_AT_call_line
	.byte	70                              # DW_AT_call_column
	.byte	9                               # Abbrev [9] 0x189:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc9                    # DW_AT_location
	.long	140                             # DW_AT_abstract_origin
	.byte	9                               # Abbrev [9] 0x192:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc8                    # DW_AT_location
	.long	151                             # DW_AT_abstract_origin
	.byte	18                              # Abbrev [18] 0x19b:0x6 DW_TAG_formal_parameter
	.byte	1                               # DW_AT_const_value
	.long	162                             # DW_AT_abstract_origin
	.byte	0                               # End Of Children Mark
	.byte	17                              # Abbrev [17] 0x1a2:0x1c DW_TAG_inlined_subroutine
	.long	128                             # DW_AT_abstract_origin
	.long	.Ldebug_ranges2                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	9                               # DW_AT_call_line
	.byte	95                              # DW_AT_call_column
	.byte	9                               # Abbrev [9] 0x1ae:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc10                   # DW_AT_location
	.long	140                             # DW_AT_abstract_origin
	.byte	18                              # Abbrev [18] 0x1b7:0x6 DW_TAG_formal_parameter
	.byte	2                               # DW_AT_const_value
	.long	162                             # DW_AT_abstract_origin
	.byte	0                               # End Of Children Mark
	.byte	17                              # Abbrev [17] 0x1be:0x1c DW_TAG_inlined_subroutine
	.long	128                             # DW_AT_abstract_origin
	.long	.Ldebug_ranges3                 # DW_AT_ranges
	.byte	1                               # DW_AT_call_file
	.byte	9                               # DW_AT_call_line
	.byte	123                             # DW_AT_call_column
	.byte	9                               # Abbrev [9] 0x1ca:0x9 DW_TAG_formal_parameter
	.long	.Ldebug_loc11                   # DW_AT_location
	.long	140                             # DW_AT_abstract_origin
	.byte	18                              # Abbrev [18] 0x1d3:0x6 DW_TAG_formal_parameter
	.byte	2                               # DW_AT_const_value
	.long	162                             # DW_AT_abstract_origin
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	19                              # Abbrev [19] 0x1dd:0x14 DW_TAG_GNU_call_site
	.long	558                             # DW_AT_abstract_origin
	.quad	.Ltmp26                         # DW_AT_low_pc
	.byte	20                              # Abbrev [20] 0x1ea:0x6 DW_TAG_GNU_call_site_parameter
	.byte	1                               # DW_AT_location
	.byte	84
	.byte	2                               # DW_AT_GNU_call_site_value
	.byte	115
	.byte	0
	.byte	0                               # End Of Children Mark
	.byte	19                              # Abbrev [19] 0x1f1:0x14 DW_TAG_GNU_call_site
	.long	558                             # DW_AT_abstract_origin
	.quad	.Ltmp42                         # DW_AT_low_pc
	.byte	20                              # Abbrev [20] 0x1fe:0x6 DW_TAG_GNU_call_site_parameter
	.byte	1                               # DW_AT_location
	.byte	84
	.byte	2                               # DW_AT_GNU_call_site_value
	.byte	115
	.byte	0
	.byte	0                               # End Of Children Mark
	.byte	19                              # Abbrev [19] 0x205:0x14 DW_TAG_GNU_call_site
	.long	558                             # DW_AT_abstract_origin
	.quad	.Ltmp54                         # DW_AT_low_pc
	.byte	20                              # Abbrev [20] 0x212:0x6 DW_TAG_GNU_call_site_parameter
	.byte	1                               # DW_AT_location
	.byte	84
	.byte	2                               # DW_AT_GNU_call_site_value
	.byte	115
	.byte	0
	.byte	0                               # End Of Children Mark
	.byte	19                              # Abbrev [19] 0x219:0x14 DW_TAG_GNU_call_site
	.long	558                             # DW_AT_abstract_origin
	.quad	.Ltmp66                         # DW_AT_low_pc
	.byte	20                              # Abbrev [20] 0x226:0x6 DW_TAG_GNU_call_site_parameter
	.byte	1                               # DW_AT_location
	.byte	84
	.byte	2                               # DW_AT_GNU_call_site_value
	.byte	115
	.byte	0
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	21                              # Abbrev [21] 0x22e:0x12 DW_TAG_subprogram
	.long	.Linfo_string10                 # DW_AT_name
	.byte	2                               # DW_AT_decl_file
	.byte	109                             # DW_AT_decl_line
                                        # DW_AT_prototyped
	.long	174                             # DW_AT_type
                                        # DW_AT_declaration
                                        # DW_AT_external
	.byte	22                              # Abbrev [22] 0x239:0x5 DW_TAG_formal_parameter
	.long	576                             # DW_AT_type
	.byte	23                              # Abbrev [23] 0x23e:0x1 DW_TAG_unspecified_parameters
	.byte	0                               # End Of Children Mark
	.byte	24                              # Abbrev [24] 0x240:0x5 DW_TAG_restrict_type
	.long	581                             # DW_AT_type
	.byte	25                              # Abbrev [25] 0x245:0x5 DW_TAG_pointer_type
	.long	586                             # DW_AT_type
	.byte	26                              # Abbrev [26] 0x24a:0x5 DW_TAG_const_type
	.long	71                              # DW_AT_type
	.byte	27                              # Abbrev [27] 0x24f:0x5 DW_TAG_volatile_type
	.long	174                             # DW_AT_type
	.byte	3                               # Abbrev [3] 0x254:0xc DW_TAG_array_type
	.long	174                             # DW_AT_type
	.byte	4                               # Abbrev [4] 0x259:0x6 DW_TAG_subrange_type
	.long	78                              # DW_AT_type
	.byte	4                               # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_ranges,"",@progbits
.Ldebug_ranges0:
	.quad	.Ltmp15-.Lfunc_begin0
	.quad	.Ltmp16-.Lfunc_begin0
	.quad	.Ltmp31-.Lfunc_begin0
	.quad	.Ltmp32-.Lfunc_begin0
	.quad	.Ltmp43-.Lfunc_begin0
	.quad	.Ltmp44-.Lfunc_begin0
	.quad	.Ltmp55-.Lfunc_begin0
	.quad	.Ltmp56-.Lfunc_begin0
	.quad	0
	.quad	0
.Ldebug_ranges1:
	.quad	.Ltmp17-.Lfunc_begin0
	.quad	.Ltmp18-.Lfunc_begin0
	.quad	.Ltmp33-.Lfunc_begin0
	.quad	.Ltmp34-.Lfunc_begin0
	.quad	.Ltmp45-.Lfunc_begin0
	.quad	.Ltmp46-.Lfunc_begin0
	.quad	.Ltmp57-.Lfunc_begin0
	.quad	.Ltmp58-.Lfunc_begin0
	.quad	0
	.quad	0
.Ldebug_ranges2:
	.quad	.Ltmp19-.Lfunc_begin0
	.quad	.Ltmp21-.Lfunc_begin0
	.quad	.Ltmp35-.Lfunc_begin0
	.quad	.Ltmp37-.Lfunc_begin0
	.quad	.Ltmp47-.Lfunc_begin0
	.quad	.Ltmp49-.Lfunc_begin0
	.quad	.Ltmp59-.Lfunc_begin0
	.quad	.Ltmp61-.Lfunc_begin0
	.quad	0
	.quad	0
.Ldebug_ranges3:
	.quad	.Ltmp22-.Lfunc_begin0
	.quad	.Ltmp24-.Lfunc_begin0
	.quad	.Ltmp38-.Lfunc_begin0
	.quad	.Ltmp40-.Lfunc_begin0
	.quad	.Ltmp50-.Lfunc_begin0
	.quad	.Ltmp52-.Lfunc_begin0
	.quad	.Ltmp62-.Lfunc_begin0
	.quad	.Ltmp64-.Lfunc_begin0
	.quad	0
	.quad	0
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"clang version 22.1.8"          # string offset=0
.Linfo_string1:
	.asciz	"evidence/numeric-operator-boundaries/original.c" # string offset=21
.Linfo_string2:
	.asciz	"<prior-workspace>/zibra" # string offset=69
.Linfo_string3:
	.asciz	"char"                          # string offset=104
.Linfo_string4:
	.asciz	"__ARRAY_SIZE_TYPE__"           # string offset=109
.Linfo_string5:
	.asciz	"eval_prog"                     # string offset=129
.Linfo_string6:
	.asciz	"int"                           # string offset=139
.Linfo_string7:
	.asciz	"a"                             # string offset=143
.Linfo_string8:
	.asciz	"b"                             # string offset=145
.Linfo_string9:
	.asciz	"op"                            # string offset=147
.Linfo_string10:
	.asciz	"printf"                        # string offset=150
.Linfo_string11:
	.asciz	"main"                          # string offset=157
.Linfo_string12:
	.asciz	"value"                         # string offset=162
.Linfo_string13:
	.asciz	"shift"                         # string offset=168
.Linfo_string14:
	.asciz	"positive"                      # string offset=174
.Linfo_string15:
	.asciz	"negative"                      # string offset=183
.Linfo_string16:
	.asciz	"count"                         # string offset=192
.Linfo_string17:
	.asciz	"i"                             # string offset=198
.Linfo_string18:
	.asciz	"values"                        # string offset=200
	.ident	"clang version 22.1.8"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.section	.debug_line,"",@progbits
.Lline_table_start0:
