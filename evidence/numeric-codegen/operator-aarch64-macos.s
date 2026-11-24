	.build_version macos, 15, 0
	.file	1 "<prior-workspace>/zibra" "evidence/numeric-operator-boundaries/original.c"
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_eval_prog                      ; -- Begin function eval_prog
	.p2align	2
_eval_prog:                             ; @eval_prog
Lfunc_begin0:
	.cfi_startproc
; %bb.0:
	;DEBUG_VALUE: eval_prog:a <- $w0
	;DEBUG_VALUE: eval_prog:b <- $w1
	;DEBUG_VALUE: eval_prog:op <- $w2
	.loc	1 3 42 prologue_end             ; evidence/numeric-operator-boundaries/original.c:3:42
	cmp	w2, #1
	b.eq	LBB0_3
Ltmp0:
; %bb.1:
	;DEBUG_VALUE: eval_prog:op <- $w2
	;DEBUG_VALUE: eval_prog:b <- $w1
	;DEBUG_VALUE: eval_prog:a <- $w0
	.loc	1 3 42                          ; evidence/numeric-operator-boundaries/original.c:3:42
	cbnz	w2, LBB0_4
Ltmp1:
; %bb.2:
	;DEBUG_VALUE: eval_prog:op <- $w2
	;DEBUG_VALUE: eval_prog:b <- $w1
	;DEBUG_VALUE: eval_prog:a <- $w0
	.loc	1 3 55                          ; evidence/numeric-operator-boundaries/original.c:3:55
	lsl	w0, w0, w1
Ltmp2:
	;DEBUG_VALUE: eval_prog:a <- [DW_OP_LLVM_entry_value 1] $w0
	.loc	1 3 95                          ; evidence/numeric-operator-boundaries/original.c:3:95
	ret
Ltmp3:
LBB0_3:
	;DEBUG_VALUE: eval_prog:op <- $w2
	;DEBUG_VALUE: eval_prog:b <- $w1
	;DEBUG_VALUE: eval_prog:a <- $w0
	.loc	1 3 78                          ; evidence/numeric-operator-boundaries/original.c:3:78
	asr	w0, w0, w1
Ltmp4:
	;DEBUG_VALUE: eval_prog:a <- [DW_OP_LLVM_entry_value 1] $w0
	.loc	1 3 95                          ; evidence/numeric-operator-boundaries/original.c:3:95
	ret
Ltmp5:
LBB0_4:
	;DEBUG_VALUE: eval_prog:op <- $w2
	;DEBUG_VALUE: eval_prog:b <- $w1
	;DEBUG_VALUE: eval_prog:a <- $w0
	.loc	1 3 91                          ; evidence/numeric-operator-boundaries/original.c:3:91
	sdiv	w8, w0, w1
	msub	w0, w8, w1, w0
Ltmp6:
	;DEBUG_VALUE: eval_prog:a <- [DW_OP_LLVM_entry_value 1] $w0
	.loc	1 3 95                          ; evidence/numeric-operator-boundaries/original.c:3:95
	ret
Ltmp7:
Lfunc_end0:
	.cfi_endproc
                                        ; -- End function
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
Lfunc_begin1:
	.loc	1 4 0                           ; evidence/numeric-operator-boundaries/original.c:4:0
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	w20, #-128                      ; =0xffffff80
	;DEBUG_VALUE: count <- -128
	mov	w21, #3                         ; =0x3
	mov	w22, #-3                        ; =0xfffffffd
	mov	w23, #1                         ; =0x1
	mov	w24, #-2147483648               ; =0x80000000
	mov	w25, #-128                      ; =0xffffff80
Lloh0:
	adrp	x19, l_.str@PAGE
Lloh1:
	add	x19, x19, l_.str@PAGEOFF
LBB1_1:                                 ; =>This Inner Loop Header: Depth=1
Ltmp8:
	;DEBUG_VALUE: count <- $w25
	;DEBUG_VALUE: i <- 0
	.loc	1 8 17 prologue_end             ; evidence/numeric-operator-boundaries/original.c:8:17
	str	wzr, [sp, #60]
	.loc	1 8 34                          ; evidence/numeric-operator-boundaries/original.c:8:34
	str	w25, [sp, #56]
	.loc	1 8 47                          ; evidence/numeric-operator-boundaries/original.c:8:47
	str	w21, [sp, #52]
	.loc	1 8 59                          ; evidence/numeric-operator-boundaries/original.c:8:59
	str	w22, [sp, #48]
	.loc	1 9 4 is_stmt 0                 ; evidence/numeric-operator-boundaries/original.c:9:4
	ldr	w8, [sp, #60]
	.loc	1 9 55                          ; evidence/numeric-operator-boundaries/original.c:9:55
	ldr	w9, [sp, #60]
	.loc	1 9 61                          ; evidence/numeric-operator-boundaries/original.c:9:61
	ldr	w10, [sp, #56]
Ltmp9:
	;DEBUG_VALUE: eval_prog:a <- $w9
	;DEBUG_VALUE: eval_prog:b <- undef
	;DEBUG_VALUE: eval_prog:op <- 0
	.loc	1 3 55 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:55 @[ evidence/numeric-operator-boundaries/original.c:9:45 ]
	lsl	w9, w9, w10
Ltmp10:
	.loc	1 9 80 is_stmt 0                ; evidence/numeric-operator-boundaries/original.c:9:80
	ldr	w10, [sp, #60]
	.loc	1 9 86                          ; evidence/numeric-operator-boundaries/original.c:9:86
	ldr	w11, [sp, #56]
Ltmp11:
	;DEBUG_VALUE: eval_prog:a <- $w10
	;DEBUG_VALUE: eval_prog:b <- undef
	;DEBUG_VALUE: eval_prog:op <- 1
	.loc	1 3 78 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:78 @[ evidence/numeric-operator-boundaries/original.c:9:70 ]
	asr	w10, w10, w11
Ltmp12:
	.loc	1 9 105 is_stmt 0               ; evidence/numeric-operator-boundaries/original.c:9:105
	ldr	w11, [sp, #60]
	.loc	1 9 111                         ; evidence/numeric-operator-boundaries/original.c:9:111
	ldr	w12, [sp, #52]
Ltmp13:
	;DEBUG_VALUE: eval_prog:b <- $w12
	;DEBUG_VALUE: eval_prog:a <- $w11
	;DEBUG_VALUE: eval_prog:op <- 2
	.loc	1 3 91 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:95 ]
	sdiv	w13, w11, w12
	msub	w11, w13, w12, w11
Ltmp14:
	.loc	1 9 133 is_stmt 0               ; evidence/numeric-operator-boundaries/original.c:9:133
	ldr	w12, [sp, #60]
Ltmp15:
	.loc	1 9 139                         ; evidence/numeric-operator-boundaries/original.c:9:139
	ldr	w13, [sp, #48]
Ltmp16:
	;DEBUG_VALUE: eval_prog:b <- $w13
	;DEBUG_VALUE: eval_prog:a <- $w12
	;DEBUG_VALUE: eval_prog:op <- 2
	.loc	1 3 91 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:123 ]
	sdiv	w14, w12, w13
	msub	w12, w14, w13, w12
Ltmp17:
	.loc	1 9 4                           ; evidence/numeric-operator-boundaries/original.c:9:4
	stp	x9, x10, [sp, #16]
	stp	x25, x8, [sp]
	stp	x11, x12, [sp, #32]
	mov	x0, x19
	bl	_printf
Ltmp18:
	;DEBUG_VALUE: i <- 1
	.loc	1 8 17                          ; evidence/numeric-operator-boundaries/original.c:8:17
	str	w23, [sp, #60]
	.loc	1 8 34                          ; evidence/numeric-operator-boundaries/original.c:8:34
	str	w25, [sp, #56]
	.loc	1 8 47                          ; evidence/numeric-operator-boundaries/original.c:8:47
	str	w21, [sp, #52]
	.loc	1 8 59                          ; evidence/numeric-operator-boundaries/original.c:8:59
	str	w22, [sp, #48]
	.loc	1 9 4 is_stmt 0                 ; evidence/numeric-operator-boundaries/original.c:9:4
	ldr	w8, [sp, #60]
	.loc	1 9 55                          ; evidence/numeric-operator-boundaries/original.c:9:55
	ldr	w9, [sp, #60]
	.loc	1 9 61                          ; evidence/numeric-operator-boundaries/original.c:9:61
	ldr	w10, [sp, #56]
Ltmp19:
	;DEBUG_VALUE: eval_prog:a <- $w9
	.loc	1 3 55 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:55 @[ evidence/numeric-operator-boundaries/original.c:9:45 ]
	lsl	w9, w9, w10
Ltmp20:
	;DEBUG_VALUE: eval_prog:op <- 0
	.loc	1 9 80 is_stmt 0                ; evidence/numeric-operator-boundaries/original.c:9:80
	ldr	w10, [sp, #60]
	.loc	1 9 86                          ; evidence/numeric-operator-boundaries/original.c:9:86
	ldr	w11, [sp, #56]
Ltmp21:
	;DEBUG_VALUE: eval_prog:a <- $w10
	.loc	1 3 78 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:78 @[ evidence/numeric-operator-boundaries/original.c:9:70 ]
	asr	w10, w10, w11
Ltmp22:
	;DEBUG_VALUE: eval_prog:op <- 1
	.loc	1 9 105 is_stmt 0               ; evidence/numeric-operator-boundaries/original.c:9:105
	ldr	w11, [sp, #60]
	.loc	1 9 111                         ; evidence/numeric-operator-boundaries/original.c:9:111
	ldr	w12, [sp, #52]
Ltmp23:
	;DEBUG_VALUE: eval_prog:b <- $w12
	;DEBUG_VALUE: eval_prog:a <- $w11
	.loc	1 3 91 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:95 ]
	sdiv	w13, w11, w12
	;DEBUG_VALUE: eval_prog:op <- 2
	msub	w11, w13, w12, w11
Ltmp24:
	.loc	1 9 133 is_stmt 0               ; evidence/numeric-operator-boundaries/original.c:9:133
	ldr	w12, [sp, #60]
Ltmp25:
	.loc	1 9 139                         ; evidence/numeric-operator-boundaries/original.c:9:139
	ldr	w13, [sp, #48]
Ltmp26:
	;DEBUG_VALUE: eval_prog:b <- $w13
	;DEBUG_VALUE: eval_prog:a <- $w12
	.loc	1 3 91 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:123 ]
	sdiv	w14, w12, w13
	;DEBUG_VALUE: eval_prog:op <- 2
	msub	w12, w14, w13, w12
Ltmp27:
	.loc	1 9 4                           ; evidence/numeric-operator-boundaries/original.c:9:4
	stp	x9, x10, [sp, #16]
	stp	x25, x8, [sp]
	stp	x11, x12, [sp, #32]
	mov	x0, x19
	bl	_printf
Ltmp28:
	;DEBUG_VALUE: i <- 2
	.loc	1 8 17                          ; evidence/numeric-operator-boundaries/original.c:8:17
	str	w20, [sp, #60]
	.loc	1 8 34                          ; evidence/numeric-operator-boundaries/original.c:8:34
	str	w25, [sp, #56]
	.loc	1 8 47                          ; evidence/numeric-operator-boundaries/original.c:8:47
	str	w21, [sp, #52]
	.loc	1 8 59                          ; evidence/numeric-operator-boundaries/original.c:8:59
	str	w22, [sp, #48]
	.loc	1 9 4 is_stmt 0                 ; evidence/numeric-operator-boundaries/original.c:9:4
	ldr	w8, [sp, #60]
	.loc	1 9 55                          ; evidence/numeric-operator-boundaries/original.c:9:55
	ldr	w9, [sp, #60]
	.loc	1 9 61                          ; evidence/numeric-operator-boundaries/original.c:9:61
	ldr	w10, [sp, #56]
Ltmp29:
	;DEBUG_VALUE: eval_prog:a <- $w9
	.loc	1 3 55 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:55 @[ evidence/numeric-operator-boundaries/original.c:9:45 ]
	lsl	w9, w9, w10
Ltmp30:
	;DEBUG_VALUE: eval_prog:op <- 0
	.loc	1 9 80 is_stmt 0                ; evidence/numeric-operator-boundaries/original.c:9:80
	ldr	w10, [sp, #60]
	.loc	1 9 86                          ; evidence/numeric-operator-boundaries/original.c:9:86
	ldr	w11, [sp, #56]
Ltmp31:
	;DEBUG_VALUE: eval_prog:a <- $w10
	.loc	1 3 78 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:78 @[ evidence/numeric-operator-boundaries/original.c:9:70 ]
	asr	w10, w10, w11
Ltmp32:
	;DEBUG_VALUE: eval_prog:op <- 1
	.loc	1 9 105 is_stmt 0               ; evidence/numeric-operator-boundaries/original.c:9:105
	ldr	w11, [sp, #60]
	.loc	1 9 111                         ; evidence/numeric-operator-boundaries/original.c:9:111
	ldr	w12, [sp, #52]
Ltmp33:
	;DEBUG_VALUE: eval_prog:b <- $w12
	;DEBUG_VALUE: eval_prog:a <- $w11
	.loc	1 3 91 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:95 ]
	sdiv	w13, w11, w12
	;DEBUG_VALUE: eval_prog:op <- 2
	msub	w11, w13, w12, w11
Ltmp34:
	.loc	1 9 133 is_stmt 0               ; evidence/numeric-operator-boundaries/original.c:9:133
	ldr	w12, [sp, #60]
Ltmp35:
	.loc	1 9 139                         ; evidence/numeric-operator-boundaries/original.c:9:139
	ldr	w13, [sp, #48]
Ltmp36:
	;DEBUG_VALUE: eval_prog:b <- $w13
	;DEBUG_VALUE: eval_prog:a <- $w12
	.loc	1 3 91 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:123 ]
	sdiv	w14, w12, w13
	;DEBUG_VALUE: eval_prog:op <- 2
	msub	w12, w14, w13, w12
Ltmp37:
	.loc	1 9 4                           ; evidence/numeric-operator-boundaries/original.c:9:4
	stp	x9, x10, [sp, #16]
	stp	x25, x8, [sp]
	stp	x11, x12, [sp, #32]
	mov	x0, x19
	bl	_printf
Ltmp38:
	;DEBUG_VALUE: i <- 3
	.loc	1 8 17                          ; evidence/numeric-operator-boundaries/original.c:8:17
	str	w24, [sp, #60]
	.loc	1 8 34                          ; evidence/numeric-operator-boundaries/original.c:8:34
	str	w25, [sp, #56]
	.loc	1 8 47                          ; evidence/numeric-operator-boundaries/original.c:8:47
	str	w21, [sp, #52]
	.loc	1 8 59                          ; evidence/numeric-operator-boundaries/original.c:8:59
	str	w22, [sp, #48]
	.loc	1 9 4 is_stmt 0                 ; evidence/numeric-operator-boundaries/original.c:9:4
	ldr	w8, [sp, #60]
	.loc	1 9 55                          ; evidence/numeric-operator-boundaries/original.c:9:55
	ldr	w9, [sp, #60]
	.loc	1 9 61                          ; evidence/numeric-operator-boundaries/original.c:9:61
	ldr	w10, [sp, #56]
Ltmp39:
	;DEBUG_VALUE: eval_prog:a <- $w9
	.loc	1 3 55 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:55 @[ evidence/numeric-operator-boundaries/original.c:9:45 ]
	lsl	w9, w9, w10
Ltmp40:
	;DEBUG_VALUE: eval_prog:op <- 0
	.loc	1 9 80 is_stmt 0                ; evidence/numeric-operator-boundaries/original.c:9:80
	ldr	w10, [sp, #60]
	.loc	1 9 86                          ; evidence/numeric-operator-boundaries/original.c:9:86
	ldr	w11, [sp, #56]
Ltmp41:
	;DEBUG_VALUE: eval_prog:a <- $w10
	.loc	1 3 78 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:78 @[ evidence/numeric-operator-boundaries/original.c:9:70 ]
	asr	w10, w10, w11
Ltmp42:
	;DEBUG_VALUE: eval_prog:op <- 1
	.loc	1 9 105 is_stmt 0               ; evidence/numeric-operator-boundaries/original.c:9:105
	ldr	w11, [sp, #60]
	.loc	1 9 111                         ; evidence/numeric-operator-boundaries/original.c:9:111
	ldr	w12, [sp, #52]
Ltmp43:
	;DEBUG_VALUE: eval_prog:b <- $w12
	;DEBUG_VALUE: eval_prog:a <- $w11
	.loc	1 3 91 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:95 ]
	sdiv	w13, w11, w12
	;DEBUG_VALUE: eval_prog:op <- 2
	msub	w11, w13, w12, w11
Ltmp44:
	.loc	1 9 133 is_stmt 0               ; evidence/numeric-operator-boundaries/original.c:9:133
	ldr	w12, [sp, #60]
Ltmp45:
	.loc	1 9 139                         ; evidence/numeric-operator-boundaries/original.c:9:139
	ldr	w13, [sp, #48]
Ltmp46:
	;DEBUG_VALUE: eval_prog:b <- $w13
	;DEBUG_VALUE: eval_prog:a <- $w12
	.loc	1 3 91 is_stmt 1                ; evidence/numeric-operator-boundaries/original.c:3:91 @[ evidence/numeric-operator-boundaries/original.c:9:123 ]
	sdiv	w14, w12, w13
	;DEBUG_VALUE: eval_prog:op <- 2
	msub	w12, w14, w13, w12
Ltmp47:
	.loc	1 9 4                           ; evidence/numeric-operator-boundaries/original.c:9:4
	stp	x9, x10, [sp, #16]
	stp	x25, x8, [sp]
	stp	x11, x12, [sp, #32]
	mov	x0, x19
	bl	_printf
Ltmp48:
	;DEBUG_VALUE: i <- 4
	.loc	1 6 37                          ; evidence/numeric-operator-boundaries/original.c:6:37
	add	w25, w25, #1
Ltmp49:
	;DEBUG_VALUE: count <- $w25
	.loc	1 6 2                           ; evidence/numeric-operator-boundaries/original.c:6:2
	cmp	w25, #128
	b.ne	LBB1_1
Ltmp50:
; %bb.2:
	.loc	1 13 1                          ; evidence/numeric-operator-boundaries/original.c:13:1
	mov	w0, #0                          ; =0x0
	.cfi_def_cfa wsp, 144
	.loc	1 13 1 epilogue_begin is_stmt 0 ; evidence/numeric-operator-boundaries/original.c:13:1
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #144
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	.cfi_restore w19
	.cfi_restore w20
	.cfi_restore w21
	.cfi_restore w22
	.cfi_restore w23
	.cfi_restore w24
	.cfi_restore w25
	.cfi_restore w26
	ret
Ltmp51:
	.loh AdrpAdd	Lloh0, Lloh1
Lfunc_end1:
	.cfi_endproc
	.file	2 "/home/a" "code/phase2-center/dependencies/zig/lib/libc/include/any-darwin-any/_printf.h"
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"%d %d %d %d %d %d\n"

	.section	__DWARF,__debug_loc,regular,debug
Lsection_debug_loc:
Ldebug_loc0:
Lset0 = Lfunc_begin0-Lfunc_begin0
	.quad	Lset0
Lset1 = Ltmp2-Lfunc_begin0
	.quad	Lset1
	.short	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
Lset2 = Ltmp2-Lfunc_begin0
	.quad	Lset2
Lset3 = Ltmp3-Lfunc_begin0
	.quad	Lset3
	.short	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
Lset4 = Ltmp3-Lfunc_begin0
	.quad	Lset4
Lset5 = Ltmp4-Lfunc_begin0
	.quad	Lset5
	.short	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
Lset6 = Ltmp4-Lfunc_begin0
	.quad	Lset6
Lset7 = Ltmp5-Lfunc_begin0
	.quad	Lset7
	.short	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
Lset8 = Ltmp5-Lfunc_begin0
	.quad	Lset8
Lset9 = Ltmp6-Lfunc_begin0
	.quad	Lset9
	.short	1                               ; Loc expr size
	.byte	80                              ; DW_OP_reg0
Lset10 = Ltmp6-Lfunc_begin0
	.quad	Lset10
Lset11 = Lfunc_end0-Lfunc_begin0
	.quad	Lset11
	.short	4                               ; Loc expr size
	.byte	163                             ; DW_OP_entry_value
	.byte	1                               ; 1
	.byte	80                              ; DW_OP_reg0
	.byte	159                             ; DW_OP_stack_value
	.quad	0
	.quad	0
Ldebug_loc1:
Lset12 = Ltmp8-Lfunc_begin0
	.quad	Lset12
Lset13 = Ltmp18-Lfunc_begin0
	.quad	Lset13
	.short	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	0                               ; 0
	.byte	159                             ; DW_OP_stack_value
Lset14 = Ltmp18-Lfunc_begin0
	.quad	Lset14
Lset15 = Ltmp28-Lfunc_begin0
	.quad	Lset15
	.short	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	1                               ; 1
	.byte	159                             ; DW_OP_stack_value
Lset16 = Ltmp28-Lfunc_begin0
	.quad	Lset16
Lset17 = Ltmp38-Lfunc_begin0
	.quad	Lset17
	.short	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	2                               ; 2
	.byte	159                             ; DW_OP_stack_value
Lset18 = Ltmp38-Lfunc_begin0
	.quad	Lset18
Lset19 = Ltmp48-Lfunc_begin0
	.quad	Lset19
	.short	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	3                               ; 3
	.byte	159                             ; DW_OP_stack_value
Lset20 = Ltmp48-Lfunc_begin0
	.quad	Lset20
Lset21 = Ltmp50-Lfunc_begin0
	.quad	Lset21
	.short	3                               ; Loc expr size
	.byte	17                              ; DW_OP_consts
	.byte	4                               ; 4
	.byte	159                             ; DW_OP_stack_value
	.quad	0
	.quad	0
Ldebug_loc2:
Lset22 = Ltmp9-Lfunc_begin0
	.quad	Lset22
Lset23 = Ltmp10-Lfunc_begin0
	.quad	Lset23
	.short	1                               ; Loc expr size
	.byte	89                              ; DW_OP_reg9
Lset24 = Ltmp19-Lfunc_begin0
	.quad	Lset24
Lset25 = Ltmp20-Lfunc_begin0
	.quad	Lset25
	.short	1                               ; Loc expr size
	.byte	89                              ; DW_OP_reg9
Lset26 = Ltmp29-Lfunc_begin0
	.quad	Lset26
Lset27 = Ltmp30-Lfunc_begin0
	.quad	Lset27
	.short	1                               ; Loc expr size
	.byte	89                              ; DW_OP_reg9
Lset28 = Ltmp39-Lfunc_begin0
	.quad	Lset28
Lset29 = Ltmp40-Lfunc_begin0
	.quad	Lset29
	.short	1                               ; Loc expr size
	.byte	89                              ; DW_OP_reg9
	.quad	0
	.quad	0
Ldebug_loc3:
Lset30 = Ltmp11-Lfunc_begin0
	.quad	Lset30
Lset31 = Ltmp12-Lfunc_begin0
	.quad	Lset31
	.short	1                               ; Loc expr size
	.byte	90                              ; DW_OP_reg10
Lset32 = Ltmp21-Lfunc_begin0
	.quad	Lset32
Lset33 = Ltmp22-Lfunc_begin0
	.quad	Lset33
	.short	1                               ; Loc expr size
	.byte	90                              ; DW_OP_reg10
Lset34 = Ltmp31-Lfunc_begin0
	.quad	Lset34
Lset35 = Ltmp32-Lfunc_begin0
	.quad	Lset35
	.short	1                               ; Loc expr size
	.byte	90                              ; DW_OP_reg10
Lset36 = Ltmp41-Lfunc_begin0
	.quad	Lset36
Lset37 = Ltmp42-Lfunc_begin0
	.quad	Lset37
	.short	1                               ; Loc expr size
	.byte	90                              ; DW_OP_reg10
	.quad	0
	.quad	0
Ldebug_loc4:
Lset38 = Ltmp13-Lfunc_begin0
	.quad	Lset38
Lset39 = Ltmp15-Lfunc_begin0
	.quad	Lset39
	.short	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
Lset40 = Ltmp23-Lfunc_begin0
	.quad	Lset40
Lset41 = Ltmp25-Lfunc_begin0
	.quad	Lset41
	.short	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
Lset42 = Ltmp33-Lfunc_begin0
	.quad	Lset42
Lset43 = Ltmp35-Lfunc_begin0
	.quad	Lset43
	.short	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
Lset44 = Ltmp43-Lfunc_begin0
	.quad	Lset44
Lset45 = Ltmp45-Lfunc_begin0
	.quad	Lset45
	.short	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
	.quad	0
	.quad	0
Ldebug_loc5:
Lset46 = Ltmp13-Lfunc_begin0
	.quad	Lset46
Lset47 = Ltmp14-Lfunc_begin0
	.quad	Lset47
	.short	1                               ; Loc expr size
	.byte	91                              ; DW_OP_reg11
Lset48 = Ltmp23-Lfunc_begin0
	.quad	Lset48
Lset49 = Ltmp24-Lfunc_begin0
	.quad	Lset49
	.short	1                               ; Loc expr size
	.byte	91                              ; DW_OP_reg11
Lset50 = Ltmp33-Lfunc_begin0
	.quad	Lset50
Lset51 = Ltmp34-Lfunc_begin0
	.quad	Lset51
	.short	1                               ; Loc expr size
	.byte	91                              ; DW_OP_reg11
Lset52 = Ltmp43-Lfunc_begin0
	.quad	Lset52
Lset53 = Ltmp44-Lfunc_begin0
	.quad	Lset53
	.short	1                               ; Loc expr size
	.byte	91                              ; DW_OP_reg11
	.quad	0
	.quad	0
Ldebug_loc6:
Lset54 = Ltmp16-Lfunc_begin0
	.quad	Lset54
Lset55 = Ltmp18-Lfunc_begin0
	.quad	Lset55
	.short	1                               ; Loc expr size
	.byte	93                              ; DW_OP_reg13
Lset56 = Ltmp26-Lfunc_begin0
	.quad	Lset56
Lset57 = Ltmp28-Lfunc_begin0
	.quad	Lset57
	.short	1                               ; Loc expr size
	.byte	93                              ; DW_OP_reg13
Lset58 = Ltmp36-Lfunc_begin0
	.quad	Lset58
Lset59 = Ltmp38-Lfunc_begin0
	.quad	Lset59
	.short	1                               ; Loc expr size
	.byte	93                              ; DW_OP_reg13
Lset60 = Ltmp46-Lfunc_begin0
	.quad	Lset60
Lset61 = Ltmp48-Lfunc_begin0
	.quad	Lset61
	.short	1                               ; Loc expr size
	.byte	93                              ; DW_OP_reg13
	.quad	0
	.quad	0
Ldebug_loc7:
Lset62 = Ltmp16-Lfunc_begin0
	.quad	Lset62
Lset63 = Ltmp17-Lfunc_begin0
	.quad	Lset63
	.short	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
Lset64 = Ltmp26-Lfunc_begin0
	.quad	Lset64
Lset65 = Ltmp27-Lfunc_begin0
	.quad	Lset65
	.short	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
Lset66 = Ltmp36-Lfunc_begin0
	.quad	Lset66
Lset67 = Ltmp37-Lfunc_begin0
	.quad	Lset67
	.short	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
Lset68 = Ltmp46-Lfunc_begin0
	.quad	Lset68
Lset69 = Ltmp47-Lfunc_begin0
	.quad	Lset69
	.short	1                               ; Loc expr size
	.byte	92                              ; DW_OP_reg12
	.quad	0
	.quad	0
	.section	__DWARF,__debug_abbrev,regular,debug
Lsection_abbrev:
	.byte	1                               ; Abbreviation Code
	.byte	17                              ; DW_TAG_compile_unit
	.byte	1                               ; DW_CHILDREN_yes
	.byte	37                              ; DW_AT_producer
	.byte	14                              ; DW_FORM_strp
	.byte	19                              ; DW_AT_language
	.byte	5                               ; DW_FORM_data2
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.ascii	"\202|"                         ; DW_AT_LLVM_sysroot
	.byte	14                              ; DW_FORM_strp
	.byte	16                              ; DW_AT_stmt_list
	.byte	23                              ; DW_FORM_sec_offset
	.byte	27                              ; DW_AT_comp_dir
	.byte	14                              ; DW_FORM_strp
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	17                              ; DW_AT_low_pc
	.byte	1                               ; DW_FORM_addr
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	2                               ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	3                               ; Abbreviation Code
	.byte	1                               ; DW_TAG_array_type
	.byte	1                               ; DW_CHILDREN_yes
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	4                               ; Abbreviation Code
	.byte	33                              ; DW_TAG_subrange_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	55                              ; DW_AT_count
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	5                               ; Abbreviation Code
	.byte	36                              ; DW_TAG_base_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	62                              ; DW_AT_encoding
	.byte	11                              ; DW_FORM_data1
	.byte	11                              ; DW_AT_byte_size
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	6                               ; Abbreviation Code
	.byte	36                              ; DW_TAG_base_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	11                              ; DW_AT_byte_size
	.byte	11                              ; DW_FORM_data1
	.byte	62                              ; DW_AT_encoding
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	7                               ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	1                               ; DW_FORM_addr
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.ascii	"\347\177"                      ; DW_AT_APPLE_omit_frame_ptr
	.byte	25                              ; DW_FORM_flag_present
	.byte	64                              ; DW_AT_frame_base
	.byte	24                              ; DW_FORM_exprloc
	.byte	122                             ; DW_AT_call_all_calls
	.byte	25                              ; DW_FORM_flag_present
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	8                               ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	23                              ; DW_FORM_sec_offset
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	9                               ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	10                              ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	32                              ; DW_AT_inline
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	11                              ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	12                              ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	1                               ; DW_FORM_addr
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	64                              ; DW_AT_frame_base
	.byte	24                              ; DW_FORM_exprloc
	.byte	122                             ; DW_AT_call_all_calls
	.byte	25                              ; DW_FORM_flag_present
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	13                              ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	14                              ; Abbreviation Code
	.byte	11                              ; DW_TAG_lexical_block
	.byte	1                               ; DW_CHILDREN_yes
	.byte	17                              ; DW_AT_low_pc
	.byte	1                               ; DW_FORM_addr
	.byte	18                              ; DW_AT_high_pc
	.byte	6                               ; DW_FORM_data4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	15                              ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	16                              ; Abbreviation Code
	.byte	52                              ; DW_TAG_variable
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	23                              ; DW_FORM_sec_offset
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	17                              ; Abbreviation Code
	.byte	29                              ; DW_TAG_inlined_subroutine
	.byte	1                               ; DW_CHILDREN_yes
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	85                              ; DW_AT_ranges
	.byte	23                              ; DW_FORM_sec_offset
	.byte	88                              ; DW_AT_call_file
	.byte	11                              ; DW_FORM_data1
	.byte	89                              ; DW_AT_call_line
	.byte	11                              ; DW_FORM_data1
	.byte	87                              ; DW_AT_call_column
	.byte	11                              ; DW_FORM_data1
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	18                              ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	28                              ; DW_AT_const_value
	.byte	13                              ; DW_FORM_sdata
	.byte	49                              ; DW_AT_abstract_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	19                              ; Abbreviation Code
	.byte	72                              ; DW_TAG_call_site
	.byte	1                               ; DW_CHILDREN_yes
	.byte	127                             ; DW_AT_call_origin
	.byte	19                              ; DW_FORM_ref4
	.byte	125                             ; DW_AT_call_return_pc
	.byte	1                               ; DW_FORM_addr
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	20                              ; Abbreviation Code
	.byte	73                              ; DW_TAG_call_site_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	2                               ; DW_AT_location
	.byte	24                              ; DW_FORM_exprloc
	.byte	126                             ; DW_AT_call_value
	.byte	24                              ; DW_FORM_exprloc
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	21                              ; Abbreviation Code
	.byte	46                              ; DW_TAG_subprogram
	.byte	1                               ; DW_CHILDREN_yes
	.byte	3                               ; DW_AT_name
	.byte	14                              ; DW_FORM_strp
	.byte	58                              ; DW_AT_decl_file
	.byte	11                              ; DW_FORM_data1
	.byte	59                              ; DW_AT_decl_line
	.byte	11                              ; DW_FORM_data1
	.byte	39                              ; DW_AT_prototyped
	.byte	25                              ; DW_FORM_flag_present
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	60                              ; DW_AT_declaration
	.byte	25                              ; DW_FORM_flag_present
	.byte	63                              ; DW_AT_external
	.byte	25                              ; DW_FORM_flag_present
	.ascii	"\341\177"                      ; DW_AT_APPLE_optimized
	.byte	25                              ; DW_FORM_flag_present
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	22                              ; Abbreviation Code
	.byte	5                               ; DW_TAG_formal_parameter
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	23                              ; Abbreviation Code
	.byte	24                              ; DW_TAG_unspecified_parameters
	.byte	0                               ; DW_CHILDREN_no
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	24                              ; Abbreviation Code
	.byte	55                              ; DW_TAG_restrict_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	25                              ; Abbreviation Code
	.byte	15                              ; DW_TAG_pointer_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	26                              ; Abbreviation Code
	.byte	38                              ; DW_TAG_const_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	27                              ; Abbreviation Code
	.byte	53                              ; DW_TAG_volatile_type
	.byte	0                               ; DW_CHILDREN_no
	.byte	73                              ; DW_AT_type
	.byte	19                              ; DW_FORM_ref4
	.byte	0                               ; EOM(1)
	.byte	0                               ; EOM(2)
	.byte	0                               ; EOM(3)
	.section	__DWARF,__debug_info,regular,debug
Lsection_info:
Lcu_begin0:
Lset70 = Ldebug_info_end0-Ldebug_info_start0 ; Length of Unit
	.long	Lset70
Ldebug_info_start0:
	.short	4                               ; DWARF version number
Lset71 = Lsection_abbrev-Lsection_abbrev ; Offset Into Abbrev. Section
	.long	Lset71
	.byte	8                               ; Address Size (in bytes)
	.byte	1                               ; Abbrev [1] 0xb:0x256 DW_TAG_compile_unit
	.long	0                               ; DW_AT_producer
	.short	29                              ; DW_AT_language
	.long	21                              ; DW_AT_name
	.long	69                              ; DW_AT_LLVM_sysroot
Lset72 = Lline_table_start0-Lsection_line ; DW_AT_stmt_list
	.long	Lset72
	.long	71                              ; DW_AT_comp_dir
                                        ; DW_AT_APPLE_optimized
	.quad	Lfunc_begin0                    ; DW_AT_low_pc
Lset73 = Lfunc_end1-Lfunc_begin0        ; DW_AT_high_pc
	.long	Lset73
	.byte	2                               ; Abbrev [2] 0x2e:0x11 DW_TAG_variable
	.long	63                              ; DW_AT_type
	.byte	1                               ; DW_AT_decl_file
	.byte	9                               ; DW_AT_decl_line
	.byte	9                               ; DW_AT_location
	.byte	3
	.quad	l_.str
	.byte	3                               ; Abbrev [3] 0x3f:0xc DW_TAG_array_type
	.long	75                              ; DW_AT_type
	.byte	4                               ; Abbrev [4] 0x44:0x6 DW_TAG_subrange_type
	.long	82                              ; DW_AT_type
	.byte	19                              ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	5                               ; Abbrev [5] 0x4b:0x7 DW_TAG_base_type
	.long	106                             ; DW_AT_name
	.byte	6                               ; DW_AT_encoding
	.byte	1                               ; DW_AT_byte_size
	.byte	6                               ; Abbrev [6] 0x52:0x7 DW_TAG_base_type
	.long	111                             ; DW_AT_name
	.byte	8                               ; DW_AT_byte_size
	.byte	7                               ; DW_AT_encoding
	.byte	7                               ; Abbrev [7] 0x59:0x2b DW_TAG_subprogram
	.quad	Lfunc_begin0                    ; DW_AT_low_pc
Lset74 = Lfunc_end0-Lfunc_begin0        ; DW_AT_high_pc
	.long	Lset74
                                        ; DW_AT_APPLE_omit_frame_ptr
	.byte	1                               ; DW_AT_frame_base
	.byte	111
                                        ; DW_AT_call_all_calls
	.long	132                             ; DW_AT_abstract_origin
	.byte	8                               ; Abbrev [8] 0x6c:0x9 DW_TAG_formal_parameter
Lset75 = Ldebug_loc0-Lsection_debug_loc ; DW_AT_location
	.long	Lset75
	.long	144                             ; DW_AT_abstract_origin
	.byte	9                               ; Abbrev [9] 0x75:0x7 DW_TAG_formal_parameter
	.byte	1                               ; DW_AT_location
	.byte	81
	.long	155                             ; DW_AT_abstract_origin
	.byte	9                               ; Abbrev [9] 0x7c:0x7 DW_TAG_formal_parameter
	.byte	1                               ; DW_AT_location
	.byte	82
	.long	166                             ; DW_AT_abstract_origin
	.byte	0                               ; End Of Children Mark
	.byte	10                              ; Abbrev [10] 0x84:0x2e DW_TAG_subprogram
	.long	131                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	3                               ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	178                             ; DW_AT_type
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	1                               ; DW_AT_inline
	.byte	11                              ; Abbrev [11] 0x90:0xb DW_TAG_formal_parameter
	.long	145                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	3                               ; DW_AT_decl_line
	.long	178                             ; DW_AT_type
	.byte	11                              ; Abbrev [11] 0x9b:0xb DW_TAG_formal_parameter
	.long	147                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	3                               ; DW_AT_decl_line
	.long	178                             ; DW_AT_type
	.byte	11                              ; Abbrev [11] 0xa6:0xb DW_TAG_formal_parameter
	.long	149                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	3                               ; DW_AT_decl_line
	.long	178                             ; DW_AT_type
	.byte	0                               ; End Of Children Mark
	.byte	5                               ; Abbrev [5] 0xb2:0x7 DW_TAG_base_type
	.long	141                             ; DW_AT_name
	.byte	5                               ; DW_AT_encoding
	.byte	4                               ; DW_AT_byte_size
	.byte	12                              ; Abbrev [12] 0xb9:0x175 DW_TAG_subprogram
	.quad	Lfunc_begin1                    ; DW_AT_low_pc
Lset76 = Lfunc_end1-Lfunc_begin1        ; DW_AT_high_pc
	.long	Lset76
	.byte	1                               ; DW_AT_frame_base
	.byte	109
                                        ; DW_AT_call_all_calls
	.long	152                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	4                               ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	178                             ; DW_AT_type
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	13                              ; Abbrev [13] 0xd2:0xb DW_TAG_variable
	.long	202                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	5                               ; DW_AT_decl_line
	.long	596                             ; DW_AT_type
	.byte	14                              ; Abbrev [14] 0xdd:0x100 DW_TAG_lexical_block
	.quad	Ltmp8                           ; DW_AT_low_pc
Lset77 = Ltmp50-Ltmp8                   ; DW_AT_high_pc
	.long	Lset77
	.byte	15                              ; Abbrev [15] 0xea:0xd DW_TAG_variable
	.byte	1                               ; DW_AT_location
	.byte	105
	.long	194                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	6                               ; DW_AT_decl_line
	.long	178                             ; DW_AT_type
	.byte	14                              ; Abbrev [14] 0xf7:0xe5 DW_TAG_lexical_block
	.quad	Ltmp8                           ; DW_AT_low_pc
Lset78 = Ltmp48-Ltmp8                   ; DW_AT_high_pc
	.long	Lset78
	.byte	16                              ; Abbrev [16] 0x104:0xf DW_TAG_variable
Lset79 = Ldebug_loc1-Lsection_debug_loc ; DW_AT_location
	.long	Lset79
	.long	200                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	7                               ; DW_AT_decl_line
	.long	178                             ; DW_AT_type
	.byte	14                              ; Abbrev [14] 0x113:0xc8 DW_TAG_lexical_block
	.quad	Ltmp8                           ; DW_AT_low_pc
Lset80 = Ltmp48-Ltmp8                   ; DW_AT_high_pc
	.long	Lset80
	.byte	15                              ; Abbrev [15] 0x120:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	143
	.byte	60
	.long	164                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	8                               ; DW_AT_decl_line
	.long	591                             ; DW_AT_type
	.byte	15                              ; Abbrev [15] 0x12e:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	143
	.byte	56
	.long	170                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	8                               ; DW_AT_decl_line
	.long	591                             ; DW_AT_type
	.byte	15                              ; Abbrev [15] 0x13c:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	143
	.byte	52
	.long	176                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	8                               ; DW_AT_decl_line
	.long	591                             ; DW_AT_type
	.byte	15                              ; Abbrev [15] 0x14a:0xe DW_TAG_variable
	.byte	2                               ; DW_AT_location
	.byte	143
	.byte	48
	.long	185                             ; DW_AT_name
	.byte	1                               ; DW_AT_decl_file
	.byte	8                               ; DW_AT_decl_line
	.long	591                             ; DW_AT_type
	.byte	17                              ; Abbrev [17] 0x158:0x1c DW_TAG_inlined_subroutine
	.long	132                             ; DW_AT_abstract_origin
Lset81 = Ldebug_ranges0-Ldebug_range    ; DW_AT_ranges
	.long	Lset81
	.byte	1                               ; DW_AT_call_file
	.byte	9                               ; DW_AT_call_line
	.byte	45                              ; DW_AT_call_column
	.byte	8                               ; Abbrev [8] 0x164:0x9 DW_TAG_formal_parameter
Lset82 = Ldebug_loc2-Lsection_debug_loc ; DW_AT_location
	.long	Lset82
	.long	144                             ; DW_AT_abstract_origin
	.byte	18                              ; Abbrev [18] 0x16d:0x6 DW_TAG_formal_parameter
	.byte	0                               ; DW_AT_const_value
	.long	166                             ; DW_AT_abstract_origin
	.byte	0                               ; End Of Children Mark
	.byte	17                              ; Abbrev [17] 0x174:0x1c DW_TAG_inlined_subroutine
	.long	132                             ; DW_AT_abstract_origin
Lset83 = Ldebug_ranges1-Ldebug_range    ; DW_AT_ranges
	.long	Lset83
	.byte	1                               ; DW_AT_call_file
	.byte	9                               ; DW_AT_call_line
	.byte	70                              ; DW_AT_call_column
	.byte	8                               ; Abbrev [8] 0x180:0x9 DW_TAG_formal_parameter
Lset84 = Ldebug_loc3-Lsection_debug_loc ; DW_AT_location
	.long	Lset84
	.long	144                             ; DW_AT_abstract_origin
	.byte	18                              ; Abbrev [18] 0x189:0x6 DW_TAG_formal_parameter
	.byte	1                               ; DW_AT_const_value
	.long	166                             ; DW_AT_abstract_origin
	.byte	0                               ; End Of Children Mark
	.byte	17                              ; Abbrev [17] 0x190:0x25 DW_TAG_inlined_subroutine
	.long	132                             ; DW_AT_abstract_origin
Lset85 = Ldebug_ranges2-Ldebug_range    ; DW_AT_ranges
	.long	Lset85
	.byte	1                               ; DW_AT_call_file
	.byte	9                               ; DW_AT_call_line
	.byte	95                              ; DW_AT_call_column
	.byte	8                               ; Abbrev [8] 0x19c:0x9 DW_TAG_formal_parameter
Lset86 = Ldebug_loc5-Lsection_debug_loc ; DW_AT_location
	.long	Lset86
	.long	144                             ; DW_AT_abstract_origin
	.byte	8                               ; Abbrev [8] 0x1a5:0x9 DW_TAG_formal_parameter
Lset87 = Ldebug_loc4-Lsection_debug_loc ; DW_AT_location
	.long	Lset87
	.long	155                             ; DW_AT_abstract_origin
	.byte	18                              ; Abbrev [18] 0x1ae:0x6 DW_TAG_formal_parameter
	.byte	2                               ; DW_AT_const_value
	.long	166                             ; DW_AT_abstract_origin
	.byte	0                               ; End Of Children Mark
	.byte	17                              ; Abbrev [17] 0x1b5:0x25 DW_TAG_inlined_subroutine
	.long	132                             ; DW_AT_abstract_origin
Lset88 = Ldebug_ranges3-Ldebug_range    ; DW_AT_ranges
	.long	Lset88
	.byte	1                               ; DW_AT_call_file
	.byte	9                               ; DW_AT_call_line
	.byte	123                             ; DW_AT_call_column
	.byte	8                               ; Abbrev [8] 0x1c1:0x9 DW_TAG_formal_parameter
Lset89 = Ldebug_loc7-Lsection_debug_loc ; DW_AT_location
	.long	Lset89
	.long	144                             ; DW_AT_abstract_origin
	.byte	8                               ; Abbrev [8] 0x1ca:0x9 DW_TAG_formal_parameter
Lset90 = Ldebug_loc6-Lsection_debug_loc ; DW_AT_location
	.long	Lset90
	.long	155                             ; DW_AT_abstract_origin
	.byte	18                              ; Abbrev [18] 0x1d3:0x6 DW_TAG_formal_parameter
	.byte	2                               ; DW_AT_const_value
	.long	166                             ; DW_AT_abstract_origin
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	19                              ; Abbrev [19] 0x1dd:0x14 DW_TAG_call_site
	.long	558                             ; DW_AT_call_origin
	.quad	Ltmp18                          ; DW_AT_call_return_pc
	.byte	20                              ; Abbrev [20] 0x1ea:0x6 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	2                               ; DW_AT_call_value
	.byte	131
	.byte	0
	.byte	0                               ; End Of Children Mark
	.byte	19                              ; Abbrev [19] 0x1f1:0x14 DW_TAG_call_site
	.long	558                             ; DW_AT_call_origin
	.quad	Ltmp28                          ; DW_AT_call_return_pc
	.byte	20                              ; Abbrev [20] 0x1fe:0x6 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	2                               ; DW_AT_call_value
	.byte	131
	.byte	0
	.byte	0                               ; End Of Children Mark
	.byte	19                              ; Abbrev [19] 0x205:0x14 DW_TAG_call_site
	.long	558                             ; DW_AT_call_origin
	.quad	Ltmp38                          ; DW_AT_call_return_pc
	.byte	20                              ; Abbrev [20] 0x212:0x6 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	2                               ; DW_AT_call_value
	.byte	131
	.byte	0
	.byte	0                               ; End Of Children Mark
	.byte	19                              ; Abbrev [19] 0x219:0x14 DW_TAG_call_site
	.long	558                             ; DW_AT_call_origin
	.quad	Ltmp48                          ; DW_AT_call_return_pc
	.byte	20                              ; Abbrev [20] 0x226:0x6 DW_TAG_call_site_parameter
	.byte	1                               ; DW_AT_location
	.byte	80
	.byte	2                               ; DW_AT_call_value
	.byte	131
	.byte	0
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
	.byte	21                              ; Abbrev [21] 0x22e:0x12 DW_TAG_subprogram
	.long	157                             ; DW_AT_name
	.byte	2                               ; DW_AT_decl_file
	.byte	34                              ; DW_AT_decl_line
                                        ; DW_AT_prototyped
	.long	178                             ; DW_AT_type
                                        ; DW_AT_declaration
                                        ; DW_AT_external
                                        ; DW_AT_APPLE_optimized
	.byte	22                              ; Abbrev [22] 0x239:0x5 DW_TAG_formal_parameter
	.long	576                             ; DW_AT_type
	.byte	23                              ; Abbrev [23] 0x23e:0x1 DW_TAG_unspecified_parameters
	.byte	0                               ; End Of Children Mark
	.byte	24                              ; Abbrev [24] 0x240:0x5 DW_TAG_restrict_type
	.long	581                             ; DW_AT_type
	.byte	25                              ; Abbrev [25] 0x245:0x5 DW_TAG_pointer_type
	.long	586                             ; DW_AT_type
	.byte	26                              ; Abbrev [26] 0x24a:0x5 DW_TAG_const_type
	.long	75                              ; DW_AT_type
	.byte	27                              ; Abbrev [27] 0x24f:0x5 DW_TAG_volatile_type
	.long	178                             ; DW_AT_type
	.byte	3                               ; Abbrev [3] 0x254:0xc DW_TAG_array_type
	.long	178                             ; DW_AT_type
	.byte	4                               ; Abbrev [4] 0x259:0x6 DW_TAG_subrange_type
	.long	82                              ; DW_AT_type
	.byte	4                               ; DW_AT_count
	.byte	0                               ; End Of Children Mark
	.byte	0                               ; End Of Children Mark
Ldebug_info_end0:
	.section	__DWARF,__debug_ranges,regular,debug
Ldebug_range:
Ldebug_ranges0:
Lset91 = Ltmp9-Lfunc_begin0
	.quad	Lset91
Lset92 = Ltmp10-Lfunc_begin0
	.quad	Lset92
Lset93 = Ltmp19-Lfunc_begin0
	.quad	Lset93
Lset94 = Ltmp20-Lfunc_begin0
	.quad	Lset94
Lset95 = Ltmp29-Lfunc_begin0
	.quad	Lset95
Lset96 = Ltmp30-Lfunc_begin0
	.quad	Lset96
Lset97 = Ltmp39-Lfunc_begin0
	.quad	Lset97
Lset98 = Ltmp40-Lfunc_begin0
	.quad	Lset98
	.quad	0
	.quad	0
Ldebug_ranges1:
Lset99 = Ltmp11-Lfunc_begin0
	.quad	Lset99
Lset100 = Ltmp12-Lfunc_begin0
	.quad	Lset100
Lset101 = Ltmp21-Lfunc_begin0
	.quad	Lset101
Lset102 = Ltmp22-Lfunc_begin0
	.quad	Lset102
Lset103 = Ltmp31-Lfunc_begin0
	.quad	Lset103
Lset104 = Ltmp32-Lfunc_begin0
	.quad	Lset104
Lset105 = Ltmp41-Lfunc_begin0
	.quad	Lset105
Lset106 = Ltmp42-Lfunc_begin0
	.quad	Lset106
	.quad	0
	.quad	0
Ldebug_ranges2:
Lset107 = Ltmp13-Lfunc_begin0
	.quad	Lset107
Lset108 = Ltmp14-Lfunc_begin0
	.quad	Lset108
Lset109 = Ltmp23-Lfunc_begin0
	.quad	Lset109
Lset110 = Ltmp24-Lfunc_begin0
	.quad	Lset110
Lset111 = Ltmp33-Lfunc_begin0
	.quad	Lset111
Lset112 = Ltmp34-Lfunc_begin0
	.quad	Lset112
Lset113 = Ltmp43-Lfunc_begin0
	.quad	Lset113
Lset114 = Ltmp44-Lfunc_begin0
	.quad	Lset114
	.quad	0
	.quad	0
Ldebug_ranges3:
Lset115 = Ltmp16-Lfunc_begin0
	.quad	Lset115
Lset116 = Ltmp17-Lfunc_begin0
	.quad	Lset116
Lset117 = Ltmp26-Lfunc_begin0
	.quad	Lset117
Lset118 = Ltmp27-Lfunc_begin0
	.quad	Lset118
Lset119 = Ltmp36-Lfunc_begin0
	.quad	Lset119
Lset120 = Ltmp37-Lfunc_begin0
	.quad	Lset120
Lset121 = Ltmp46-Lfunc_begin0
	.quad	Lset121
Lset122 = Ltmp47-Lfunc_begin0
	.quad	Lset122
	.quad	0
	.quad	0
	.section	__DWARF,__debug_str,regular,debug
Linfo_string:
	.asciz	"clang version 22.1.8"          ; string offset=0
	.asciz	"evidence/numeric-operator-boundaries/original.c" ; string offset=21
	.asciz	"/"                             ; string offset=69
	.asciz	"<prior-workspace>/zibra" ; string offset=71
	.asciz	"char"                          ; string offset=106
	.asciz	"__ARRAY_SIZE_TYPE__"           ; string offset=111
	.asciz	"eval_prog"                     ; string offset=131
	.asciz	"int"                           ; string offset=141
	.asciz	"a"                             ; string offset=145
	.asciz	"b"                             ; string offset=147
	.asciz	"op"                            ; string offset=149
	.asciz	"main"                          ; string offset=152
	.asciz	"printf"                        ; string offset=157
	.asciz	"value"                         ; string offset=164
	.asciz	"shift"                         ; string offset=170
	.asciz	"positive"                      ; string offset=176
	.asciz	"negative"                      ; string offset=185
	.asciz	"count"                         ; string offset=194
	.asciz	"i"                             ; string offset=200
	.asciz	"values"                        ; string offset=202
	.section	__DWARF,__apple_names,regular,debug
Lnames_begin:
	.long	1212240712                      ; Header Magic
	.short	1                               ; Header Version
	.short	0                               ; Header Hash Function
	.long	2                               ; Header Bucket Count
	.long	2                               ; Header Hash Count
	.long	12                              ; Header Data Length
	.long	0                               ; HeaderData Die Offset Base
	.long	1                               ; HeaderData Atom Count
	.short	1                               ; DW_ATOM_die_offset
	.short	6                               ; DW_FORM_data4
	.long	0                               ; Bucket 0
	.long	-1                              ; Bucket 1
	.long	2090499946                      ; Hash in Bucket 0
	.long	-79569212                       ; Hash in Bucket 0
Lset123 = LNames1-Lnames_begin          ; Offset in Bucket 0
	.long	Lset123
Lset124 = LNames0-Lnames_begin          ; Offset in Bucket 0
	.long	Lset124
LNames1:
	.long	152                             ; main
	.long	1                               ; Num DIEs
	.long	185
	.long	0
LNames0:
	.long	131                             ; eval_prog
	.long	5                               ; Num DIEs
	.long	89
	.long	344
	.long	372
	.long	400
	.long	437
	.long	0
	.section	__DWARF,__apple_objc,regular,debug
Lobjc_begin:
	.long	1212240712                      ; Header Magic
	.short	1                               ; Header Version
	.short	0                               ; Header Hash Function
	.long	1                               ; Header Bucket Count
	.long	0                               ; Header Hash Count
	.long	12                              ; Header Data Length
	.long	0                               ; HeaderData Die Offset Base
	.long	1                               ; HeaderData Atom Count
	.short	1                               ; DW_ATOM_die_offset
	.short	6                               ; DW_FORM_data4
	.long	-1                              ; Bucket 0
	.section	__DWARF,__apple_namespac,regular,debug
Lnamespac_begin:
	.long	1212240712                      ; Header Magic
	.short	1                               ; Header Version
	.short	0                               ; Header Hash Function
	.long	1                               ; Header Bucket Count
	.long	0                               ; Header Hash Count
	.long	12                              ; Header Data Length
	.long	0                               ; HeaderData Die Offset Base
	.long	1                               ; HeaderData Atom Count
	.short	1                               ; DW_ATOM_die_offset
	.short	6                               ; DW_FORM_data4
	.long	-1                              ; Bucket 0
	.section	__DWARF,__apple_types,regular,debug
Ltypes_begin:
	.long	1212240712                      ; Header Magic
	.short	1                               ; Header Version
	.short	0                               ; Header Hash Function
	.long	3                               ; Header Bucket Count
	.long	3                               ; Header Hash Count
	.long	20                              ; Header Data Length
	.long	0                               ; HeaderData Die Offset Base
	.long	3                               ; HeaderData Atom Count
	.short	1                               ; DW_ATOM_die_offset
	.short	6                               ; DW_FORM_data4
	.short	3                               ; DW_ATOM_die_tag
	.short	5                               ; DW_FORM_data2
	.short	4                               ; DW_ATOM_type_flags
	.short	11                              ; DW_FORM_data1
	.long	-1                              ; Bucket 0
	.long	-1                              ; Bucket 1
	.long	0                               ; Bucket 2
	.long	193495088                       ; Hash in Bucket 2
	.long	2090147939                      ; Hash in Bucket 2
	.long	-594775205                      ; Hash in Bucket 2
Lset125 = Ltypes2-Ltypes_begin          ; Offset in Bucket 2
	.long	Lset125
Lset126 = Ltypes0-Ltypes_begin          ; Offset in Bucket 2
	.long	Lset126
Lset127 = Ltypes1-Ltypes_begin          ; Offset in Bucket 2
	.long	Lset127
Ltypes2:
	.long	141                             ; int
	.long	1                               ; Num DIEs
	.long	178
	.short	36
	.byte	0
	.long	0
Ltypes0:
	.long	106                             ; char
	.long	1                               ; Num DIEs
	.long	75
	.short	36
	.byte	0
	.long	0
Ltypes1:
	.long	111                             ; __ARRAY_SIZE_TYPE__
	.long	1                               ; Num DIEs
	.long	82
	.short	36
	.byte	0
	.long	0
.subsections_via_symbols
	.section	__DWARF,__debug_line,regular,debug
Lsection_line:
Lline_table_start0:
