; overlay jouriku, runs at $7E:9600
.p816
.smart -
.include "kvm.inc"
.include "ram.inc"
.include "root_syms.inc"

.segment "CODE"

  jmp JOURIKU_F_9603
; calls 1
JOURIKU_F_9603:
  k_func 0
  k_call JOURIKU_F_97BC
  k_return
JOURIKU_F_960C:
  k_func 0
  k_ldlba $F28C
  k_ldri 1
  k_eq
  k_jumpf JOURIKU_L_961D
  k_ldli 11
  k_jump JOURIKU_L_961E
JOURIKU_L_961D:
  k_ldli 5
JOURIKU_L_961E:
  k_return
; sys: color_math, window_off, anim_control | vars: g_fleets | calls 9
JOURIKU_F_961F:
  k_func 13
  k_leal -5
  k_pushl
  k_pushi 0
  k_callx RL_8502, 4
  k_stln -13
  k_ldln -13
  k_ldri 2
  k_ult
  k_jumpf JOURIKU_L_9642
  k_call RF_5C91
  k_pushiw JOURIKU_D_A42A
  k_callx RF_4B44, 2
  k_ldli 0
  k_return
JOURIKU_L_9642:
  k_call JOURIKU_F_960C
  k_stln -11
  k_pushi 14
  k_pushib 18
  k_pushn -11
  k_pushi 7
  k_callx RF_4D41, 8
  k_pushi 14
  k_pushib 18
  k_pushn -11
  k_pushi 7
  k_callx RF_5FFB, 8
  k_stln -9
  k_ldln -11
  k_inc
  k_pushl
  k_pushi 9
  k_pushi 0
  k_callx RF_6C1E, 6
  k_stln -7
  k_pushiw $00E0
  k_pushi 0
  k_pushib 48
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_pushib 39
  k_callx syscall, 2  ; sys 39 window_off
  k_pushiw $00FF
  k_pushi 3
  k_pushib 56
  k_callx syscall, 6  ; sys 56 anim_control
  k_call RF_4D8B
  k_ldln -9
  k_jumpf JOURIKU_L_969D
  k_ldlba g_fleets+8
  k_pushl
  k_ldlba g_fleets+3
  k_pushl
  k_ldlba g_fleets+2
  k_pushl
  k_callx RF_55F4, 6
JOURIKU_L_969D:
  k_ldln -7
  k_return
; sys: memset_long, sprites_hide | calls 3
JOURIKU_F_96A0:
  k_func 60
  k_pushib 58
  k_pushi 0
  k_leal -58
  k_pushl
  k_pushib 126
  k_pushib 36
  k_callx syscall, 10  ; sys 36 memset_long
  k_call RF_5F56
  k_pushi 4
  k_pushib 18
  k_pushib 58
  k_callx syscall, 6  ; sys 58 sprites_hide
  k_leal -58
  k_pushl
  k_callx RF_7B51, 2
  k_call RF_5F56
  k_ldlba $EA8E
  k_ldri 5
  k_udiv
  k_pushl
  k_callx RF_5BBB, 2
  k_ldli 1
  k_return
; calls 1
JOURIKU_F_96D7:
  k_func 4
  k_ldli 0
  k_stl -4
JOURIKU_L_96DE:
  k_pushi 2
  k_pushi 2
  k_pushiw JOURIKU_D_A441
  k_pushi 2
  k_pushi 0
  k_callx RF_47E1, 10
  k_stl -2
  k_ldl -2
  k_ldriw $00FF
  k_ne
  k_jumpf JOURIKU_L_96FB
  k_ldl -2
  k_shl1
  k_ldriw JOURIKU_D_A445
  k_add
  k_deref
  k_callptr
  k_stl -4
JOURIKU_L_96FB:
  k_ldl -4
  k_ldri 1
  k_eq
  k_jumpt JOURIKU_L_9709
  k_ldl -2
  k_ldriw $00FF
  k_eq
  k_jumpf JOURIKU_L_96DE
JOURIKU_L_9709:
  k_ldl -4
  k_return
; calls 1
JOURIKU_F_970B:
  k_func 13
  k_ldli 0
  k_stln -11
  k_leal -5
  k_pushl
  k_pushi 0
  k_callx RL_8502, 4
  k_stln -7
  k_ldli 0
  k_jump JOURIKU_L_973D
JOURIKU_L_9722:
  k_leal -5
  k_pushl
  k_ldln -9
  k_popr
  k_add
  k_derefb
  k_ldri 7
  k_mul
  k_ldriw $EB96
  k_add
  k_deref
  k_ldri 5
  k_lt
  k_jumpf JOURIKU_L_973A
  k_ldli 1
  k_stln -11
JOURIKU_L_973A:
  k_ldln -9
  k_inc
JOURIKU_L_973D:
  k_stln -9
  k_ldln -9
  k_ldrn -7
  k_ult
  k_jumpt JOURIKU_L_9722
  k_ldln -11
  k_return
; vars: g_fleets | calls 6
JOURIKU_F_974A:
  k_func 2
  k_call RF_5C91
  k_ldliw g_fleets
  k_stl -2
  k_call JOURIKU_F_970B
  k_jumpf JOURIKU_L_9764
  k_pushi 1
  k_pushiw JOURIKU_D_A454
  k_callx text_print, 4
JOURIKU_L_9764:
  k_pushi 1
  k_pushiw JOURIKU_D_A46F
  k_callx text_print, 4
  k_call RF_3CFF
  k_jumpf JOURIKU_L_9793
  k_pushi 0
  k_pushi 0
  k_callx RF_5C5A, 4
  k_pushiw JOURIKU_D_A474
  k_callx RF_4B44, 2
  k_pushiw $00CF
  k_ldl -2
  k_addli 15
  k_popr
  k_pushl
  k_derefb
  k_and
  k_popstoreb
  k_pushi 1
  k_ldl -2
  k_addli 15
  k_popr
  k_pushl
  k_derefb
  k_or
  k_popstoreb
  k_ldli 1
  k_return
JOURIKU_L_9793:
  k_ldli 0
  k_return
; vars: g_fleets | calls 3
JOURIKU_F_9795:
  k_func 2
  k_call RF_5C91
  k_ldliw g_fleets
  k_stl -2
  k_pushi 1
  k_pushiw JOURIKU_D_A487
  k_callx text_print, 4
  k_call RF_3CFF
  k_jumpf JOURIKU_L_97BA
  k_pushib 64
  k_ldl -2
  k_addli 15
  k_popr
  k_pushl
  k_derefb
  k_or
  k_popstoreb
  k_ldli 1
  k_return
JOURIKU_L_97BA:
  k_ldli 0
  k_return
; sys: wait_frames, sprites_hide | vars: g_fleets | calls 6
JOURIKU_F_97BC:
  k_func 4
  k_call RF_5F1C
  k_call RF_5F0F
JOURIKU_L_97C7:
  k_pushi 3
  k_pushi 5
  k_pushiw JOURIKU_D_A4AB
  k_pushi 2
  k_pushi 5
  k_callx RF_47E1, 10
  k_stl -2
  k_ldl -2
  k_ldriw $00FF
  k_eq
  k_jumpt JOURIKU_L_97E6
  k_ldl -2
  k_shl1
  k_ldriw JOURIKU_D_A4B5
  k_add
  k_deref
  k_callptr
  k_jumpf JOURIKU_L_97C7
JOURIKU_L_97E6:
  k_call RF_5FDB
  k_ldlba g_fleets+15
  k_ldrib 32
  k_and
  k_jumpt JOURIKU_L_982C
  k_ldlba g_fleets+3
  k_ldri 7
  k_ult
  k_jumpf JOURIKU_L_97FE
  k_ldli 2
  k_jump JOURIKU_L_97FF
JOURIKU_L_97FE:
  k_ldli 1
JOURIKU_L_97FF:
  k_stlba $F28C
  k_ldlba $F28C
  k_ldri 1
  k_eq
  k_jumpf JOURIKU_L_980E
  k_ldli 7
  k_jump JOURIKU_L_9811
JOURIKU_L_980E:
  k_ldliw $01F7
JOURIKU_L_9811:
  k_pushl
  k_pushi 0
  k_callx bg_scroll_all, 4
  k_pushi 1
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_pushi 4
  k_pushib 18
  k_pushib 58
  k_callx syscall, 6  ; sys 58 sprites_hide
  k_pushi 0
  k_callx RF_57CD, 2
JOURIKU_L_982C:
  k_return
; vars: g_ships | calls 3
JOURIKU_F_982D:
  k_func 2
  k_ldli 0
  k_stl -2
  k_pusharg 11
  k_callx RF_43F6, 2
  k_pushl
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw g_ships
  k_add
  k_derefb
  k_popr
  k_lt
  k_jumpf JOURIKU_L_9849
  k_ldli 1
  k_stl -2
JOURIKU_L_9849:
  k_pusharg 11
  k_callx RF_4439, 2
  k_pushl
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw $EB93
  k_add
  k_derefb
  k_popr
  k_lt
  k_jumpf JOURIKU_L_985E
  k_ldli 1
  k_stl -2
JOURIKU_L_985E:
  k_pusharg 11
  k_callx RF_44AA, 2
  k_pushl
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw $EB94
  k_add
  k_derefb
  k_popr
  k_lt
  k_jumpf JOURIKU_L_9873
  k_ldli 1
  k_stl -2
JOURIKU_L_9873:
  k_ldl -2
  k_return
; vars: g_ships | calls 1
JOURIKU_F_9875:
  k_func 0
  k_ldlarg 13
  k_ldri 5
  k_mul
  k_pushl
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw g_ships
  k_add
  k_popr
  k_pushl
  k_derefb
  k_add
  k_popstoreb
  k_pusharg 11
  k_callx RF_43F6, 2
  k_pushl
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw g_ships
  k_add
  k_derefb
  k_popr
  k_ugt
  k_jumpf JOURIKU_L_98AB
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw g_ships
  k_add
  k_pushl
  k_pusharg 11
  k_callx RF_43F6, 2
  k_popstoreb
JOURIKU_L_98AB:
  k_return
; calls 1
JOURIKU_F_98AC:
  k_func 0
  k_ldlarg 13
  k_ldri 5
  k_mul
  k_pushl
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw $EB93
  k_add
  k_popr
  k_pushl
  k_derefb
  k_add
  k_popstoreb
  k_pusharg 11
  k_callx RF_4439, 2
  k_pushl
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw $EB93
  k_add
  k_derefb
  k_popr
  k_ugt
  k_jumpf JOURIKU_L_98E2
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw $EB93
  k_add
  k_pushl
  k_pusharg 11
  k_callx RF_4439, 2
  k_popstoreb
JOURIKU_L_98E2:
  k_return
; calls 1
JOURIKU_F_98E3:
  k_func 0
  k_ldlarg 13
  k_ldri 5
  k_mul
  k_pushl
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw $EB94
  k_add
  k_popr
  k_pushl
  k_derefb
  k_add
  k_popstoreb
  k_pusharg 11
  k_callx RF_44AA, 2
  k_pushl
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw $EB94
  k_add
  k_derefb
  k_popr
  k_ugt
  k_jumpf JOURIKU_L_9919
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw $EB94
  k_add
  k_pushl
  k_pusharg 11
  k_callx RF_44AA, 2
  k_popstoreb
JOURIKU_L_9919:
  k_return
; vars: g_cargo
JOURIKU_F_991A:
  k_func 4
  k_ldli 0
  k_jump JOURIKU_L_9956
JOURIKU_L_9923:
  k_ldlarg 13
  k_ldr -2
  k_add
  k_derefb
  k_ldrib 24
  k_mul
  k_ldriw g_cargo
  k_add
  k_stl -4
  k_ldl -4
  k_addlib 20
  k_deref
  k_ldrarg 15
  k_lt
  k_jumpf JOURIKU_L_9949
  k_ldl -4
  k_addlib 20
  k_deref
  k_swap
  k_ldlarg 15
  k_sub
  k_stlarg 15
  k_ldl -4
  k_addlib 20
  k_pushl
  k_ldli 0
  k_popstore
  k_jump JOURIKU_L_9954
JOURIKU_L_9949:
  k_pusharg 15
  k_ldl -4
  k_addlib 20
  k_popr
  k_pushl
  k_deref
  k_sub
  k_popstore
  k_ldli 0
  k_stlarg 15
JOURIKU_L_9954:
  k_ldl -2
  k_inc
JOURIKU_L_9956:
  k_stl -2
  k_ldl -2
  k_ldrarg 11
  k_ult
  k_jumpf JOURIKU_L_9961
  k_ldlarg 15
  k_jumpt JOURIKU_L_9923
JOURIKU_L_9961:
  k_return
; vars: g_ships
JOURIKU_F_9962:
  k_func 0
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw g_ships
  k_add
  k_derefb
  k_return
JOURIKU_F_9970:
  k_func 0
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw $EB93
  k_add
  k_derefb
  k_return
JOURIKU_F_997E:
  k_func 0
  k_ldlarg 11
  k_ldri 7
  k_mul
  k_ldriw $EB94
  k_add
  k_derefb
  k_return
; calls 1
JOURIKU_F_998C:
  k_func 0
  k_pusharg 11
  k_callx RF_43F6, 2
  k_return
; calls 1
JOURIKU_F_9997:
  k_func 0
  k_pusharg 11
  k_callx RF_4439, 2
  k_return
; calls 1
JOURIKU_F_99A2:
  k_func 0
  k_pusharg 11
  k_callx RF_44AA, 2
  k_return
; sys: oam_hide_all, sprite_commit | calls 2
JOURIKU_F_99AD:
  k_func 16
  k_ldliw $00E1
  k_stlbf -15
  k_ldli 3
  k_stlbf -14
  k_ldlarg 17
  k_jumpf JOURIKU_L_99C4
  k_ldlarg 17
  k_jump JOURIKU_L_99C5
JOURIKU_L_99C4:
  k_ldli 1
JOURIKU_L_99C5:
  k_pushl
  k_ldla $F300
  k_ldrarg 13
  k_sub
  k_popr
  k_sdiv
  k_inc
  k_stl -8
  k_ldli 0
  k_stl -10
  k_ldlarg 11
  k_ldrn 21
  k_sdiv
  k_stl -12
  k_pushi 8
  k_callx syscall, 2  ; sys 8 oam_hide_all
JOURIKU_L_99DB:
  k_ldla $F302
  k_dec
  k_ldri 3
  k_shl
  k_pushl
  k_ldlba $F28C
  k_shl1
  k_ldriw RD_8EC0
  k_add
  k_deref
  k_popr
  k_add
  k_stlbf -16
  k_ldla $F300
  k_inc
  k_ldri 3
  k_shl
  k_stlbf -13
  k_pushi 0
  k_pushiw $30E4
  k_ldlbf -16
  k_pushl
  k_ldlbf -13
  k_pushl
  k_pushi 0
  k_pushib 19
  k_callx syscall, 12  ; sys 19 sprite_commit
  k_ldln 19
  k_jumpf JOURIKU_L_9A16
  k_ldln 19
  k_jump JOURIKU_L_9A17
JOURIKU_L_9A16:
  k_ldli 1
JOURIKU_L_9A17:
  k_pushl
  k_ldla $F302
  k_ldrarg 15
  k_sub
  k_popr
  k_sdiv
  k_pushl
  k_ldlarg 17
  k_jumpf JOURIKU_L_9A28
  k_ldlarg 17
  k_jump JOURIKU_L_9A29
JOURIKU_L_9A28:
  k_ldli 1
JOURIKU_L_9A29:
  k_pushl
  k_ldla $F300
  k_ldrarg 13
  k_sub
  k_popr
  k_sdiv
  k_ldrn 21
  k_mul
  k_popr
  k_add
  k_stl -2
  k_pushi 12
  k_push -10
  k_callx pad_wait_change, 4
  k_pushi 0
  k_callx pad_buttons, 2
  k_stl -10
  k_switchn 6
    .word $8000, JOURIKU_L_9A7D
    .word $0080, JOURIKU_L_9A60
    .word $0100, JOURIKU_L_9B06
    .word $0200, JOURIKU_L_9ADB
    .word $0400, JOURIKU_L_9AAD
    .word $0800, JOURIKU_L_9A8D
    .word JOURIKU_L_99DB
JOURIKU_L_9A60:
  k_pushi 0
  k_pushiw $30E4
  k_ldlbf -16
  k_pushl
  k_ldlbf -13
  k_pushl
  k_pushi 0
  k_pushib 19
  k_callx syscall, 12  ; sys 19 sprite_commit
JOURIKU_L_9A73:
  k_pushi 0
  k_callx pad_buttons, 2
  k_jumpt JOURIKU_L_9A73
  k_ldl -2
  k_return
JOURIKU_L_9A7D:
  k_pushi 8
  k_callx syscall, 2  ; sys 8 oam_hide_all
JOURIKU_L_9A82:
  k_pushi 0
  k_callx pad_buttons, 2
  k_jumpt JOURIKU_L_9A82
  k_ldlib -1
  k_return
JOURIKU_L_9A8D:
  k_ldla $F302
  k_ldrarg 15
  k_gt
  k_jumpf JOURIKU_L_9AA2
  k_ldln 19
  k_swap
  k_ldla $F302
  k_sub
JOURIKU_L_9A9C:
  k_stla $F302
  k_jump JOURIKU_L_99DB
JOURIKU_L_9AA2:
  k_ldln 21
  k_dec
  k_ldrn 19
  k_mul
  k_ldrarg 15
JOURIKU_L_9AA9:
  k_add
  k_jump JOURIKU_L_9A9C
JOURIKU_L_9AAD:
  k_ldln 19
  k_jumpf JOURIKU_L_9AB7
  k_ldln 19
  k_jump JOURIKU_L_9AB8
JOURIKU_L_9AB7:
  k_ldli 1
JOURIKU_L_9AB8:
  k_pushl
  k_ldla $F302
  k_ldrarg 15
  k_sub
  k_popr
  k_sdiv
  k_inc
  k_ldrn 21
  k_lt
  k_jumpf JOURIKU_L_9AD7
  k_ldl -2
  k_inc
  k_ldrarg 11
  k_ule
  k_jumpf JOURIKU_L_9AD7
  k_ldln 19
  k_swap
  k_ldla $F302
  k_jump JOURIKU_L_9AA9
JOURIKU_L_9AD7:
  k_ldlarg 15
  k_jump JOURIKU_L_9A9C
JOURIKU_L_9ADB:
  k_ldl -8
  k_ldri 1
  k_gt
  k_jumpf JOURIKU_L_9AF0
  k_ldl -8
  k_dec
  k_stl -8
  k_ldlarg 17
  k_swap
  k_ldla $F300
  k_sub
JOURIKU_L_9AEA:
  k_stla $F300
  k_jump JOURIKU_L_99DB
JOURIKU_L_9AF0:
  k_ldl -12
  k_stl -8
  k_ldl -8
  k_dec
  k_ldrarg 17
  k_mul
  k_ldrarg 13
  k_jump JOURIKU_L_9B02
JOURIKU_L_9AFA:
  k_ldl -8
  k_inc
  k_stl -8
  k_ldlarg 17
  k_swap
  k_ldla $F300
JOURIKU_L_9B02:
  k_add
  k_jump JOURIKU_L_9AEA
JOURIKU_L_9B06:
  k_ldl -8
  k_ldr -12
  k_lt
  k_jumpt JOURIKU_L_9AFA
  k_ldlarg 13
  k_stla $F300
  k_ldli 1
  k_stl -8
  k_jump JOURIKU_L_99DB
  .byte $CF
; calls 3
JOURIKU_F_9B16:
  k_func 0
  k_pushiw $2000
  k_pushi 6
  k_pushib 16
  k_ldlba $F28C
  k_ldri 1
  k_eq
  k_jumpf JOURIKU_L_9B2D
  k_ldli 3
  k_jump JOURIKU_L_9B2F
JOURIKU_L_9B2D:
  k_ldlib 19
JOURIKU_L_9B2F:
  k_inc
  k_pushl
  k_pushi 8
  k_pushi 3
  k_callx RF_604A, 12
  k_ldlba $F28C
  k_ldri 1
  k_eq
  k_jumpf JOURIKU_L_9B43
  k_ldli 3
  k_jump JOURIKU_L_9B45
JOURIKU_L_9B43:
  k_ldlib 19
JOURIKU_L_9B45:
  k_inc
  k_pushl
  k_pushi 8
  k_callx text_locate, 4
  k_pushi 1
  k_pushiw JOURIKU_D_A4DE
  k_callx text_print, 4
  k_return
; sys: oam_hide_all | calls 3
JOURIKU_F_9B55:
  k_func 0
  k_pushi 8
  k_callx syscall, 2  ; sys 8 oam_hide_all
  k_call JOURIKU_F_9B16
  k_pushi 1
  k_pushiw JOURIKU_D_A4E5
  k_callx text_print, 4
  k_call RF_3CFF
  k_return
; vars: g_ships | calls 4
JOURIKU_F_9B6E:
  k_func 4
  k_ldlarg 13
  k_ldri 7
  k_mul
  k_ldriw g_ships
  k_add
  k_derefb
  k_stl -2
  k_pusharg 13
  k_callx RF_43F6, 2
  k_stl -4
  k_pusharg 11
  k_pushi 9
  k_callx text_locate, 4
  k_ldl -2
  k_ldr -4
  k_ult
  k_jumpf JOURIKU_L_9B9A
  k_push -4
  k_push -2
  k_pushiw JOURIKU_D_A4F0
  k_callx text_printf_mode1, 6
  k_jump JOURIKU_L_9BA2
JOURIKU_L_9B9A:
  k_pushi 1
  k_pushiw JOURIKU_D_A4F8
  k_callx text_print, 4
JOURIKU_L_9BA2:
  k_return
; calls 4
JOURIKU_F_9BA3:
  k_func 4
  k_ldlarg 13
  k_ldri 7
  k_mul
  k_ldriw $EB93
  k_add
  k_derefb
  k_stl -2
  k_pusharg 13
  k_callx RF_4439, 2
  k_stl -4
  k_pusharg 11
  k_pushib 16
  k_callx text_locate, 4
  k_ldl -2
  k_ldr -4
  k_ult
  k_jumpf JOURIKU_L_9BD0
  k_push -4
  k_push -2
  k_pushiw JOURIKU_D_A500
  k_callx text_printf_mode1, 6
  k_jump JOURIKU_L_9BD8
JOURIKU_L_9BD0:
  k_pushi 1
  k_pushiw JOURIKU_D_A508
  k_callx text_print, 4
JOURIKU_L_9BD8:
  k_return
; calls 4
JOURIKU_F_9BD9:
  k_func 4
  k_ldlarg 13
  k_ldri 7
  k_mul
  k_ldriw $EB94
  k_add
  k_derefb
  k_stl -2
  k_pusharg 13
  k_callx RF_44AA, 2
  k_stl -4
  k_pusharg 11
  k_pushib 23
  k_callx text_locate, 4
  k_ldl -2
  k_ldr -4
  k_ult
  k_jumpf JOURIKU_L_9C06
  k_push -4
  k_push -2
  k_pushiw JOURIKU_D_A510
  k_callx text_printf_mode1, 6
  k_jump JOURIKU_L_9C0E
JOURIKU_L_9C06:
  k_pushi 1
  k_pushiw JOURIKU_D_A518
  k_callx text_print, 4
JOURIKU_L_9C0E:
  k_return
; calls 4
JOURIKU_F_9C0F:
  k_func 0
  k_pushi 1
  k_pushiw JOURIKU_D_A520
  k_callx text_print, 4
  k_pusharg 13
  k_pusharg 11
  k_callx JOURIKU_F_9B6E, 4
  k_pusharg 13
  k_pusharg 11
  k_callx JOURIKU_F_9BA3, 4
  k_pusharg 13
  k_pusharg 11
  k_callx JOURIKU_F_9BD9, 4
  k_return
; calls 2
JOURIKU_F_9C2F:
  k_func 0
  k_ldlarg 11
  k_addli 13
  k_pushl
  k_pushib 20
  k_callx text_locate, 4
  k_pusharg 13
  k_pushiw JOURIKU_D_A52A
  k_callx text_printf_mode1, 4
  k_return
; calls 5
JOURIKU_F_9C46:
  k_func 0
  k_pushi 0
  k_pushiw JOURIKU_D_A531
  k_callx text_print, 4
  k_pushi 0
  k_pushi 0
  k_pushib 17
  k_pushib 30
  k_pusharg 11
  k_pushi 1
  k_callx RF_4F65, 12
  k_ldlarg 11
  k_inc
  k_pushl
  k_pushi 3
  k_callx text_locate, 4
  k_pushi 0
  k_pushiw JOURIKU_D_A538
  k_callx text_print, 4
  k_ldlarg 11
  k_inc
  k_pushl
  k_pushi 10
  k_callx text_locate, 4
  k_pushi 0
  k_pushiw JOURIKU_D_A53D
  k_callx text_print, 4
  k_ldlarg 11
  k_inc
  k_pushl
  k_pushib 17
  k_callx text_locate, 4
  k_pushi 0
  k_pushiw JOURIKU_D_A542
  k_callx text_print, 4
  k_ldlarg 11
  k_inc
  k_pushl
  k_pushib 23
  k_callx text_locate, 4
  k_pushi 0
  k_pushiw JOURIKU_D_A547
  k_callx text_print, 4
  k_pushi 2
  k_ldlarg 11
  k_addli 14
  k_pushl
  k_pushib 18
  k_callx RF_4B2A, 6
  k_pusharg 13
  k_ldlarg 11
  k_inc
  k_pushl
  k_callx JOURIKU_F_9C2F, 4
  k_ldlarg 11
  k_addli 14
  k_pushl
  k_pushib 24
  k_callx text_locate, 4
  k_pushi 1
  k_pushiw JOURIKU_D_A54E
  k_callx text_print, 4
  k_return
; calls 11
JOURIKU_F_9CC5:
  k_func 18
  k_ldli 1
  k_stl -18
  k_ldli 9
  k_stla $F300
  k_ldlarg 11
  k_addli 2
  k_stla $F302
  k_ldlarg 15
  k_ldri 3
  k_mul
  k_stl -14
JOURIKU_L_9CD9:
  k_ldl -10
  k_ldrib -1
  k_ne
  k_jumpt JOURIKU_L_9CE4
  k_call JOURIKU_F_9B55
  k_return
JOURIKU_L_9CE4:
  k_ldli 1
  k_stl -16
  k_ldli 0
  k_jump JOURIKU_L_9CFD
JOURIKU_L_9CEA:
  k_ldlarg 13
  k_ldr -2
  k_add
  k_derefb
  k_pushl
  k_callx JOURIKU_F_982D, 2
  k_jumpf JOURIKU_L_9CFB
  k_ldli 0
  k_stl -16
  k_jump JOURIKU_L_9D04
JOURIKU_L_9CFB:
  k_ldl -2
  k_inc
JOURIKU_L_9CFD:
  k_stl -2
  k_ldl -2
  k_ldrarg 15
  k_ult
  k_jumpt JOURIKU_L_9CEA
JOURIKU_L_9D04:
  k_ldl -16
  k_jumpf JOURIKU_L_9D0C
  k_call JOURIKU_F_9B55
  k_return
JOURIKU_L_9D0C:
  k_ldl -18
  k_jumpf JOURIKU_L_9D18
  k_call RF_5C91
  k_ldli 0
  k_stl -18
  k_jump JOURIKU_L_9D1B
JOURIKU_L_9D18:
  k_call JOURIKU_F_9B16
JOURIKU_L_9D1B:
  k_pushi 1
  k_pushiw JOURIKU_D_A567
  k_callx text_print, 4
  k_pusharg 15
  k_pushi 2
  k_pushi 7
  k_ldlarg 11
  k_addli 2
  k_pushl
  k_pushi 9
  k_push -14
  k_callx JOURIKU_F_99AD, 12
  k_stl -10
  k_ldl -10
  k_ldr -14
  k_ult
  k_jumpf JOURIKU_L_9CD9
  k_ldl -10
  k_ldrarg 15
  k_umod
  k_ldrarg 13
  k_add
  k_derefb
  k_stl -4
  k_ldl -10
  k_ldrarg 15
  k_udiv
  k_stl -6
  k_push -4
  k_callx JOURIKU_F_982D, 2
  k_jumpt JOURIKU_L_9D56
  k_call JOURIKU_F_9B16
  k_pushiw JOURIKU_D_A57E
  k_callx RF_4B44, 2
  k_jump JOURIKU_L_9CD9
JOURIKU_L_9D56:
  k_push -4
  k_ldl -6
  k_shl1
  k_ldriw JOURIKU_D_A55B
  k_add
  k_deref
  k_callptrn 2
  k_pushl
  k_push -4
  k_ldl -6
  k_shl1
  k_ldriw JOURIKU_D_A561
  k_add
  k_deref
  k_callptrn 2
  k_popr
  k_gt
  k_jumpf JOURIKU_L_9CD9
  k_push -4
  k_ldl -6
  k_shl1
  k_ldriw JOURIKU_D_A55B
  k_add
  k_deref
  k_callptrn 2
  k_pushl
  k_push -4
  k_ldl -6
  k_shl1
  k_ldriw JOURIKU_D_A561
  k_add
  k_deref
  k_callptrn 2
  k_popr
  k_sub
  k_ldri 5
  k_sdiv
  k_stl -12
  k_push -4
  k_ldl -6
  k_shl1
  k_ldriw JOURIKU_D_A55B
  k_add
  k_deref
  k_callptrn 2
  k_pushl
  k_push -4
  k_ldl -6
  k_shl1
  k_ldriw JOURIKU_D_A561
  k_add
  k_deref
  k_callptrn 2
  k_popr
  k_sub
  k_ldri 5
  k_smod
  k_jumpf JOURIKU_L_9DAA
  k_ldli 1
  k_jump JOURIKU_L_9DAB
JOURIKU_L_9DAA:
  k_ldli 0
JOURIKU_L_9DAB:
  k_swap
  k_ldl -12
  k_add
  k_stl -12
  k_ldlarg 17
  k_deref
  k_pushl
  k_ldl -12
  k_popr
  k_gt
  k_jumpf JOURIKU_L_9DBB
  k_ldlarg 17
  k_deref
  k_stl -12
JOURIKU_L_9DBB:
  k_call JOURIKU_F_9B16
  k_push -12
  k_pushi 0
  k_pushiw JOURIKU_D_A59D
  k_callx number_prompt, 6
  k_stl -8
  k_ldl -8
  k_ldrib -1
  k_ne
  k_jumpf JOURIKU_L_9CD9
  k_push -8
  k_push -4
  k_ldl -6
  k_shl1
  k_ldriw JOURIKU_D_A555
  k_add
  k_deref
  k_callptrn 4
  k_push -8
  k_pusharg 13
  k_pusharg 15
  k_callx JOURIKU_F_991A, 6
  k_push -8
  k_ldlarg 17
  k_popr
  k_pushl
  k_deref
  k_sub
  k_popstore
  k_ldlarg 17
  k_deref
  k_pushl
  k_pusharg 11
  k_callx JOURIKU_F_9C2F, 4
  k_push -4
  k_ldla $F302
  k_dec
  k_pushl
  k_callx JOURIKU_F_9C0F, 4
  k_ldlarg 17
  k_deref
  k_jumpt JOURIKU_L_9CD9
  k_call JOURIKU_F_9B16
  k_pushiw JOURIKU_D_A5B2
  k_callx RF_4B44, 2
  k_call JOURIKU_F_9B55
  k_return
; vars: g_ships, g_cargo
JOURIKU_F_9E0D:
  k_func 8
  k_ldli 0
  k_jump JOURIKU_L_9E73
JOURIKU_L_9E16:
  k_ldlarg 11
  k_ldr -2
  k_add
  k_derefb
  k_stl -4
  k_ldl -4
  k_ldri 7
  k_mul
  k_ldriw g_ships
  k_add
  k_stl -6
  k_ldl -2
  k_ldri 3
  k_mul
  k_ldrarg 13
  k_add
  k_derefb
  k_pushl
  k_ldl -6
  k_derefb
  k_popr
  k_ne
  k_jumpf JOURIKU_L_9E33
  k_ldli 1
  k_return
JOURIKU_L_9E33:
  k_ldl -2
  k_ldri 3
  k_mul
  k_ldrarg 13
  k_add
  k_inc
  k_derefb
  k_pushl
  k_ldl -6
  k_inc
  k_derefb
  k_popr
  k_ne
  k_jumpf JOURIKU_L_9E45
  k_ldli 1
  k_return
JOURIKU_L_9E45:
  k_ldl -2
  k_ldri 3
  k_mul
  k_ldrarg 13
  k_add
  k_addli 2
  k_derefb
  k_pushl
  k_ldl -6
  k_addli 2
  k_derefb
  k_popr
  k_ne
  k_jumpf JOURIKU_L_9E57
  k_ldli 1
  k_return
JOURIKU_L_9E57:
  k_ldl -4
  k_ldrib 24
  k_mul
  k_ldriw g_cargo
  k_add
  k_stl -8
  k_ldl -8
  k_addlib 20
  k_deref
  k_pushl
  k_ldl -2
  k_shl1
  k_ldrarg 15
  k_add
  k_deref
  k_popr
  k_ne
  k_jumpf JOURIKU_L_9E71
  k_ldli 1
  k_return
JOURIKU_L_9E71:
  k_ldl -2
  k_inc
JOURIKU_L_9E73:
  k_stl -2
  k_ldl -2
  k_ldrarg 17
  k_ult
  k_jumpt JOURIKU_L_9E16
  k_ldli 0
  k_return
JOURIKU_F_9E7C:
  k_func 0
  k_ldlba $F28C
  k_ldri 1
  k_eq
  k_jumpf JOURIKU_L_9E8D
  k_ldli 11
  k_jump JOURIKU_L_9E8E
JOURIKU_L_9E8D:
  k_ldli 2
JOURIKU_L_9E8E:
  k_return
; vars: g_ships, g_cargo | calls 12
JOURIKU_F_9E8F:
  k_func 56
  k_call JOURIKU_F_9E7C
  k_stl -6
  k_pushib 16
  k_pushib 30
  k_push -6
  k_pushi 1
  k_callx RF_5FFB, 8
  k_pusharg 11
  k_push -6
  k_callx JOURIKU_F_9C46, 4
  k_ldl -6
  k_inc
  k_stl -6
  k_ldli 0
  k_stl -2
  k_stl -4
  k_jump JOURIKU_L_9F56
JOURIKU_L_9EB1:
  k_ldl -2
  k_ldri 7
  k_mul
  k_ldriw g_ships
  k_add
  k_stln -52
  k_ldln -52
  k_addli 6
  k_derefb
  k_ldrib 64
  k_and
  k_jumpf JOURIKU_L_9F53
  k_leal -23
  k_pushl
  k_ldl -4
  k_popr
  k_add
  k_pushl
  k_ldl -2
  k_popstoreb
  k_leal -38
  k_pushl
  k_ldl -4
  k_ldri 3
  k_mul
  k_popr
  k_add
  k_pushl
  k_ldln -52
  k_derefb
  k_popstoreb
  k_leal -37
  k_pushl
  k_ldl -4
  k_ldri 3
  k_mul
  k_popr
  k_add
  k_pushl
  k_ldln -52
  k_inc
  k_derefb
  k_popstoreb
  k_leal -36
  k_pushl
  k_ldl -4
  k_ldri 3
  k_mul
  k_popr
  k_add
  k_pushl
  k_ldln -52
  k_addli 2
  k_derefb
  k_popstoreb
  k_ldl -2
  k_ldrib 24
  k_mul
  k_ldriw g_cargo
  k_add
  k_stln -54
  k_leal -48
  k_pushl
  k_ldl -4
  k_shl1
  k_popr
  k_add
  k_pushl
  k_ldln -54
  k_addlib 20
  k_deref
  k_popstore
  k_ldln -52
  k_addli 6
  k_derefb
  k_ldri 15
  k_and
  k_pushl
  k_callx RF_40A5, 2
  k_stln -56
  k_leal -18
  k_pushl
  k_ldl -4
  k_shl1
  k_popr
  k_add
  k_pushl
  k_ldln -56
  k_popstore
  k_ldl -4
  k_shl1
  k_ldr -6
  k_add
  k_addli 2
  k_pushl
  k_pushi 2
  k_callx text_locate, 4
  k_leal -18
  k_pushl
  k_ldl -4
  k_shl1
  k_popr
  k_add
  k_deref
  k_pushl
  k_callx RF_40DE, 2
  k_push -2
  k_ldl -4
  k_shl1
  k_ldr -6
  k_add
  k_inc
  k_pushl
  k_callx JOURIKU_F_9C0F, 4
  k_ldl -4
  k_inc
  k_stl -4
JOURIKU_L_9F53:
  k_ldl -2
  k_inc
  k_stl -2
JOURIKU_L_9F56:
  k_ldl -2
  k_ldri 5
  k_ult
  k_jumpt JOURIKU_L_9EB1
  k_leal 11
  k_pushl
  k_push -4
  k_leal -23
  k_pushl
  k_push -6
  k_callx JOURIKU_F_9CC5, 8
  k_stln -50
  k_ldln -50
  k_jumpf JOURIKU_L_9F84
  k_push -4
  k_leal -48
  k_pushl
  k_leal -38
  k_pushl
  k_leal -23
  k_pushl
  k_callx JOURIKU_F_9E0D, 8
  k_stln -50
JOURIKU_L_9F84:
  k_ldln -50
  k_jumpt JOURIKU_L_A000
  k_ldli 0
  k_jump JOURIKU_L_9FF0
JOURIKU_L_9F8D:
  k_leal -23
  k_pushl
  k_ldl -2
  k_popr
  k_add
  k_derefb
  k_stl -8
  k_ldl -8
  k_ldri 7
  k_mul
  k_ldriw g_ships
  k_add
  k_stln -52
  k_pushn -52
  k_leal -38
  k_pushl
  k_ldl -2
  k_ldri 3
  k_mul
  k_popr
  k_add
  k_derefb
  k_popstoreb
  k_ldln -52
  k_inc
  k_pushl
  k_leal -37
  k_pushl
  k_ldl -2
  k_ldri 3
  k_mul
  k_popr
  k_add
  k_derefb
  k_popstoreb
  k_ldln -52
  k_addli 2
  k_pushl
  k_leal -36
  k_pushl
  k_ldl -2
  k_ldri 3
  k_mul
  k_popr
  k_add
  k_derefb
  k_popstoreb
  k_ldl -8
  k_ldrib 24
  k_mul
  k_ldriw g_cargo
  k_add
  k_stln -54
  k_ldln -54
  k_addlib 20
  k_pushl
  k_leal -48
  k_pushl
  k_ldl -2
  k_shl1
  k_popr
  k_add
  k_deref
  k_popstore
  k_push -8
  k_ldl -2
  k_shl1
  k_ldr -6
  k_add
  k_inc
  k_pushl
  k_callx JOURIKU_F_9C0F, 4
  k_ldl -2
  k_inc
JOURIKU_L_9FF0:
  k_stl -2
  k_ldl -2
  k_ldr -4
  k_ult
  k_jumpt JOURIKU_L_9F8D
  k_call JOURIKU_F_9B16
  k_pushiw JOURIKU_D_A5C6
  k_jump JOURIKU_L_A006
JOURIKU_L_A000:
  k_call JOURIKU_F_9B16
  k_pushiw JOURIKU_D_A5DC
JOURIKU_L_A006:
  k_callx RF_4B44, 2
  k_call RF_5F56
  k_ldln -50
  k_return
; calls 4
JOURIKU_F_A010:
  k_func 6
  k_ldli 1
  k_stl -2
  k_ldli 0
  k_stl -6
  k_ldli 0
  k_jump JOURIKU_L_A044
JOURIKU_L_A01D:
  k_ldl -4
  k_ldri 7
  k_mul
  k_ldriw $EB98
  k_add
  k_derefb
  k_ldrib 64
  k_and
  k_jumpf JOURIKU_L_A042
  k_ldl -4
  k_ldrib 24
  k_mul
  k_ldriw $E9BA
  k_add
  k_deref
  k_swap
  k_ldl -6
  k_add
  k_stl -6
  k_push -4
  k_callx JOURIKU_F_982D, 2
  k_jumpf JOURIKU_L_A042
  k_ldli 0
  k_stl -2
JOURIKU_L_A042:
  k_ldl -4
  k_inc
JOURIKU_L_A044:
  k_stl -4
  k_ldl -4
  k_ldri 5
  k_ult
  k_jumpt JOURIKU_L_A01D
  k_ldl -2
  k_jumpf JOURIKU_L_A05B
  k_call RF_5C91
  k_pushiw JOURIKU_D_A5F1
  k_callx RF_4B44, 2
  k_ldli 0
  k_return
JOURIKU_L_A05B:
  k_ldl -6
  k_jumpt JOURIKU_L_A06B
  k_call RF_5C91
  k_pushiw JOURIKU_D_A609
  k_callx RF_4B44, 2
  k_ldli 0
  k_return
JOURIKU_L_A06B:
  k_push -6
  k_callx JOURIKU_F_9E8F, 2
  k_stl -2
  k_ldl -2
  k_return
; vars: g_zone_attr, g_fleets | calls 8
JOURIKU_F_A073:
  k_func 8
  k_ldlba g_zone_attr+2
  k_ldri 7
  k_and
  k_stl -4
  k_call RF_5C91
  k_ldlba $E447
  k_ldri 5
  k_udiv
  k_ldr -4
  k_ult
  k_jumpt JOURIKU_L_A091
  k_ldl -4
  k_ldri 5
  k_uge
  k_jumpf JOURIKU_L_A099
JOURIKU_L_A091:
  k_pushiw JOURIKU_D_A628
  k_callx RF_4B44, 2
  k_return
JOURIKU_L_A099:
  k_pushiw JOURIKU_D_A644
  k_callx RF_4B44, 2
  k_ldli 0
  k_stl -2
  k_ldli 0
  k_jump JOURIKU_L_A0BA
JOURIKU_L_A0A6:
  k_ldlarg 13
  k_ldr -6
  k_add
  k_derefb
  k_ldrib 24
  k_mul
  k_ldriw $E9B8
  k_add
  k_deref
  k_ldri 10
  k_sdiv
  k_swap
  k_ldl -2
  k_add
  k_stl -2
  k_ldl -6
  k_inc
JOURIKU_L_A0BA:
  k_stl -6
  k_ldl -6
  k_ldrarg 11
  k_ult
  k_jumpt JOURIKU_L_A0A6
  k_call JOURIKU_F_960C
  k_stl -8
  k_pushi 14
  k_pushib 30
  k_push -8
  k_pushi 1
  k_callx RF_5FFB, 8
  k_pushi 14
  k_pushib 30
  k_push -8
  k_pushi 1
  k_callx RF_4D41, 8
  k_push -8
  k_pushi 1
  k_pusharg 13
  k_pusharg 11
  k_callx RF_6995, 8
  k_call RF_4D8B
  k_ldlba g_fleets+8
  k_pushl
  k_ldlba g_fleets+3
  k_pushl
  k_ldlba g_fleets+2
  k_pushl
  k_callx RF_55F4, 6
  k_return
; vars: g_ships, g_zone_attr | calls 10
JOURIKU_F_A0F3:
  k_func 17
  k_ldli 0
  k_stln -15
  k_stln -13
  k_ldli 0
  k_stl -2
  k_stl -6
  k_jump JOURIKU_L_A143
JOURIKU_L_A103:
  k_ldl -2
  k_ldri 7
  k_mul
  k_ldriw g_ships
  k_add
  k_stln -17
  k_ldln -17
  k_addli 6
  k_derefb
  k_ldrib 64
  k_and
  k_jumpf JOURIKU_L_A140
  k_leal -11
  k_pushl
  k_ldl -6
  k_popr
  k_add
  k_pushl
  k_ldl -2
  k_popstoreb
  k_ldl -6
  k_inc
  k_stl -6
  k_push -2
  k_callx RF_40A5, 2
  k_addlib 18
  k_pushl
  k_callx RL_8898, 2
  k_swap
  k_ldln -13
  k_add
  k_stln -13
  k_push -2
  k_callx RF_4565, 2
  k_swap
  k_ldln -15
  k_add
  k_stln -15
JOURIKU_L_A140:
  k_ldl -2
  k_inc
  k_stl -2
JOURIKU_L_A143:
  k_ldl -2
  k_ldri 5
  k_ult
  k_jumpt JOURIKU_L_A103
  k_call RF_5C91
  k_ldln -15
  k_ldrn -13
  k_eq
  k_jumpf JOURIKU_L_A15D
  k_pushiw JOURIKU_D_A65D
  k_callx RF_4B44, 2
  k_ldli 0
  k_return
JOURIKU_L_A15D:
  k_call RF_430C
  k_stl -2
  k_ldl -2
  k_ldriw $00FF
  k_eq
  k_jumpt JOURIKU_L_A17D
  k_ldl -2
  k_ldri 10
  k_mul
  k_ldriw $EAC3
  k_add
  k_derefb
  k_pushl
  k_pushib 100
  k_callx rand, 2
  k_popr
  k_uge
  k_jumpf JOURIKU_L_A184
JOURIKU_L_A17D:
  k_pushi 1
  k_pushiw JOURIKU_D_A689
  k_jump JOURIKU_L_A1A8
JOURIKU_L_A184:
  k_ldlba g_zone_attr+2
  k_ldri 7
  k_and
  k_stl -4
  k_ldl -4
  k_ldri 2
  k_ult
  k_jumpf JOURIKU_L_A197
  k_pushi 1
  k_pushiw JOURIKU_D_A699
  k_jump JOURIKU_L_A1A8
JOURIKU_L_A197:
  k_ldl -4
  k_ldri 5
  k_ult
  k_jumpf JOURIKU_L_A1A4
  k_pushi 1
  k_pushiw JOURIKU_D_A6B8
  k_jump JOURIKU_L_A1A8
JOURIKU_L_A1A4:
  k_pushi 1
  k_pushiw JOURIKU_D_A6CF
JOURIKU_L_A1A8:
  k_callx text_print, 4
  k_pushi 1
  k_pushiw JOURIKU_D_A6ED
  k_callx text_print, 4
  k_call RF_3CFF
  k_jumpf JOURIKU_L_A1C5
  k_leal -11
  k_pushl
  k_push -6
  k_callx JOURIKU_F_A073, 4
  k_ldli 1
  k_return
JOURIKU_L_A1C5:
  k_ldli 0
  k_return
; calls 2
JOURIKU_F_A1C7:
  k_func 10
  k_ldlarg 13
  k_ldrib 18
  k_udiv
  k_stl -2
  k_ldl -2
  k_jumpf JOURIKU_L_A1DD
  k_ldlarg 13
  k_ldri 5
  k_mul
  k_addlib -90
  k_jump JOURIKU_L_A1E5
JOURIKU_L_A1DD:
  k_ldlarg 13
  k_ldri 5
  k_mul
  k_pushl
  k_ldlib 90
  k_popr
  k_sub
JOURIKU_L_A1E5:
  k_stl -6
  k_ldlarg 11
  k_addlib 38
  k_ldrib 72
  k_umod
  k_stl -10
  k_ldl -10
  k_ldrib 36
  k_udiv
  k_stl -4
  k_ldl -4
  k_jumpf JOURIKU_L_A1FD
  k_ldlib 72
  k_ldr -10
  k_sub
  k_jump JOURIKU_L_A1FE
JOURIKU_L_A1FD:
  k_ldl -10
JOURIKU_L_A1FE:
  k_ldri 5
  k_mul
  k_stl -8
  k_call RF_5C3E
  k_push -8
  k_ldl -4
  k_shl1
  k_ldriw JOURIKU_D_A6F9
  k_add
  k_deref
  k_pushl
  k_push -6
  k_ldl -2
  k_shl1
  k_ldriw JOURIKU_D_A6F5
  k_add
  k_deref
  k_pushl
  k_pushiw JOURIKU_D_A705
  k_callx text_printf_mode1, 10
  k_ldli 1
  k_return
; sys: vram_load_tiles | vars: g_fleets, g_princess, g_player_name_ptr, g_king_mission, g_player_items | calls 22
JOURIKU_F_A21F:
  k_func 42
  k_ldliw g_fleets
  k_stln -38
  k_ldlba g_princess
  k_ldri 4
  k_and
  k_jumpf JOURIKU_L_A3EA
  k_ldlba $F167
  k_pushl
  k_ldlba $F165
  k_ldri 3
  k_mul
  k_popr
  k_add
  k_stl -6
  k_ldlba $F168
  k_pushl
  k_ldlba $F166
  k_ldri 3
  k_mul
  k_popr
  k_add
  k_stl -8
  k_ldlba $EF5D
  k_stl -2
  k_ldlba $EF5E
  k_stl -4
  k_ldl -2
  k_ldr -6
  k_eq
  k_jumpf JOURIKU_L_A33B
  k_ldl -4
  k_ldr -8
  k_eq
  k_jumpf JOURIKU_L_A33B
  k_ldlba $EF5F
  k_pushl
  k_ldln -38
  k_addli 2
  k_derefb
  k_popr
  k_eq
  k_jumpf JOURIKU_L_A315
  k_ldlba $EF60
  k_pushl
  k_ldln -38
  k_addli 3
  k_derefb
  k_popr
  k_eq
  k_jumpf JOURIKU_L_A315
  k_pushi 2
  k_callx RF_28CC, 2
  k_pushib 26
  k_callx sound_effect_gated, 2
  k_pushi 0
  k_pushiw JOURIKU_D_A75D
  k_callx text_print, 4
  k_pusha g_player_name_ptr
  k_callx RF_40DE, 2
  k_pushi 0
  k_pushiw JOURIKU_D_A767
  k_callx text_print, 4
  k_ldlba g_king_mission+3
  k_pushl
  k_callx RF_40C3, 2
  k_pushl
  k_callx RF_40DE, 2
  k_pushi 0
  k_pushiw JOURIKU_D_A775
  k_callx text_print, 4
  k_call RF_2F18
  k_pushi 1
  k_callx RF_4F48, 2
  k_call bg_maps_clear_all
  k_call RF_7C5A
  k_pushi 2
  k_pushib 16
  k_ldlba $F164
  k_shl1
  k_shl1
  k_ldriw $0240
  k_mul
  k_addliw $8000
  k_pushl
  k_pushib 72
  k_pushib 119
  k_pushi 11
  k_callx syscall, 12  ; sys 11 vram_load_tiles
  k_call RF_5F56
  k_ldlba $EA8E
  k_ldri 5
  k_udiv
  k_pushl
  k_callx RF_5BBB, 2
  k_pushi 1
  k_callx RF_4F2A, 2
  k_ldlba g_king_mission+3
  k_ldri 15
  k_and
  k_pushl
  k_ldli 1
  k_popr
  k_shl
  k_pushl
  k_ldlba g_king_mission+3
  k_ldri 4
  k_shr
  k_shl1
  k_ldriw g_player_items
  k_add
  k_popr
  k_pushl
  k_deref
  k_or
  k_popstore
  k_ldli 2
  k_swap
  k_ldlba g_princess
  k_or
  k_stlba g_princess
  k_ldli 4
  k_swap
  k_ldlba g_princess
  k_xor
  k_stlba g_princess
  k_jump JOURIKU_L_A3F4
JOURIKU_L_A315:
  k_call RF_5C91
  k_pushi 1
  k_pushiw JOURIKU_D_A777
  k_callx text_print, 4
  k_call RF_472D
  k_call RF_5C91
  k_pushi 0
  k_pushiw JOURIKU_D_A79F
  k_callx text_print, 4
  k_ldla $F18A
  k_dec
  k_stla $F18A
JOURIKU_L_A335:
  k_call RF_472D
  k_jump JOURIKU_L_A3F4
JOURIKU_L_A33B:
  k_leal -30
  k_pushl
  k_callx RF_4221, 2
  k_stl -10
  k_ldl -10
  k_jumpf JOURIKU_L_A357
  k_leal -30
  k_pushl
  k_push -10
  k_callx rand, 2
  k_popr
  k_add
  k_derefb
  k_jump JOURIKU_L_A35A
JOURIKU_L_A357:
  k_ldliw $00FF
JOURIKU_L_A35A:
  k_stln -32
  k_pushi 0
  k_pushn -32
  k_callx RF_5C5A, 4
  k_pushi 1
  k_pushiw JOURIKU_D_A7D4
  k_callx text_print, 4
  k_call RF_472D
  k_ldln -32
  k_ldriw $00FF
  k_ne
  k_jumpf JOURIKU_L_A397
  k_ldln -32
  k_ldri 10
  k_mul
  k_ldriw $EAC3
  k_add
  k_derefb
  k_pushl
  k_pushib 30
  k_callx rand, 2
  k_addlib 70
  k_popr
  k_ule
  k_jumpf JOURIKU_L_A397
  k_push -4
  k_push -2
  k_callx JOURIKU_F_A1C7, 4
  k_call RF_472D
JOURIKU_L_A397:
  k_ldlib 31
  k_ldr -6
  k_sub
  k_stln -42
  k_ldln -42
  k_swap
  k_ldl -6
  k_add
  k_stl -6
  k_ldl -2
  k_ldrn -42
  k_add
  k_stln -40
  k_ldln -40
  k_ldri 0
  k_lt
  k_jumpf JOURIKU_L_A3B8
  k_ldl -2
  k_ldrn -42
  k_add
  k_addlib 71
  k_stln -40
JOURIKU_L_A3B8:
  k_ldln -40
  k_stl -2
  k_call RF_5C3E
  k_ldl -4
  k_ldr -8
  k_sub
  k_pushl
  k_callx RL_892B, 2
  k_pushl
  k_ldl -2
  k_ldr -6
  k_sub
  k_pushl
  k_callx RL_892B, 2
  k_inc
  k_ldri 3
  k_mul
  k_popr
  k_add
  k_ldriw JOURIKU_D_A741
  k_add
  k_derefb
  k_shl1
  k_ldriw JOURIKU_D_A730
  k_add
  k_deref
  k_pushl
  k_pushiw JOURIKU_D_A7FB
  k_callx text_printf_mode1, 4
  k_jump JOURIKU_L_A335
JOURIKU_L_A3EA:
  k_call RF_5C91
  k_pushiw JOURIKU_D_A814
  k_callx RF_4B44, 2
JOURIKU_L_A3F4:
  k_ldli 0
  k_return
; calls 1
JOURIKU_F_A3F6:
  k_func 4
  k_ldli 0
  k_stl -4
JOURIKU_L_A3FD:
  k_pushi 2
  k_pushi 2
  k_pushiw JOURIKU_D_A830
  k_pushi 2
  k_pushi 0
  k_callx RF_47E1, 10
  k_stl -2
  k_ldl -2
  k_ldriw $00FF
  k_ne
  k_jumpf JOURIKU_L_A41A
  k_ldl -2
  k_shl1
  k_ldriw JOURIKU_D_A834
  k_add
  k_deref
  k_callptr
  k_stl -4
JOURIKU_L_A41A:
  k_ldl -4
  k_ldri 1
  k_eq
  k_jumpt JOURIKU_L_A428
  k_ldl -2
  k_ldriw $00FF
  k_eq
  k_jumpf JOURIKU_L_A3FD
JOURIKU_L_A428:
  k_ldl -4
  k_return
JOURIKU_D_A42A:
  .byte "We only have", $0A, "one ship!", $00
JOURIKU_D_A441:
  .word JOURIKU_D_A449, JOURIKU_D_A44E
JOURIKU_D_A445:
  .word JOURIKU_F_961F, JOURIKU_F_96A0
JOURIKU_D_A449:
  .byte "Crew", $00
JOURIKU_D_A44E:
  .byte "Cargo", $00
JOURIKU_D_A454:
  .byte "I've got scant", $0A, "crew here.", $0A, $00
JOURIKU_D_A46F:
  .byte "Sail", $00
JOURIKU_D_A474:
  .byte "All hands on", $0A, "deck!", $00
JOURIKU_D_A487:
  .byte "OK to stand by", $0A, "until further", $0A, "orders", $00
JOURIKU_D_A4AB:
  .word JOURIKU_D_A4BF, JOURIKU_D_A4C4, JOURIKU_D_A4C8, JOURIKU_D_A4D1, JOURIKU_D_A4D8
JOURIKU_D_A4B5:
  .word JOURIKU_F_974A, JOURIKU_F_A010, JOURIKU_F_96D7, JOURIKU_F_A3F6, JOURIKU_F_9795
JOURIKU_D_A4BF:
  .byte "Sail", $00
JOURIKU_D_A4C4:
  .byte "Fix", $00
JOURIKU_D_A4C8:
  .byte "Transfer", $00
JOURIKU_D_A4D1:
  .byte "Search", $00
JOURIKU_D_A4D8:
  .byte "Wait", $00
  .byte $00
JOURIKU_D_A4DE:
  .byte $1B
  .byte "C2", $1B, "R(", $00
JOURIKU_D_A4E5:
  .byte "Is this", $0A, "OK", $00
JOURIKU_D_A4F0:
  .byte "%3d/%3d", $00
JOURIKU_D_A4F8:
  .byte " -OK-  ", $00
JOURIKU_D_A500:
  .byte "%3d/%3d", $00
JOURIKU_D_A508:
  .byte " -OK-  ", $00
JOURIKU_D_A510:
  .byte "%3d/%3d", $00
JOURIKU_D_A518:
  .byte " -OK-  ", $00
JOURIKU_D_A520:
  .byte $1B, $52, $22, $1B
  .byte "E?", $1B, "C0", $00
JOURIKU_D_A52A:
  .byte $1B, "C0%4d", $00
JOURIKU_D_A531:
  .byte $1B
  .byte "R", $22, $1B, "E?", $00
JOURIKU_D_A538:
  .byte "Ship", $00
JOURIKU_D_A53D:
  .byte "Hull", $00
JOURIKU_D_A542:
  .byte "Mast", $00
JOURIKU_D_A547:
  .byte "Rudder", $00
JOURIKU_D_A54E:
  .byte " bales", $00
JOURIKU_D_A555:
  .word JOURIKU_F_9875, JOURIKU_F_98AC, JOURIKU_F_98E3
JOURIKU_D_A55B:
  .word JOURIKU_F_9962, JOURIKU_F_9970, JOURIKU_F_997E
JOURIKU_D_A561:
  .word JOURIKU_F_998C, JOURIKU_F_9997, JOURIKU_F_99A2
JOURIKU_D_A567:
  .byte "Choose repairs", $0A, "(B-end)", $00
JOURIKU_D_A57E:
  .byte "That ship", $0A, "doesn't need", $0A, "repairs", $00
JOURIKU_D_A59D:
  .byte "Use how much", $0A, "lumber", $0A, $00
JOURIKU_D_A5B2:
  .byte "We're out of", $0A, "lumber", $00
JOURIKU_D_A5C6:
  .byte "Repairs are", $0A, "cancelled", $00
JOURIKU_D_A5DC:
  .byte "Repairs are", $0A, "finished", $00
JOURIKU_D_A5F1:
  .byte "There's nothing", $0A, "to mend", $00
JOURIKU_D_A609:
  .byte "There's no", $0A, "lumber for", $0A, "repairs", $00
  .byte $00
JOURIKU_D_A628:
  .byte "Our search was", $0A, "unsuccessful", $00
JOURIKU_D_A644:
  .byte "We found a clear", $0A, "spring!", $00
JOURIKU_D_A65D:
  .byte "There's not", $0A, "enough space to", $0A, "store the water", $00
JOURIKU_D_A689:
  .byte "It's up to you.", $00
JOURIKU_D_A699:
  .byte "We're bound to", $0A, "find something!", $00
JOURIKU_D_A6B8:
  .byte "I have nothing", $0A, "to say.", $00
JOURIKU_D_A6CF:
  .byte "There couldn't", $0A, "be water here.", $00
JOURIKU_D_A6ED:
  .byte $0A, "Search", $00
JOURIKU_D_A6F5:
  .byte $FD, $A6, $FF, $A6
JOURIKU_D_A6F9:
  .byte $01, $A7, $03, $A7, $4E, $00, $53, $00, $45, $00, $57, $00
JOURIKU_D_A705:
  .byte "Looks like the"
  .byte $0A
  .byte "treasure's at"
  .byte $0A
  .byte "%s %d"
  .byte $DF
  .byte " %s %d"
  .byte $DF, $00
JOURIKU_D_A730:
  .byte $49, $A7, $4B, $A7, $4E, $A7, $50, $A7, $53, $A7, $55, $A7, $58, $A7, $5A, $A7
  .byte $07
JOURIKU_D_A741:
  .byte $06, $05, $00, $FF, $04, $01, $02, $03, $4E, $00
  .byte "NE", $00
  .byte $45, $00
  .byte "SE", $00
  .byte $53, $00
  .byte "SW", $00
  .byte $57, $00
  .byte "NW", $00
JOURIKU_D_A75D:
  .byte $0A, "Captain ", $00
JOURIKU_D_A767:
  .byte $0A, $0A, "found the", $0A, $0A, $00
JOURIKU_D_A775:
  .byte $21, $00
JOURIKU_D_A777:
  .byte "This doesn't", $0A, "seem to be the", $0A, "spot, Cap'n", $00
JOURIKU_D_A79F:
  .byte $0A, "We'd better", $0A, "confirm the", $0A, "shape of the", $0A, "coast from sea", $00
JOURIKU_D_A7D4:
  .byte "Let me have a", $0A, "look at the", $0A, "treasure map", $00
JOURIKU_D_A7FB:
  .byte "I reckon it's", $0A, "further %s", $00
JOURIKU_D_A814:
  .byte "There's nothing", $0A, "to be found", $00
JOURIKU_D_A830:
  .word JOURIKU_D_A838, JOURIKU_D_A83E
JOURIKU_D_A834:
  .word JOURIKU_F_A0F3, JOURIKU_F_A21F
JOURIKU_D_A838:
  .byte "Water", $00
JOURIKU_D_A83E:
  .byte "Treasure", $00
  .byte $00
