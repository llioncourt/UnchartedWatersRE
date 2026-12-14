; overlay initop, runs at $7E:9600
.p816
.smart -
.include "kvm.inc"
.include "ram.inc"
.include "root_syms.inc"

.segment "CODE"

  jmp INITOP_F_9603
; calls 1
INITOP_F_9603:
  k_func 0
  k_call INITOP_F_972A
  k_return
; sys: screen_off, apu_upload, screen_on
INITOP_F_960C:
  k_func 0
  k_pushib 34
  k_callx syscall, 2  ; sys 34 screen_off
  k_pushi 13
  k_pushiw $8000
  k_pushib 65
  k_callx syscall, 6  ; sys 65 apu_upload
  k_pushib 35
  k_callx syscall, 2  ; sys 35 screen_on
  k_return
INITOP_F_9628:
  k_func 0
  k_ldli 0
  k_stla $F18C
  k_stla $F18A
  k_stla $F188
  k_ldlib 31
  k_stla $F18E
  k_ldli 0
  k_stlba $F190
  k_return
; sys: memset_long | vars: g_portrait
INITOP_F_9641:
  k_func 0
  k_ldli 0
  k_stlba $F198
  k_stlba $F197
  k_stlba $F196
  k_stlba $F195
  k_stlba $F194
  k_stlba $F193
  k_stlba $F192
  k_pushib 21
  k_pushi 0
  k_pushiw $F199
  k_pushib 126
  k_pushib 36
  k_callx syscall, 10  ; sys 36 memset_long
  k_pushiw $00C4
  k_pushi 0
  k_pushiw $F1AE
  k_pushib 126
  k_pushib 36
  k_callx syscall, 10  ; sys 36 memset_long
  k_ldli 0
  k_stlba $F273
  k_stlba $F272
  k_ldliw $00FF
  k_stlba $F274
  k_ldli 0
  k_stla $F275
  k_ldli 0
  k_stlba $F277
  k_longd $18, $00000000
  k_longw $12, $F278
  k_ldli 3
  k_stla $F286
  k_ldli 0
  k_stla $F288
  k_ldli 0
  k_stla $F28A
  k_ldli 0
  k_stlba $F28C
  k_ldli 0
  k_stlba $F28F
  k_stlba $F28E
  k_stlba $F28D
  k_ldliw $00FF
  k_stlba $F294
  k_stlba $F293
  k_stlba $F292
  k_stlba $F291
  k_stlba $F290
  k_ldlib -1
  k_stla $F297
  k_stla g_portrait
  k_return
; sys: file_seek, file_read | vars: g_fh_sgdata
INITOP_F_96CD:
  k_func 6
  k_ldliw $EF64
  k_stl -2
  k_ldliw $1287
  k_ldriw $1064
  k_sub
  k_inc
  k_stl -4
  k_pushi 0
  k_ldliw $1064
  k_long $26
  k_long $14
  k_pusha g_fh_sgdata
  k_pushib 26
  k_callx syscall, 10  ; sys 26 file_seek
  k_push -4
  k_push -2
  k_pushib 126
  k_pusha g_fh_sgdata
  k_pushib 28
  k_callx syscall, 10  ; sys 28 file_read
  k_return
; sys: oam_hide_all | calls 4
INITOP_F_96FE:
  k_func 0
  k_ldliw $00FF
  k_stlba $EA89
  k_ldli 5
  k_stlba $EA8A
  k_pushi 8
  k_callx syscall, 2  ; sys 8 oam_hide_all
  k_call bg_maps_clear_all
  k_pushi 0
  k_pushi 0
  k_callx bg_scroll_all, 4
  k_pushi 0
  k_pushiw INITOP_D_ADF4
  k_callx text_print, 4
  k_pushi 0
  k_pushi 0
  k_callx text_locate, 4
  k_return
; calls 10
INITOP_F_972A:
  k_func 2
  k_call INITOP_F_960C
  k_call INITOP_F_9628
  k_call INITOP_F_9641
  k_call INITOP_F_96CD
  k_call INITOP_F_AD8D
  k_call INITOP_F_96FE
  k_call INITOP_F_9ECB
  k_call palette_all_black
  k_call bg_maps_clear_all
  k_pushi 0
  k_pushi 0
  k_callx bg_scroll_all, 4
  k_return
; sys: color_math, window_off
INITOP_F_9751:
  k_func 0
  k_pushiw $00E0
  k_pushi 0
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_pushib 39
  k_callx syscall, 2  ; sys 39 window_off
  k_return
; sys: file_seek, file_read | vars: g_fh_fdata
INITOP_F_9768:
  k_func 18
  k_pushi 0
  k_ldlarg 13
  k_long $26
  k_long $14
  k_pusha g_fh_fdata
  k_pushib 26
  k_callx syscall, 10  ; sys 26 file_seek
  k_pushi 15
  k_leal -18
  k_pushl
  k_pushib 126
  k_pusha g_fh_fdata
  k_pushib 28
  k_callx syscall, 10  ; sys 28 file_read
  k_leal -18
  k_stln -3
  k_ldli 0
  k_jump INITOP_L_97BE
INITOP_L_9795:
  k_ldln -3
  k_inc
  k_stln -3
  k_dec
  k_derefb
  k_pushl
  k_ldlarg 11
  k_inc
  k_stlarg 11
  k_dec
  k_derefb
  k_popr
  k_ne
  k_jumpf INITOP_L_97A9
  k_ldli 0
  k_return
INITOP_L_97A9:
  k_ldln -3
  k_derefb
  k_jumpt INITOP_L_97BA
  k_ldlarg 11
  k_derefb
  k_jumpt INITOP_L_97B8
  k_ldli 1
  k_jump INITOP_L_97B9
INITOP_L_97B8:
  k_ldli 0
INITOP_L_97B9:
  k_return
INITOP_L_97BA:
  k_ldlbf -1
  k_inc
INITOP_L_97BE:
  k_stlbf -1
  k_ldlbf -1
  k_ldri 11
  k_lt
  k_jumpt INITOP_L_9795
  k_ldli 1
  k_return
; sys: file_seek, file_read | vars: g_fh_sgdata
INITOP_F_97CB:
  k_func 4
  k_ldliw $DF04
  k_stl -2
  k_ldliw $1062
  k_ldriw $0004
  k_sub
  k_inc
  k_stl -4
  k_pushi 0
  k_ldliw $0004
  k_long $26
  k_long $14
  k_pusha g_fh_sgdata
  k_pushib 26
  k_callx syscall, 10  ; sys 26 file_seek
  k_push -4
  k_push -2
  k_pushib 126
  k_pusha g_fh_sgdata
  k_pushib 28
  k_callx syscall, 10  ; sys 28 file_read
  k_pushi 0
  k_longd $18, $00000000
  k_long $14
  k_pusha g_fh_sgdata
  k_pushib 26
  k_callx syscall, 10  ; sys 26 file_seek
  k_return
; calls 5
INITOP_F_980E:
  k_func 0
  k_pushi 3
  k_callx bg_map_clear, 2
  k_call INITOP_F_9751
  k_pushi 0
  k_pushi 2
  k_pushib 25
  k_pushib 20
  k_pushi 3
  k_pushi 6
  k_callx RF_4F65, 12
  k_pushi 8
  k_pushi 9
  k_callx text_locate, 4
  k_pushi 1
  k_pushiw INITOP_D_ADFC
  k_callx text_print, 4
  k_pushi 11
  k_pushi 9
  k_callx text_locate, 4
  k_pushi 1
  k_pushiw INITOP_D_AE0A
  k_callx text_print, 4
  k_pushib 24
  k_pushi 10
  k_callx text_locate, 4
  k_pushi 1
  k_pushiw INITOP_D_AE15
  k_callx text_print, 4
  k_return
; calls 3
INITOP_F_9853:
  k_func 2
  k_pushib 25
  k_pushi 7
  k_callx text_locate, 4
  k_pushi 1
  k_pusharg 11
  k_callx text_print, 4
  k_pushi 1
  k_pushiw INITOP_D_AE21
  k_callx text_print, 4
  k_call RF_3CFF
  k_stl -2
  k_ldl -2
  k_return
; sys: tilemap_write, wait_frames, oam_hide_all, memset_long | vars: g_player_name_ptr, g_hero_name, g_fh_fdata, g_hero_stats | calls 16
INITOP_F_9873:
  k_func 55
  k_call INITOP_F_97CB
  k_call INITOP_F_9751
  k_pushi 3
  k_callx bg_map_clear, 2
  k_pushi 0
  k_pushi 2
  k_pushib 26
  k_pushib 27
  k_pushi 2
  k_pushi 2
  k_callx RF_4F65, 12
INITOP_L_988F:
  k_pushib 25
  k_pushi 7
  k_callx text_locate, 4
  k_pushi 1
  k_pushiw INITOP_D_AE55
  k_callx text_print, 4
INITOP_L_989E:
  k_pushi 0
  k_leal -34
  k_pushl
  k_pushi 12
  k_callx RF_6557, 6
  k_stlbf -7
  k_ldlbf -7
  k_jumpf INITOP_L_9918
  k_ldli 1
  k_stln -53
INITOP_L_98B4:
  k_ldln -53
  k_ldri 7
  k_mul
  k_ldriw g_player_name_ptr
  k_add
  k_deref
  k_pushl
  k_leal -34
  k_pushl
  k_callx INITOP_F_9768, 4
  k_jumpf INITOP_L_990B
  k_ldlib 30
  k_stlbf -7
  k_pushiw $2000
  k_pushi 2
  k_pushib 24
  k_pushib 25
  k_pushi 3
  k_pushi 3
  k_pushi 5
  k_callx syscall, 14  ; sys 5 tilemap_write
  k_pushib 25
  k_pushi 6
  k_callx text_locate, 4
  k_pushi 1
  k_pushiw INITOP_D_AE68
  k_callx text_print, 4
  k_pushib 60
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_pushi 8
  k_callx syscall, 2  ; sys 8 oam_hide_all
  k_pushiw $2000
  k_pushi 2
  k_pushib 21
  k_pushib 25
  k_pushi 6
  k_pushi 3
  k_pushi 5
  k_callx syscall, 14  ; sys 5 tilemap_write
  k_jump INITOP_L_9918
INITOP_L_990B:
  k_ldln -53
  k_inc
  k_stln -53
  k_ldln -53
  k_ldrib 41
  k_lt
  k_jumpt INITOP_L_98B4
INITOP_L_9918:
  k_ldlbf -7
  k_ldrib 30
  k_eq
  k_jumpt INITOP_L_989E
  k_ldlbf -7
  k_jumpt INITOP_L_9935
  k_pushib 24
  k_pushi 10
  k_callx text_locate, 4
  k_pushiw g_hero_name
  k_callx RF_40DE, 2
INITOP_L_9935:
  k_pushiw INITOP_D_AE7F
  k_callx INITOP_F_9853, 2
  k_jumpf INITOP_L_988F
  k_ldlbf -7
  k_jumpf INITOP_L_994C
  k_leal -34
  k_pushl
  k_jump INITOP_L_994F
INITOP_L_994C:
  k_pushiw INITOP_D_AE88
INITOP_L_994F:
  k_pushiw g_hero_name
  k_callx $8979, 4
  k_ldliw g_hero_name
  k_stla g_player_name_ptr
  k_pushi 3
  k_callx bg_map_clear, 2
  k_call INITOP_F_9751
  k_pushiw $2000
  k_pushib 17
  k_pushi 14
  k_pushi 4
  k_pushi 9
  k_pushi 3
  k_pushi 5
  k_callx syscall, 14  ; sys 5 tilemap_write
  k_pushi 0
  k_pushi 2
  k_pushib 25
  k_pushib 20
  k_pushi 3
  k_pushi 6
  k_callx RF_4F65, 12
  k_pushi 5
  k_pushi 10
  k_callx text_locate, 4
  k_pusha g_player_name_ptr
  k_callx RF_40DE, 2
INITOP_L_998B:
  k_pushiw $2000
  k_pushi 1
  k_pushi 1
  k_pushib 26
  k_pushib 23
  k_pushi 3
  k_pushi 5
  k_callx syscall, 14  ; sys 5 tilemap_write
  k_ldli 0
  k_jump INITOP_L_99EF
INITOP_L_999E:
  k_leal -6
  k_pushl
  k_ldlbf -7
  k_popr
  k_add
  k_pushl
  k_pushib 30
  k_callx rand, 2
  k_addlib 40
  k_popstoreb
  k_ldlbf -7
  k_shl1
  k_addli 6
  k_pushl
  k_pushi 10
  k_callx text_locate, 4
  k_ldlbf -7
  k_shl1
  k_ldriw INITOP_D_AE24
  k_add
  k_deref
  k_pushl
  k_pushiw INITOP_D_AE94
  k_callx text_printf_mode1, 4
  k_ldlbf -7
  k_shl1
  k_addli 6
  k_pushl
  k_pushib 19
  k_callx text_locate, 4
  k_leal -6
  k_pushl
  k_ldlbf -7
  k_popr
  k_add
  k_derefb
  k_pushl
  k_pushiw INITOP_D_AE97
  k_callx text_printf_mode1, 4
  k_ldlbf -7
  k_inc
INITOP_L_99EF:
  k_stlbf -7
  k_ldlbf -7
  k_ldri 5
  k_ult
  k_jumpt INITOP_L_999E
  k_pushib 40
  k_callx rand, 2
  k_inc
  k_ldrib 40
  k_udiv
  k_stlbf -8
  k_pushib 30
  k_callx rand, 2
  k_pushl
  k_ldlbf -8
  k_pushl
  k_pushib 50
  k_callx rand, 2
  k_addlib 20
  k_popr
  k_mul
  k_popr
  k_add
  k_addlib 40
  k_stlbf -1
  k_ldlbf -7
  k_shl1
  k_addli 7
  k_pushl
  k_pushi 10
  k_callx text_locate, 4
  k_ldlbf -1
  k_pushl
  k_pushiw INITOP_D_AE9B
  k_callx text_printf_mode1, 4
  k_pushiw INITOP_D_AEA8
  k_callx INITOP_F_9853, 2
  k_jumpf INITOP_L_998B
  k_pushi 5
  k_pushi 0
  k_leal -19
  k_pushl
  k_pushib 126
  k_pushib 36
  k_callx syscall, 10  ; sys 36 memset_long
  k_pushiw $2000
  k_pushi 1
  k_pushib 18
  k_pushib 26
  k_pushi 7
  k_pushi 3
  k_pushi 5
  k_callx syscall, 14  ; sys 5 tilemap_write
INITOP_L_9A60:
  k_pushiw $2000
  k_pushi 2
  k_pushib 18
  k_pushib 25
  k_pushi 7
  k_pushi 3
  k_pushi 5
  k_callx syscall, 14  ; sys 5 tilemap_write
  k_pushib 22
  k_pushi 9
  k_callx text_locate, 4
  k_pushi 1
  k_pushiw INITOP_D_AEB1
  k_callx text_print, 4
  k_pushib 24
  k_pushi 9
  k_callx text_locate, 4
  k_pushi 1
  k_pushiw INITOP_D_AEBF
  k_callx text_print, 4
  k_ldli 0
  k_jump INITOP_L_9AD1
INITOP_L_9A91:
  k_leal -19
  k_pushl
  k_ldlbf -7
  k_popr
  k_add
  k_derefb
  k_swap
  k_ldlbf -1
  k_add
  k_stlbf -1
  k_leal -19
  k_pushl
  k_ldlbf -7
  k_popr
  k_add
  k_pushl
  k_ldli 0
  k_popstoreb
  k_ldlbf -7
  k_shl1
  k_addli 6
  k_pushl
  k_pushib 19
  k_callx text_locate, 4
  k_leal -6
  k_pushl
  k_ldlbf -7
  k_popr
  k_add
  k_derefb
  k_pushl
  k_pushiw INITOP_D_AECC
  k_callx text_printf_mode1, 4
  k_ldlbf -7
  k_inc
INITOP_L_9AD1:
  k_stlbf -7
  k_ldlbf -7
  k_ldri 5
  k_ult
  k_jumpt INITOP_L_9A91
  k_ldlbf -7
  k_shl1
  k_addli 7
  k_pushl
  k_pushib 19
  k_callx text_locate, 4
  k_ldlbf -1
  k_pushl
  k_pushiw INITOP_D_AED0
  k_callx text_printf_mode1, 4
  k_ldli 0
  k_stln -51
  k_ldli 0
  k_stln -55
  k_ldli 12
  k_stln -53
INITOP_L_9AFC:
  k_pusha g_fh_fdata
  k_pushiw $26CC
  k_pushi 2
  k_pushi 1
  k_ldln -51
  k_shl1
  k_addli 7
  k_ldri 3
  k_shl
  k_addlib -5
  k_pushl
  k_pushib 71
  k_pushi 0
  k_callx RF_3E5A, 14
  k_pushn -53
  k_pushn -55
  k_callx pad_wait_change, 4
  k_ldli 12
  k_stln -53
  k_pushi 0
  k_callx pad_buttons, 2
  k_stln -55
  k_switchn 10
    .word $8000, INITOP_L_9BA9
    .word $0010, INITOP_L_9B60
    .word $0020, INITOP_L_9B60
    .word $0040, INITOP_L_9B60
    .word $0080, INITOP_L_9C0D
    .word $0100, INITOP_L_9BA9
    .word $0200, INITOP_L_9C0D
    .word $0400, INITOP_L_9B9B
    .word $0800, INITOP_L_9B53
    .word $4000, INITOP_L_9B60
    .word INITOP_L_9B60
INITOP_L_9B53:
  k_ldln -51
  k_dec
  k_stln -51
  k_ldri 0
  k_lt
  k_jumpf INITOP_L_9B60
  k_ldli 4
INITOP_L_9B5E:
  k_stln -51
INITOP_L_9B60:
  k_ldlbf -1
  k_jumpt INITOP_L_9AFC
  k_pushi 8
  k_callx syscall, 2  ; sys 8 oam_hide_all
  k_pushiw $2000
  k_pushi 2
  k_pushib 18
  k_pushib 22
  k_pushi 7
  k_pushi 3
  k_pushi 5
  k_callx syscall, 14  ; sys 5 tilemap_write
  k_pushiw $2000
  k_pushi 2
  k_pushib 18
  k_pushib 24
  k_pushi 7
  k_pushi 3
  k_pushi 5
  k_callx syscall, 14  ; sys 5 tilemap_write
  k_pushiw INITOP_D_AEE4
  k_callx INITOP_F_9853, 2
  k_jumpf INITOP_L_9A60
  k_ldliw g_hero_stats
  k_stl -14
  k_ldli 0
  k_jump INITOP_L_9CA1
INITOP_L_9B9B:
  k_ldln -51
  k_inc
  k_stln -51
  k_ldri 4
  k_gt
  k_jumpf INITOP_L_9B60
  k_ldli 0
  k_jump INITOP_L_9B5E
INITOP_L_9BA9:
  k_leal -19
  k_pushl
  k_ldln -51
  k_popr
  k_add
  k_derefb
  k_jumpf INITOP_L_9B60
  k_leal -19
  k_pushl
  k_ldln -51
  k_popr
  k_add
  k_pushl
  k_derefb
  k_dec
  k_popstoreb
  k_ldlbf -1
  k_inc
  k_stlbf -1
  k_ldln -51
  k_shl1
  k_addli 6
  k_pushl
  k_pushib 19
  k_callx text_locate, 4
  k_leal -19
  k_pushl
  k_ldln -51
  k_popr
  k_add
  k_derefb
  k_pushl
  k_leal -6
  k_pushl
  k_ldln -51
  k_popr
  k_add
  k_derefb
  k_popr
  k_add
  k_pushl
  k_pushiw INITOP_D_AED4
  k_callx text_printf_mode1, 4
  k_ldlbf -7
  k_shl1
  k_addli 7
  k_pushl
  k_pushib 19
  k_callx text_locate, 4
  k_ldlbf -1
  k_pushl
  k_pushiw INITOP_D_AED8
INITOP_L_9C03:
  k_callx text_printf_mode1, 4
  k_ldli 1
  k_stln -53
  k_jump INITOP_L_9B60
INITOP_L_9C0D:
  k_ldlbf -1
  k_jumpf INITOP_L_9B60
  k_leal -6
  k_pushl
  k_ldln -51
  k_popr
  k_add
  k_derefb
  k_pushl
  k_leal -19
  k_pushl
  k_ldln -51
  k_popr
  k_add
  k_derefb
  k_popr
  k_add
  k_ldrib 100
  k_ult
  k_jumpf INITOP_L_9B60
  k_leal -19
  k_pushl
  k_ldln -51
  k_popr
  k_add
  k_pushl
  k_derefb
  k_inc
  k_popstoreb
  k_ldlbf -1
  k_dec
  k_stlbf -1
  k_ldln -51
  k_shl1
  k_addli 6
  k_pushl
  k_pushib 19
  k_callx text_locate, 4
  k_leal -19
  k_pushl
  k_ldln -51
  k_popr
  k_add
  k_derefb
  k_pushl
  k_leal -6
  k_pushl
  k_ldln -51
  k_popr
  k_add
  k_derefb
  k_popr
  k_add
  k_pushl
  k_pushiw INITOP_D_AEDC
  k_callx text_printf_mode1, 4
  k_ldlbf -7
  k_shl1
  k_addli 7
  k_pushl
  k_pushib 19
  k_callx text_locate, 4
  k_ldlbf -1
  k_pushl
  k_pushiw INITOP_D_AEE0
  k_jump INITOP_L_9C03
INITOP_L_9C7F:
  k_ldlbf -7
  k_ldr -14
  k_add
  k_pushl
  k_leal -19
  k_pushl
  k_ldlbf -7
  k_popr
  k_add
  k_derefb
  k_pushl
  k_leal -6
  k_pushl
  k_ldlbf -7
  k_popr
  k_add
  k_derefb
  k_popr
  k_add
  k_popstoreb
  k_ldlbf -7
  k_inc
INITOP_L_9CA1:
  k_stlbf -7
  k_ldlbf -7
  k_ldri 5
  k_ult
  k_jumpt INITOP_L_9C7F
  k_call INITOP_F_9751
  k_pushi 3
  k_callx bg_map_clear, 2
  k_pushi 0
  k_pushi 2
  k_pushib 26
  k_pushib 27
  k_pushi 2
  k_pushi 2
  k_callx RF_4F65, 12
INITOP_L_9CC0:
  k_pushib 25
  k_pushi 5
  k_callx text_locate, 4
  k_pushi 1
  k_pushiw INITOP_D_AEED
  k_callx text_print, 4
  k_pushi 0
  k_leal -49
  k_pushl
  k_pushi 7
  k_callx RF_6557, 6
  k_stlbf -7
  k_ldlbf -7
  k_jumpt INITOP_L_9CF6
  k_pushib 23
  k_pushi 13
  k_callx text_locate, 4
  k_pushi 0
  k_callx RF_40A5, 2
  k_pushl
  k_pushiw INITOP_D_AF04
  k_callx text_printf_mode1, 4
INITOP_L_9CF6:
  k_pushiw INITOP_D_AF07
  k_callx INITOP_F_9853, 2
  k_jumpf INITOP_L_9CC0
  k_call INITOP_F_9751
  k_pushi 3
  k_callx bg_map_clear, 2
  k_ldlbf -7
  k_jumpf INITOP_L_9D1C
  k_leal -49
  k_pushl
  k_pushi 0
  k_callx RF_40A5, 2
  k_pushl
  k_callx $8979, 4
INITOP_L_9D1C:
  k_pushiw $2000
  k_pushib 17
  k_pushi 14
  k_pushi 4
  k_pushi 9
  k_pushi 3
  k_pushi 5
  k_callx syscall, 14  ; sys 5 tilemap_write
  k_pushi 0
  k_pushi 2
  k_pushib 25
  k_pushib 24
  k_pushi 3
  k_pushi 4
  k_callx RF_4F65, 12
  k_pushi 5
  k_pushi 10
  k_callx text_locate, 4
  k_pusha g_player_name_ptr
  k_callx RF_40DE, 2
  k_ldli 0
  k_jump INITOP_L_9D7F
INITOP_L_9D47:
  k_ldlbf -7
  k_shl1
  k_addli 6
  k_pushl
  k_pushi 10
  k_callx text_locate, 4
  k_pushi 1
  k_ldlbf -7
  k_shl1
  k_ldriw INITOP_D_AE24
  k_add
  k_deref
  k_pushl
  k_callx text_print, 4
  k_ldlbf -7
  k_shl1
  k_addli 6
  k_pushl
  k_pushib 19
  k_callx text_locate, 4
  k_ldlbf -7
  k_ldr -14
  k_add
  k_derefb
  k_pushl
  k_pushiw INITOP_D_AF10
  k_callx text_printf_mode1, 4
  k_ldlbf -7
  k_inc
INITOP_L_9D7F:
  k_stlbf -7
  k_ldlbf -7
  k_ldri 5
  k_ult
  k_jumpt INITOP_L_9D47
  k_ldlbf -7
  k_shl1
  k_addli 6
  k_pushl
  k_pushi 10
  k_callx text_locate, 4
  k_pushi 0
  k_callx RF_40A5, 2
  k_pushl
  k_pushiw INITOP_D_AF14
  k_callx text_printf_mode1, 4
  k_pushiw INITOP_D_AF1D
  k_callx INITOP_F_9853, 2
  k_return
; vars: g_captains | calls 1
INITOP_F_9DAA:
  k_func 5
  k_call INITOP_F_9873
  k_stln -3
  k_ldli 0
  k_jump INITOP_L_9DD0
INITOP_L_9DB8:
  k_ldlbf -1
  k_ldrib 51
  k_mul
  k_ldriw g_captains
  k_add
  k_stln -5
  k_ldln -5
  k_addli 7
  k_pushl
  k_ldln -5
  k_addli 9
  k_popstore
  k_ldlbf -1
  k_inc
INITOP_L_9DD0:
  k_stlbf -1
  k_ldlbf -1
  k_ldrib 20
  k_ult
  k_jumpt INITOP_L_9DB8
  k_ldln -3
  k_return
; sys: memcpy_long | vars: g_captains | calls 2
INITOP_F_9DDF:
  k_func 5
  k_pushi 1
  k_leal -1
  k_pushl
  k_pushib 126
  k_pushiw $1062
  k_pushib 112
  k_pushib 23
  k_callx syscall, 12  ; sys 23 memcpy_long
  k_ldlbf -1
  k_ldrib 75
  k_ne
  k_jumpf INITOP_L_9E10
  k_pushib 24
  k_pushi 10
  k_callx text_locate, 4
  k_pushi 1
  k_pushiw INITOP_D_AF26
  k_callx text_print, 4
  k_ldli 0
  k_return
INITOP_L_9E10:
  k_ldliw $EF62
  k_ldriw g_captains
  k_sub
  k_inc
  k_stln -3
  k_pushn -3
  k_pushiw g_captains
  k_pushib 126
  k_pushiw $0005
  k_pushib 112
  k_pushib 23
  k_callx syscall, 12  ; sys 23 memcpy_long
  k_pushib 24
  k_pushi 10
  k_callx text_locate, 4
  k_pushi 1
  k_pushiw INITOP_D_AF38
  k_callx text_print, 4
  k_ldli 1
  k_return
; calls 1
INITOP_F_9E3D:
  k_func 2
  k_call INITOP_F_9DDF
  k_stl -2
  k_ldl -2
  k_return
; sys: brightness_set, lz_decompress, vram_load_tiles | vars: g_fh_cbmap0 | calls 8
INITOP_F_9E48:
  k_func 6
  k_pushi 0
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushi 12
  k_pushiw $ACC0
  k_pushi 0
  k_pushib 76
  k_callx syscall, 8  ; sys 76 lz_decompress
  k_pushi 2
  k_pushib 127
  k_pushi 0
  k_pushiw $0348
  k_pushiw $0098
  k_pushi 11
  k_callx syscall, 12  ; sys 11 vram_load_tiles
  k_pusha g_fh_cbmap0
  k_pushiw $73D8
  k_pushib 28
  k_pushib 30
  k_pushi 1
  k_pushi 1
  k_pushi 2
  k_callx RF_3DF1, 14
  k_pushi 0
  k_pushi 0
  k_callx RF_3E7E, 4
  k_pushi 1
  k_pushi 0
  k_callx RF_3E7E, 4
  k_pushi 0
  k_pushi 3
  k_pushi 14
  k_callx RF_3EC3, 6
  k_pushi 2
  k_callx RF_4F2A, 2
INITOP_L_9E97:
  k_call INITOP_F_980E
  k_pushi 0
  k_pushi 2
  k_pushi 3
  k_pushi 0
  k_pushi 9
  k_pushi 8
  k_pushi 2
  k_pushiw INITOP_D_AF47
  k_callx RF_3787, 16
  k_stl -6
  k_ldl -6
  k_switchn 2
    .word $0001, INITOP_L_9EB7
    .word $0002, INITOP_L_9EC3
    .word INITOP_L_9EBD
INITOP_L_9EB7:
  k_call INITOP_F_9DAA
  k_stl -2
  k_ldli 1
INITOP_L_9EBC:
  k_stl -4
INITOP_L_9EBD:
  k_ldl -2
  k_jumpf INITOP_L_9E97
  k_ldl -4
  k_return
INITOP_L_9EC3:
  k_call INITOP_F_9E3D
  k_stl -2
  k_ldli 0
  k_jump INITOP_L_9EBC
; sys: color_math, window_off, sound_stop | calls 4
INITOP_F_9ECB:
  k_func 0
  k_pushi 1
  k_pushib 17
  k_callx RF_21EA, 4
  k_call INITOP_F_9E48
  k_jumpf INITOP_L_9EE0
  k_call INITOP_F_A3E5
INITOP_L_9EE0:
  k_pushi 1
  k_callx RF_4F48, 2
  k_pushiw $00E0
  k_pushi 0
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_pushib 39
  k_callx syscall, 2  ; sys 39 window_off
  k_ldlba $EA89
  k_ldri 4
  k_and
  k_jumpt INITOP_L_9F04
  k_pushib 61
  k_callx syscall, 2  ; sys 61 sound_stop
INITOP_L_9F04:
  k_ldli 0
  k_stlba $F192
  k_ldli 0
  k_stlba $F193
  k_ldli 0
  k_stlba $F194
  k_ldli 0
  k_stlba $F195
  k_ldliw $00FF
  k_stlba $EF6A
  k_return
; sys: color_math, wait_frames
INITOP_F_9F1B:
  k_func 2
  k_ldlarg 13
  k_jumpf INITOP_L_9F59
  k_pushiw $00E0
  k_ldlbf 11
  k_pushl
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_ldli 0
  k_stl -2
INITOP_L_9F34:
  k_ldl -2
  k_ldriw $00E0
  k_or
  k_pushl
  k_ldlbf 11
  k_pushl
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_pushi 1
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldrib 31
  k_ule
  k_jumpt INITOP_L_9F34
  k_jump INITOP_L_9F89
INITOP_L_9F59:
  k_ldlib 32
  k_stl -2
INITOP_L_9F5C:
  k_ldl -2
  k_dec
  k_ldriw $00E0
  k_or
  k_pushl
  k_ldlbf 11
  k_pushl
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_pushi 1
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_ldl -2
  k_dec
  k_stl -2
  k_ldl -2
  k_ldri 1
  k_ne
  k_jumpt INITOP_L_9F5C
  k_pushiw $00E0
  k_pushi 0
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
INITOP_L_9F89:
  k_return
; sys: brightness_set, screen_off, vram_load_tiles, vram_load_obj_tiles, screen_on, palette_dma | vars: g_fh_cbmap0 | calls 7
INITOP_F_9F8A:
  k_func 4
  k_pushi 0
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushib 34
  k_callx syscall, 2  ; sys 34 screen_off
  k_pushi 1
  k_pushib 30
  k_pushiw $E820
  k_pushiw $0085
  k_pushi 1
  k_pushi 11
  k_callx syscall, 12  ; sys 11 vram_load_tiles
  k_pushib 30
  k_pushiw $E820
  k_pushib 74
  k_pushi 1
  k_pushi 13
  k_callx syscall, 10  ; sys 13 vram_load_obj_tiles
  k_pushi 2
  k_pushib 30
  k_pushiw INITOP_D_D300
  k_pushiw $00AA
  k_pushiw $0090
  k_pushi 11
  k_callx syscall, 12  ; sys 11 vram_load_tiles
  k_pushib 35
  k_callx syscall, 2  ; sys 35 screen_on
  k_pushib 32
  k_pushib 64
  k_pushib 126
  k_pushiw INITOP_D_B848
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushiw $3001
  k_pushi 0
  k_pushi 2
  k_pushi 4
  k_callx syscall, 8  ; sys 4 tilemap_clear
  k_pusha g_fh_cbmap0
  k_pushiw $61DC
  k_pushi 7
  k_pushi 12
  k_pushi 10
  k_pushi 11
  k_pushi 1
  k_callx RF_3DF1, 14
  k_ldli 0
  k_stl -2
INITOP_L_9FF8:
  k_push -2
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushi 1
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldri 15
  k_ult
  k_jumpt INITOP_L_9FF8
  k_pushib 20
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_ldli 1
  k_stl -2
INITOP_L_A019:
  k_pushib 32
  k_pushib 64
  k_pushib 126
  k_ldl -2
  k_ldri 5
  k_shl
  k_ldriw INITOP_D_B848
  k_add
  k_pushl
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pusha g_fh_cbmap0
  k_ldl -2
  k_dec
  k_shl1
  k_ldriw INITOP_D_BA24
  k_add
  k_deref
  k_pushl
  k_pushi 5
  k_pushi 12
  k_pushi 10
  k_pushi 11
  k_pushi 1
  k_callx RF_3DF1, 14
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldri 6
  k_ult
  k_jumpt INITOP_L_A019
  k_pusha g_fh_cbmap0
  k_pushiw $61DC
  k_pushi 7
  k_pushi 12
  k_pushi 10
  k_pushi 11
  k_pushi 1
  k_callx RF_3DF1, 14
  k_ldli 6
  k_stl -2
INITOP_L_A05B:
  k_pushib 32
  k_pushib 64
  k_pushib 126
  k_ldl -2
  k_ldri 5
  k_shl
  k_ldriw INITOP_D_B848
  k_add
  k_pushl
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushi 0
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldri 9
  k_ult
  k_jumpt INITOP_L_A05B
  k_ldli 9
  k_stl -2
INITOP_L_A080:
  k_pushib 32
  k_pushib 64
  k_pushib 126
  k_ldl -2
  k_ldri 5
  k_shl
  k_ldriw INITOP_D_B848
  k_add
  k_pushl
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushi 0
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_ldl -2
  k_dec
  k_stl -2
  k_ldl -2
  k_ldri 5
  k_ugt
  k_jumpt INITOP_L_A080
  k_ldli 4
  k_stl -2
INITOP_L_A0A5:
  k_pushib 32
  k_pushib 64
  k_pushib 126
  k_ldl -2
  k_ldri 5
  k_shl
  k_ldriw INITOP_D_B848
  k_add
  k_pushl
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushi 1
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_ldl -2
  k_dec
  k_stl -2
  k_ldl -2
  k_ldri 0
  k_ugt
  k_jumpt INITOP_L_A0A5
  k_pusha g_fh_cbmap0
  k_pushiw $61DC
  k_pushi 7
  k_pushi 12
  k_pushi 10
  k_pushi 11
  k_pushi 1
  k_callx RF_3DF1, 14
  k_pushib 32
  k_pushib 64
  k_pushib 126
  k_pushiw INITOP_D_B848
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushi 10
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_ldli 10
  k_stl -2
INITOP_L_A0EE:
  k_pushib 32
  k_pushib 64
  k_pushib 126
  k_ldl -2
  k_ldri 5
  k_shl
  k_ldriw INITOP_D_B848
  k_add
  k_pushl
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushi 4
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldri 14
  k_ult
  k_jumpt INITOP_L_A0EE
  k_pushib 32
  k_pushiw $0080
  k_pushib 126
  k_pushiw INITOP_D_B9E8
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pusha g_fh_cbmap0
  k_pushiw $61DC
  k_pushi 7
  k_pushi 12
  k_pushib 79
  k_pushib 88
  k_pushi 0
  k_callx RF_3E5A, 14
  k_pushib 20
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_pushi 0
  k_pushi 0
  k_pushi 1
  k_pushi 4
  k_callx syscall, 8  ; sys 4 tilemap_clear
  k_pushi 0
  k_pushi 0
  k_pushi 2
  k_pushi 4
  k_callx syscall, 8  ; sys 4 tilemap_clear
  k_pushi 1
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_pushib 32
  k_pushib 16
  k_pushib 126
  k_pushiw INITOP_D_B6C8
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pusha g_fh_cbmap0
  k_pushiw $61A2
  k_pushi 2
  k_pushi 14
  k_pushib 17
  k_pushi 9
  k_pushi 2
  k_callx RF_3DF1, 14
  k_pushi 0
  k_pushiw $0083
  k_callx INITOP_F_9F1B, 4
  k_pushib 120
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_pushi 2
  k_callx RF_4F48, 2
  k_pushi 8
  k_callx syscall, 2  ; sys 8 oam_hide_all
  k_pushi 0
  k_pushi 0
  k_pushi 2
  k_pushi 4
  k_callx syscall, 8  ; sys 4 tilemap_clear
  k_pushi 0
  k_pushi 0
  k_pushi 1
  k_pushi 4
  k_callx syscall, 8  ; sys 4 tilemap_clear
  k_pushi 15
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A1A4
  k_return
INITOP_L_A1A4:
  k_pusha g_fh_cbmap0
  k_pushiw $6132
  k_pushi 2
  k_pushib 28
  k_pushi 14
  k_pushi 2
  k_pushi 2
  k_callx RF_3DF1, 14
  k_pushi 15
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushiw $00B4
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A1C9
  k_return
INITOP_L_A1C9:
  k_pushi 2
  k_callx RF_4F48, 2
  k_pushi 0
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushi 0
  k_pushi 0
  k_pushi 2
  k_pushi 4
  k_callx syscall, 8  ; sys 4 tilemap_clear
  k_pushi 15
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A1E9
  k_return
INITOP_L_A1E9:
  k_pusha g_fh_cbmap0
  k_pushiw $60BA
  k_pushi 3
  k_pushi 8
  k_pushi 11
  k_pushi 12
  k_pushi 2
  k_callx RF_3DF1, 14
  k_pusha g_fh_cbmap0
  k_pushiw $60EA
  k_pushi 2
  k_pushib 18
  k_pushi 15
  k_pushi 7
  k_pushi 2
  k_callx RF_3DF1, 14
  k_pushi 15
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushiw $00B4
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A21D
  k_return
INITOP_L_A21D:
  k_pushi 2
  k_callx RF_4F48, 2
  k_pushi 0
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_call bg_maps_clear_all
  k_pushi 0
  k_pushi 0
  k_callx RF_3E7E, 4
  k_pushi 1
  k_pushi 0
  k_callx RF_3E7E, 4
  k_pushi 15
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A244
  k_return
INITOP_L_A244:
  k_return
; calls 1
INITOP_F_A245:
  k_func 2
  k_ldli 0
  k_stl -2
INITOP_L_A24C:
  k_pushi 0
  k_push -2
  k_pushi 2
  k_callx RF_3EC3, 6
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldri 8
  k_ult
  k_jumpt INITOP_L_A24C
  k_ldli 0
  k_stl -2
INITOP_L_A25E:
  k_pushi 1
  k_push -2
  k_pushi 2
  k_callx RF_3EC3, 6
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldri 8
  k_ult
  k_jumpt INITOP_L_A25E
  k_return
; sys: color_math, window_off
INITOP_F_A26F:
  k_func 0
  k_pushiw $00E0
  k_pushi 0
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_pushib 39
  k_callx syscall, 2  ; sys 39 window_off
  k_return
; sys: wait_frames | calls 1
INITOP_F_A286:
  k_func 0
INITOP_L_A28B:
  k_ldlarg 11
  k_dec
  k_stlarg 11
  k_inc
  k_jumpf INITOP_L_A2A9
  k_pushi 0
  k_callx pad_buttons, 2
  k_jumpf INITOP_L_A29F
  k_ldli 1
  k_stla $F320
  k_return
INITOP_L_A29F:
  k_pushi 1
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_jump INITOP_L_A28B
INITOP_L_A2A9:
  k_return
; calls 5
INITOP_F_A2AA:
  k_func 11
  k_pushiw INITOP_D_BA2E
  k_leal -7
  k_pushl
  k_callx $8979, 4
INITOP_L_A2BA:
  k_ldlarg 11
  k_derefb
  k_stlbf -1
  k_jumpf INITOP_L_A3E4
  k_ldlbf -1
  k_jump INITOP_L_A3D1
INITOP_L_A2C8:
  k_pushi 1
  k_pushiw INITOP_D_BA31
  k_callx text_print, 4
  k_jump INITOP_L_A3DE
INITOP_L_A2D3:
  k_ldlarg 11
  k_inc
  k_stlarg 11
  k_ldlarg 11
  k_derefb
  k_stlbf -2
  k_jump INITOP_L_A35D
INITOP_L_A2DE:
  k_ldlbf -2
  k_stlbf -6
  k_jump INITOP_L_A37A
INITOP_L_A2E7:
  k_pushib 60
  k_callx INITOP_F_A286, 2
  k_jump INITOP_L_A37A
INITOP_L_A2F0:
  k_ldlba $F300
  k_jump INITOP_L_A31B
INITOP_L_A2F6:
  k_ldli 13
  k_stln -9
  k_ldli 5
  k_stln -11
  k_jump INITOP_L_A32A
INITOP_L_A2FF:
  k_ldli 7
  k_stln -9
  k_ldli 6
  k_stln -11
  k_jump INITOP_L_A32A
INITOP_L_A308:
  k_ldlib 20
  k_stln -9
  k_ldli 6
  k_stln -11
  k_jump INITOP_L_A32A
INITOP_L_A312:
  k_ldli 13
  k_stln -9
  k_ldli 5
  k_stln -11
  k_jump INITOP_L_A32A
INITOP_L_A31B:
  k_switch 0, 4, INITOP_L_A32A
    .word INITOP_L_A2F6, INITOP_L_A2FF, INITOP_L_A308, INITOP_L_A312
INITOP_L_A32A:
  k_call RF_4DD8
  k_pushi 1
  k_ldlba $F300
  k_ldriw INITOP_D_B2A0
  k_add
  k_derefb
  k_pushl
  k_pushn -11
  k_pushn -9
  k_callx RF_4E29, 8
  k_ldlba $F300
  k_inc
  k_stlba $F300
  k_jump INITOP_L_A37A
INITOP_L_A349:
  k_pushiw $F301
  k_callx INITOP_F_A2AA, 2
  k_jump INITOP_L_A37A
INITOP_L_A353:
  k_pushiw $F310
  k_callx INITOP_F_A2AA, 2
  k_jump INITOP_L_A37A
INITOP_L_A35D:
  k_switchn 6
    .word $0046, INITOP_L_A353
    .word $0048, INITOP_L_A2DE
    .word $004B, INITOP_L_A2DE
    .word $0050, INITOP_L_A2F0
    .word $0053, INITOP_L_A349
    .word $0057, INITOP_L_A2E7
    .word INITOP_L_A37A
INITOP_L_A37A:
  k_jump INITOP_L_A3DE
INITOP_L_A37D:
  k_ldlarg 11
  k_inc
  k_derefb
  k_stlbf -2
  k_ldlbf -2
  k_ldriw $00DE
  k_eq
  k_jumpt INITOP_L_A397
  k_ldlbf -2
  k_ldriw $00DF
  k_eq
  k_jumpf INITOP_L_A3AD
INITOP_L_A397:
  k_ldlarg 11
  k_inc
  k_stlarg 11
  k_ldlbf -1
  k_stlbf -5
  k_ldlbf -2
  k_stlbf -4
  k_ldli 0
  k_stlbf -3
  k_jump INITOP_L_A3B7
INITOP_L_A3AD:
  k_ldlbf -1
  k_stlbf -5
  k_ldli 0
  k_stlbf -4
INITOP_L_A3B7:
  k_pushi 1
  k_leal -7
  k_pushl
  k_callx text_print, 4
  k_pushi 7
  k_callx INITOP_F_A286, 2
  k_ldla $F320
  k_jumpf INITOP_L_A3CE
  k_jump INITOP_L_A3DE
INITOP_L_A3CE:
  k_jump INITOP_L_A3DE
INITOP_L_A3D1:
  k_switchn 2
    .word $000A, INITOP_L_A2C8
    .word $001B, INITOP_L_A2D3
    .word INITOP_L_A37D
INITOP_L_A3DE:
  k_ldlarg 11
  k_inc
  k_stlarg 11
  k_jump INITOP_L_A2BA
INITOP_L_A3E4:
  k_return
; sys: wait_frames, sound_play, lz_decompress, vram_load_tiles, palette_dma, tilemap_copy | vars: g_player_name_ptr | calls 10
INITOP_F_A3E5:
  k_func 2
  k_call INITOP_F_A26F
  k_pushi 3
  k_callx bg_map_clear, 2
  k_pushi 15
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_pushi 1
  k_pushi 13
  k_pushib 60
  k_callx syscall, 6  ; sys 60 sound_play
  k_pushib 31
  k_pusha INITOP_D_B214
  k_pushi 0
  k_pushib 76
  k_callx syscall, 8  ; sys 76 lz_decompress
  k_pushi 1
  k_pushib 127
  k_pushi 0
  k_pushib 17
  k_pushib 119
  k_pushi 11
  k_callx syscall, 12  ; sys 11 vram_load_tiles
  k_pushib 32
  k_pushib 96
  k_pushib 126
  k_pushiw INITOP_D_B0E8
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushib 126
  k_pushiw INITOP_D_D240
  k_pushi 10
  k_pushib 22
  k_pushi 12
  k_pushi 5
  k_pushi 1
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushi 1
  k_pushib 32
  k_pushiw $00AB
  k_pushiw $00D3
  k_pushib 109
  k_pushib 45
  k_pushib 38
  k_callx syscall, 14  ; sys 38 window_shape
  k_pushiw $00E0
  k_pushib 82
  k_pushib 32
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_ldli 0
  k_stlba $F300
  k_pusha g_player_name_ptr
  k_pushiw $F301
  k_callx $8979, 4
  k_pushi 0
  k_callx RF_40A5, 2
  k_pushl
  k_pushiw $F310
  k_callx $8979, 4
  k_ldli 0
  k_stl -2
INITOP_L_A475:
  k_ldli 0
  k_stla $F320
  k_pushiw $2000
  k_pushi 7
  k_pushib 20
  k_pushi 14
  k_pushi 6
  k_pushi 3
  k_pushi 5
  k_callx syscall, 14  ; sys 5 tilemap_write
  k_pushi 1
  k_pushiw INITOP_D_BA33
  k_callx text_print, 4
  k_ldl -2
  k_shl1
  k_ldriw INITOP_D_B2A4
  k_add
  k_deref
  k_pushl
  k_callx INITOP_F_A2AA, 2
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldrib 22
  k_lt
  k_jumpt INITOP_L_A475
  k_pushi 1
  k_callx RF_4F48, 2
  k_call sound_stop_gated
  k_call RF_4DD8
  k_call bg_maps_clear_all
  k_call INITOP_F_A26F
  k_pushi 0
  k_pushi 0
  k_callx RF_3E7E, 4
  k_pushi 1
  k_pushi 0
  k_callx RF_3E7E, 4
  k_return
; sys: wait_frames | calls 1
INITOP_F_A4C3:
  k_func 0
INITOP_L_A4C8:
  k_ldlarg 11
  k_dec
  k_stlarg 11
  k_inc
  k_jumpf INITOP_L_A4EA
  k_pushi 0
  k_callx pad_buttons, 2
  k_ldriw $1000
  k_eq
  k_jumpf INITOP_L_A4E0
  k_ldli 1
  k_stla $F320
  k_return
INITOP_L_A4E0:
  k_pushi 1
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_jump INITOP_L_A4C8
INITOP_L_A4EA:
  k_return
; sys: brightness_set | calls 1
INITOP_F_A4EB:
  k_func 2
  k_ldlarg 11
  k_jumpf INITOP_L_A516
  k_ldli 0
  k_stl -2
INITOP_L_A4F6:
  k_push -2
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushi 6
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A509
  k_return
INITOP_L_A509:
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldrib 16
  k_ult
  k_jumpt INITOP_L_A4F6
  k_jump INITOP_L_A535
INITOP_L_A516:
  k_ldlib 16
  k_stl -2
INITOP_L_A519:
  k_ldl -2
  k_dec
  k_pushl
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushi 6
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A52E
  k_return
INITOP_L_A52E:
  k_ldl -2
  k_dec
  k_stl -2
  k_ldl -2
  k_jumpt INITOP_L_A519
INITOP_L_A535:
  k_return
; sys: color_math | calls 1
INITOP_F_A536:
  k_func 2
  k_ldlarg 13
  k_jumpf INITOP_L_A579
  k_pushiw $00E0
  k_ldlbf 11
  k_pushl
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_ldli 0
  k_stl -2
INITOP_L_A54F:
  k_ldl -2
  k_ldriw $00E0
  k_or
  k_pushl
  k_ldlbf 11
  k_pushl
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_pushi 8
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A56C
  k_return
INITOP_L_A56C:
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldrib 31
  k_ule
  k_jumpt INITOP_L_A54F
  k_jump INITOP_L_A5AE
INITOP_L_A579:
  k_ldlib 32
  k_stl -2
INITOP_L_A57C:
  k_ldl -2
  k_dec
  k_ldriw $00E0
  k_or
  k_pushl
  k_ldlbf 11
  k_pushl
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_pushi 8
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A59A
  k_return
INITOP_L_A59A:
  k_ldl -2
  k_dec
  k_stl -2
  k_ldl -2
  k_ldri 1
  k_ne
  k_jumpt INITOP_L_A57C
  k_pushiw $00E0
  k_pushi 0
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
INITOP_L_A5AE:
  k_return
INITOP_F_A5AF:
  k_func 2
  k_ldlarg 11
  k_ldri 11
  k_lt
  k_jumpf INITOP_L_A5C3
  k_ldlarg 11
  k_ldri 3
  k_mul
  k_addlib 32
  k_stl -2
  k_jump INITOP_L_A60F
INITOP_L_A5C3:
  k_ldlarg 11
  k_ldrib 22
  k_lt
  k_jumpf INITOP_L_A5D4
  k_ldlarg 11
  k_addlib -11
  k_ldri 3
  k_mul
  k_inc
  k_stl -2
  k_jump INITOP_L_A60F
INITOP_L_A5D4:
  k_ldlarg 11
  k_ldrib 32
  k_lt
  k_jumpf INITOP_L_A5E6
  k_ldlarg 11
  k_addlib -22
  k_ldri 3
  k_mul
  k_addlib 34
  k_stl -2
  k_jump INITOP_L_A60F
INITOP_L_A5E6:
  k_ldlarg 11
  k_ldrib 35
  k_lt
  k_jumpf INITOP_L_A5F6
  k_ldlarg 11
  k_addlib -32
  k_ldri 3
  k_mul
  k_stl -2
  k_jump INITOP_L_A60F
INITOP_L_A5F6:
  k_ldlarg 11
  k_ldrib 42
  k_lt
  k_jumpf INITOP_L_A607
  k_ldlarg 11
  k_addlib -32
  k_ldri 3
  k_mul
  k_inc
  k_stl -2
  k_jump INITOP_L_A60F
INITOP_L_A607:
  k_ldlarg 11
  k_addlib -42
  k_ldri 3
  k_mul
  k_addlib 32
  k_stl -2
INITOP_L_A60F:
  k_ldl -2
  k_return
; sys: brightness_set, sound_play, bg_map_base_set, lz_decompress, vram_load_tiles, tilemap_copy | calls 5
INITOP_F_A611:
  k_func 12
  k_pushi 0
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushi 0
  k_pushi 1
  k_pushib 60
  k_callx syscall, 6  ; sys 60 sound_play
  k_pushib 122
  k_pushi 3
  k_pushib 75
  k_callx syscall, 6  ; sys 75 bg_map_base_set
  k_pushib 31
  k_pusha INITOP_D_B208
  k_pushi 0
  k_pushib 76
  k_callx syscall, 8  ; sys 76 lz_decompress
  k_pushi 1
  k_pushib 127
  k_pushi 0
  k_pushiw $008D
  k_pushi 1
  k_pushi 11
  k_callx syscall, 12  ; sys 11 vram_load_tiles
  k_ldla $F320
  k_jumpf INITOP_L_A66C
  k_pushib 126
  k_pushiw INITOP_D_BAA6
  k_pushi 12
  k_pushi 10
  k_pushi 11
  k_pushib 18
  k_pushi 1
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushiw $0080
  k_pushi 0
  k_pushib 126
  k_pushiw INITOP_D_AF48
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_return
INITOP_L_A66C:
  k_pushib 31
  k_pusha INITOP_D_B20A
  k_pushi 0
  k_pushib 76
  k_callx syscall, 8  ; sys 76 lz_decompress
  k_pushi 2
  k_pushib 127
  k_pushi 0
  k_pushiw $02B6
  k_pushiw $00CE
  k_pushi 11
  k_callx syscall, 12  ; sys 11 vram_load_tiles
  k_pushib 126
  k_pushiw INITOP_D_BB96
  k_pushib 28
  k_pushib 32
  k_pushi 1
  k_pushi 0
  k_pushi 2
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushib 126
  k_pushiw INITOP_D_BAA6
  k_pushi 12
  k_pushi 10
  k_pushi 11
  k_pushib 18
  k_pushi 1
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushiw $0080
  k_pushi 0
  k_pushib 126
  k_pushiw INITOP_D_AF48
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushi 10
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A6C2
  k_return
INITOP_L_A6C2:
  k_pushi 1
  k_callx INITOP_F_A4EB, 2
  k_ldla $F320
  k_jumpf INITOP_L_A6CE
  k_return
INITOP_L_A6CE:
  k_pushi 0
  k_pushi 0
  k_pushi 3
  k_pushib 17
  k_callx syscall, 8  ; sys 17 bg_scroll
  k_pushiw $2000
  k_pushi 0
  k_pushi 3
  k_pushi 4
  k_callx syscall, 8  ; sys 4 tilemap_clear
  k_pushiw $2000
  k_pushi 1
  k_pushi 3
  k_pushi 4
  k_callx syscall, 8  ; sys 4 tilemap_clear
  k_pushib 31
  k_pusha INITOP_D_B20C
  k_pushi 0
  k_pushib 76
  k_callx syscall, 8  ; sys 76 lz_decompress
  k_pushi 1
  k_pushi 4
  k_pushiw $00D4
  k_pushiw $00F8
  k_pushib 28
  k_pushib 16
  k_pushib 38
  k_callx syscall, 14  ; sys 38 window_shape
  k_ldli 0
  k_stl -12
  k_pushi 3
  k_pushib 127
  k_pushi 0
  k_pushiw $01F8
  k_pushi 1
  k_pushi 11
  k_callx syscall, 12  ; sys 11 vram_load_tiles
  k_ldli 0
  k_stl -2
INITOP_L_A71A:
  k_pushib 126
  k_ldl -2
  k_shl1
  k_ldriw INITOP_D_B28E
  k_add
  k_deref
  k_pushl
  k_pushi 2
  k_pushib 28
  k_ldl -2
  k_ldri 3
  k_mul
  k_addlib 32
  k_pushl
  k_pushi 2
  k_pushi 3
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldri 9
  k_lt
  k_jumpt INITOP_L_A71A
  k_ldli 0
  k_stl -4
  k_ldli 0
  k_stl -2
  k_jump INITOP_L_A804
INITOP_L_A744:
  k_pushi 3
  k_pushib 24
  k_pushi 3
  k_pushi 1
  k_pushi 0
  k_ldl -2
  k_ldrib 24
  k_mul
  k_pushl
  k_pushi 0
  k_pushi 1
  k_pushib 69
  k_callx syscall, 18  ; sys 69 auto_move
  k_ldl -2
  k_dec
  k_pushl
  k_callx INITOP_F_A5AF, 2
  k_stl -8
  k_ldl -2
  k_addlib -10
  k_pushl
  k_callx INITOP_F_A5AF, 2
  k_stl -10
  k_ldl -2
  k_ldrib 38
  k_lt
  k_jumpf INITOP_L_A7BA
  k_ldl -2
  k_ldri 9
  k_gt
  k_jumpf INITOP_L_A7BA
  k_pushiw $2000
  k_pushi 2
  k_pushib 28
  k_push -10
  k_pushi 2
  k_pushi 3
  k_pushi 5
  k_callx syscall, 14  ; sys 5 tilemap_write
  k_pushi 3
  k_pushib 127
  k_ldl -2
  k_dec
  k_ldriw $0380
  k_mul
  k_pushl
  k_pushib 56
  k_ldl -4
  k_ldrib 56
  k_mul
  k_inc
  k_pushl
  k_pushi 11
  k_callx syscall, 12  ; sys 11 vram_load_tiles
  k_pushib 126
  k_ldl -4
  k_shl1
  k_ldriw INITOP_D_B28E
  k_add
  k_deref
  k_pushl
  k_pushi 2
  k_pushib 28
  k_push -8
  k_pushi 2
  k_pushi 3
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_ldl -4
  k_inc
  k_stl -4
  k_ldl -4
  k_ldri 8
  k_gt
  k_jumpf INITOP_L_A7BA
  k_ldli 0
  k_stl -4
INITOP_L_A7BA:
  k_jump INITOP_L_A7F0
INITOP_L_A7BD:
  k_pushi 0
  k_callx pad_buttons, 2
  k_ldriw $1000
  k_eq
  k_jumpf INITOP_L_A7F0
  k_pushi 3
  k_pushi 0
  k_pushi 0
  k_pushi 0
  k_pushi 0
  k_pushi 0
  k_pushi 0
  k_pushi 0
  k_pushib 69
  k_callx syscall, 18  ; sys 69 auto_move
  k_ldli 1
  k_stla $F320
  k_pushiw $2000
  k_pushi 0
  k_pushi 3
  k_pushi 4
  k_callx syscall, 8  ; sys 4 tilemap_clear
  k_pushiw $2000
  k_pushi 1
  k_pushi 3
  k_pushi 4
  k_callx syscall, 8  ; sys 4 tilemap_clear
  k_return
INITOP_L_A7F0:
  k_pushi 3
  k_pushi 0
  k_pushi 0
  k_pushi 0
  k_pushi 0
  k_pushi 0
  k_pushi 0
  k_pushi 2
  k_pushib 69
  k_callx syscall, 18  ; sys 69 auto_move
  k_jumpt INITOP_L_A7BD
  k_ldl -2
  k_inc
  k_stl -2
INITOP_L_A804:
  k_ldl -2
  k_ldrib 47
  k_lt
  k_jumpt INITOP_L_A744
  k_pushib 60
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A817
INITOP_L_A817:
  k_pushiw $2000
  k_pushi 0
  k_pushi 3
  k_pushi 4
  k_callx syscall, 8  ; sys 4 tilemap_clear
  k_pushiw $2000
  k_pushi 1
  k_pushi 3
  k_pushi 4
  k_callx syscall, 8  ; sys 4 tilemap_clear
  k_pushi 2
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A837
  k_return
INITOP_L_A837:
  k_pushib 39
  k_callx syscall, 2  ; sys 39 window_off
  k_pushi 0
  k_pushi 0
  k_pushi 3
  k_pushib 17
  k_callx syscall, 8  ; sys 17 bg_scroll
  k_ldli 0
  k_stl -2
INITOP_L_A848:
  k_pushi 2
  k_callx rand, 2
  k_pushl
  k_push -2
  k_pushi 1
  k_pushib 17
  k_callx syscall, 8  ; sys 17 bg_scroll
  k_pushi 6
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_A862
  k_return
INITOP_L_A862:
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldrib 56
  k_lt
  k_jumpt INITOP_L_A848
  k_return
; sys: sprite_anim_stream
INITOP_F_A86D:
  k_func 0
  k_pushib 31
  k_pusha INITOP_D_B210
  k_pushi 0
  k_pushib 48
  k_pushi 4
  k_pusharg 11
  k_pushiw $0AFC
  k_pushi 2
  k_pushi 0
  k_pushib 55
  k_callx syscall, 20  ; sys 55 sprite_anim_stream
  k_pushib 31
  k_ldla INITOP_D_B210
  k_addliw $0080
  k_pushl
  k_pushi 0
  k_pushi 0
  k_pushi 0
  k_pusharg 11
  k_pushiw $0B00
  k_pushi 2
  k_pushi 1
  k_pushib 55
  k_callx syscall, 20  ; sys 55 sprite_anim_stream
  k_pushib 31
  k_ldla INITOP_D_B210
  k_addliw $0100
  k_pushl
  k_pushi 0
  k_pushi 0
  k_pushi 0
  k_pusharg 11
  k_pushiw $0B04
  k_pushi 2
  k_pushi 2
  k_pushib 55
  k_callx syscall, 20  ; sys 55 sprite_anim_stream
  k_pushib 31
  k_ldla INITOP_D_B210
  k_addliw $0180
  k_pushl
  k_pushi 15
  k_pushi 0
  k_pushi 0
  k_pusharg 11
  k_pushiw $0B08
  k_pushi 2
  k_pushi 3
  k_pushib 55
  k_callx syscall, 20  ; sys 55 sprite_anim_stream
  k_return
; sys: hdma_effect_on, color_math | calls 1
INITOP_F_A8D0:
  k_func 0
  k_pushib 126
  k_pushiw INITOP_D_BA3E
  k_pushib 38
  k_pushi 1
  k_pushib 73
  k_callx syscall, 10  ; sys 73 hdma_effect_on
  k_call INITOP_L_ADE8
  k_pushiw $00E0
  k_pushib 83
  k_pushib 32
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_return
INITOP_F_A8F4:
  k_func 2
  k_ldlarg 11
  k_ldrib 64
  k_ult
  k_jumpf INITOP_L_A906
  k_ldlib 48
  k_stl -2
  k_jump INITOP_L_A971
INITOP_L_A906:
  k_ldlarg 11
  k_ldrib 96
  k_ult
  k_jumpf INITOP_L_A913
  k_ldlib 56
  k_stl -2
  k_jump INITOP_L_A971
INITOP_L_A913:
  k_ldlarg 11
  k_ldrib 104
  k_ult
  k_jumpf INITOP_L_A920
  k_ldlib 64
  k_stl -2
  k_jump INITOP_L_A971
INITOP_L_A920:
  k_ldlarg 11
  k_ldriw $0080
  k_ult
  k_jumpf INITOP_L_A92E
  k_ldlib 80
  k_stl -2
  k_jump INITOP_L_A971
INITOP_L_A92E:
  k_ldlarg 11
  k_ldriw $00F0
  k_ult
  k_jumpf INITOP_L_A93C
  k_ldlib 88
  k_stl -2
  k_jump INITOP_L_A971
INITOP_L_A93C:
  k_ldlarg 11
  k_ldriw $0108
  k_ult
  k_jumpf INITOP_L_A94A
  k_ldlib 80
  k_stl -2
  k_jump INITOP_L_A971
INITOP_L_A94A:
  k_ldlarg 11
  k_ldriw $0110
  k_ult
  k_jumpf INITOP_L_A958
  k_ldlib 64
  k_stl -2
  k_jump INITOP_L_A971
INITOP_L_A958:
  k_ldlarg 11
  k_ldriw $0130
  k_ult
  k_jumpf INITOP_L_A966
  k_ldlib 56
  k_stl -2
  k_jump INITOP_L_A971
INITOP_L_A966:
  k_ldlarg 11
  k_ldriw $0150
  k_ult
  k_jumpf INITOP_L_A971
  k_ldlib 48
  k_stl -2
INITOP_L_A971:
  k_ldl -2
  k_return
INITOP_F_A973:
  k_func 0
  k_ldlarg 11
  k_ldrib 96
  k_ult
  k_jumpf INITOP_L_A985
  k_ldlarg 13
  k_inc
  k_stlarg 13
  k_jump INITOP_L_A996
INITOP_L_A985:
  k_ldlarg 11
  k_ldriw $0108
  k_ult
  k_jumpf INITOP_L_A993
  k_ldlarg 13
  k_dec
  k_stlarg 13
  k_jump INITOP_L_A996
INITOP_L_A993:
  k_ldlarg 13
  k_inc
  k_stlarg 13
INITOP_L_A996:
  k_ldlarg 13
  k_return
; sys: brightness_set, bg_scroll, color_math, palette_dma, lz_decompress, vram_load_tiles | calls 8
INITOP_F_A998:
  k_func 18
  k_ldla $F320
  k_jumpf INITOP_L_A9B9
  k_pushi 0
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushi 2
  k_callx rand, 2
  k_pushl
  k_pushib 55
  k_pushi 1
  k_pushib 17
  k_callx syscall, 8  ; sys 17 bg_scroll
INITOP_L_A9B9:
  k_pushiw $00E0
  k_pushiw $0082
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_ldli 0
  k_stl -2
INITOP_L_A9C8:
  k_ldl -2
  k_ldriw $00E0
  k_or
  k_pushl
  k_pushiw $0082
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_ldla $F320
  k_jumpf INITOP_L_A9E1
  k_ldlib 30
  k_stl -2
INITOP_L_A9E1:
  k_ldl -2
  k_ldri 6
  k_umod
  k_jumpt INITOP_L_AA22
  k_pushib 32
  k_pushib 48
  k_pushib 126
  k_ldl -2
  k_ldri 6
  k_udiv
  k_ldri 5
  k_shl
  k_ldriw INITOP_D_B108
  k_add
  k_pushl
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushi 6
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_AA1F
  k_pushi 0
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushib 32
  k_pushib 48
  k_pushib 126
  k_pushiw INITOP_D_B1A8
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_jump INITOP_L_AA4F
INITOP_L_AA1F:
  k_jump INITOP_L_AA45
INITOP_L_AA22:
  k_pushi 4
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_AA45
  k_pushi 0
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushib 32
  k_pushib 48
  k_pushib 126
  k_pushiw INITOP_D_B1A8
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_jump INITOP_L_AA4F
INITOP_L_AA45:
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldrib 31
  k_ule
  k_jumpt INITOP_L_A9C8
INITOP_L_AA4F:
  k_pushi 0
  k_pushi 2
  k_pushi 2
  k_callx RF_3EC3, 6
  k_pushi 2
  k_callx bg_map_clear, 2
  k_pushib 31
  k_pusha INITOP_D_B20E
  k_pushi 0
  k_pushib 76
  k_callx syscall, 8  ; sys 76 lz_decompress
  k_pushi 2
  k_pushib 127
  k_pushi 0
  k_pushiw $01F6
  k_pushiw $00CE
  k_pushi 11
  k_callx syscall, 12  ; sys 11 vram_load_tiles
  k_pushi 2
  k_pushib 31
  k_pusha INITOP_D_B210
  k_pushib 16
  k_pushiw $02FC
  k_pushi 11
  k_callx syscall, 12  ; sys 11 vram_load_tiles
  k_pushib 31
  k_pusha INITOP_D_B212
  k_pushi 0
  k_pushib 76
  k_callx syscall, 8  ; sys 76 lz_decompress
  k_pushi 3
  k_pushib 127
  k_pushi 0
  k_pushiw $00CE
  k_pushi 1
  k_pushi 11
  k_callx syscall, 12  ; sys 11 vram_load_tiles
  k_pushib 127
  k_pushiw $18D0
  k_pushib 42
  k_pushiw $0100
  k_pushi 13
  k_callx syscall, 10  ; sys 13 vram_load_obj_tiles
  k_pushib 126
  k_pushiw INITOP_D_C296
  k_pushi 1
  k_pushiw $0260
  k_pushi 2
  k_pushi 0
  k_pushi 2
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushib 126
  k_pushiw INITOP_D_C7EA
  k_pushi 7
  k_pushib 32
  k_pushib 21
  k_pushi 0
  k_pushi 2
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushib 126
  k_pushiw INITOP_D_C9AA
  k_pushi 11
  k_pushib 22
  k_pushib 49
  k_pushi 5
  k_pushi 3
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushi 1
  k_callx INITOP_F_A86D, 2
INITOP_L_AAE6:
  k_call RF_223A
  k_jumpf INITOP_L_AAFD
  k_pushi 1
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_AAFA
  k_jump INITOP_L_AAFD
INITOP_L_AAFA:
  k_jump INITOP_L_AAE6
INITOP_L_AAFD:
  k_ldla $F320
  k_jumpt INITOP_L_AB09
  k_pushib 60
  k_callx INITOP_F_A4C3, 2
INITOP_L_AB09:
  k_ldla $F320
  k_jumpf INITOP_L_AB0F
INITOP_L_AB0F:
  k_pushib 32
  k_pushib 32
  k_pushib 126
  k_pushiw INITOP_D_B088
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushib 32
  k_pushib 64
  k_pushib 126
  k_pushiw INITOP_D_B068
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushib 32
  k_pushib 112
  k_pushib 126
  k_pushiw INITOP_D_B1C8
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushib 32
  k_pushi 0
  k_pushib 126
  k_pushiw INITOP_D_B0A8
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushib 32
  k_pushiw $0090
  k_pushib 126
  k_pushiw INITOP_D_B0A8
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushib 32
  k_pushiw $00D0
  k_pushib 126
  k_pushiw INITOP_D_B0C8
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_pushi 0
  k_pushi 12
  k_pushib 60
  k_callx syscall, 6  ; sys 60 sound_play
  k_ldla $F320
  k_jumpf INITOP_L_AB75
  k_jump INITOP_L_AB7D
INITOP_L_AB75:
  k_pushi 0
  k_pushiw $0082
  k_callx INITOP_F_A536, 4
INITOP_L_AB7D:
  k_pushiw $00E0
  k_pushiw $0082
  k_pushi 0
  k_pushib 48
  k_callx syscall, 8  ; sys 48 color_math
  k_pushi 15
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_pushib 126
  k_pushiw INITOP_D_C772
  k_pushi 2
  k_pushi 10
  k_pushib 21
  k_pushib 18
  k_pushi 1
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_ldli 0
  k_stl -4
INITOP_L_ABA4:
  k_ldla $F320
  k_jumpf INITOP_L_ABAD
  k_jump INITOP_L_ABF1
INITOP_L_ABAD:
  k_ldli 0
  k_stl -2
INITOP_L_ABAF:
  k_pushib 126
  k_ldl -2
  k_shl1
  k_ldriw INITOP_D_B224
  k_add
  k_deref
  k_pushl
  k_pushi 2
  k_pushi 10
  k_pushib 21
  k_pushib 18
  k_pushi 1
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushib 126
  k_ldl -2
  k_shl1
  k_ldriw INITOP_D_B216
  k_add
  k_deref
  k_pushl
  k_pushi 1
  k_pushi 2
  k_pushi 11
  k_pushib 22
  k_pushi 1
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushi 5
  k_callx INITOP_F_A4C3, 2
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldri 7
  k_ult
  k_jumpt INITOP_L_ABAF
  k_ldl -4
  k_inc
  k_stl -4
  k_ldl -4
  k_ldri 5
  k_ult
  k_jumpt INITOP_L_ABA4
INITOP_L_ABF1:
  k_ldliw $01FE
  k_stl -12
  k_ldli 0
  k_stl -4
  k_ldli 0
  k_stl -2
  k_jump INITOP_L_AC5B
INITOP_L_ABFC:
  k_ldla $F320
  k_jumpf INITOP_L_AC06
  k_ldliw $0168
  k_stl -12
INITOP_L_AC06:
  k_push -12
  k_pushi 0
  k_pushi 3
  k_pushib 17
  k_callx syscall, 8  ; sys 17 bg_scroll
  k_ldl -4
  k_ldri 6
  k_umod
  k_jumpt INITOP_L_AC4E
  k_pushib 126
  k_ldl -2
  k_shl1
  k_ldriw INITOP_D_B224
  k_add
  k_deref
  k_pushl
  k_pushi 2
  k_pushi 10
  k_pushib 21
  k_pushib 18
  k_pushi 1
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushib 126
  k_ldl -2
  k_shl1
  k_ldriw INITOP_D_B216
  k_add
  k_deref
  k_pushl
  k_pushi 1
  k_pushi 2
  k_pushi 11
  k_pushib 22
  k_pushi 1
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldri 6
  k_ugt
  k_jumpf INITOP_L_AC4B
  k_ldli 0
  k_stl -2
INITOP_L_AC4B:
  k_jump INITOP_L_AC53
INITOP_L_AC4E:
  k_pushi 1
  k_callx INITOP_F_A4C3, 2
INITOP_L_AC53:
  k_ldli 2
  k_swap
  k_ldl -12
  k_sub
  k_stl -12
  k_ldl -4
  k_inc
  k_stl -4
INITOP_L_AC5B:
  k_ldl -12
  k_ldriw $0166
  k_gt
  k_jumpt INITOP_L_ABFC
  k_pushib 32
  k_pushiw $00D0
  k_pushib 126
  k_pushiw INITOP_D_B1E8
  k_pushi 3
  k_callx syscall, 10  ; sys 3 palette_dma
  k_ldla $F320
  k_jumpf INITOP_L_ACA1
  k_pushib 126
  k_pushiw INITOP_D_D3F8
  k_pushi 3
  k_pushib 18
  k_pushib 24
  k_pushi 14
  k_pushi 1
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushib 126
  k_pushi 0
  k_pushiw INITOP_D_CB8E
  k_pushi 2
  k_pushib 22
  k_pushiw $008F
  k_pushib 40
  k_pushi 0
  k_pushi 9
  k_callx syscall, 18  ; sys 9 metasprite_set
  k_ldli 0
  k_stla $F320
INITOP_L_ACA1:
  k_ldli 0
  k_stl -18
  k_ldli 0
  k_stl -4
INITOP_L_ACA5:
  k_ldli 0
  k_stl -2
INITOP_L_ACA7:
  k_pushib 126
  k_ldl -2
  k_shl1
  k_ldriw INITOP_D_B224
  k_add
  k_deref
  k_pushl
  k_pushi 2
  k_pushi 10
  k_pushib 21
  k_pushib 18
  k_pushi 1
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushib 126
  k_ldl -2
  k_shl1
  k_ldriw INITOP_D_B216
  k_add
  k_deref
  k_pushl
  k_pushi 1
  k_pushi 2
  k_pushi 11
  k_pushib 22
  k_pushi 1
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_pushi 0
  k_callx pad_buttons, 2
  k_jumpt INITOP_L_ACDC
  k_ldli 1
  k_stl -18
INITOP_L_ACDC:
  k_ldl -18
  k_ldri 1
  k_eq
  k_jumpf INITOP_L_ACEF
  k_pushi 0
  k_callx pad_buttons, 2
  k_ldriw $1000
  k_eq
  k_jumpf INITOP_L_ACEF
  k_return
INITOP_L_ACEF:
  k_ldl -4
  k_ldri 2
  k_ult
  k_jumpf INITOP_L_AD0F
  k_pushi 0
  k_callx pad_buttons, 2
  k_ldriw $1000
  k_eq
  k_jumpf INITOP_L_AD05
  k_ldli 1
  k_stla $F320
INITOP_L_AD05:
  k_pushi 6
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_jump INITOP_L_AD1B
INITOP_L_AD0F:
  k_pushi 6
  k_callx INITOP_F_A4C3, 2
  k_ldla $F320
  k_jumpf INITOP_L_AD1B
  k_return
INITOP_L_AD1B:
  k_ldl -2
  k_inc
  k_stl -2
  k_ldl -2
  k_ldri 7
  k_ult
  k_jumpt INITOP_L_ACA7
  k_ldla $F320
  k_jumpf INITOP_L_AD2D
  k_jump INITOP_L_AD61
INITOP_L_AD2D:
  k_ldl -4
  k_ldri 1
  k_eq
  k_jumpf INITOP_L_AD47
  k_pushib 126
  k_pushiw INITOP_D_D3F8
  k_pushi 3
  k_pushib 18
  k_pushib 24
  k_pushi 14
  k_pushi 1
  k_pushi 6
  k_callx syscall, 16  ; sys 6 tilemap_copy
  k_jump INITOP_L_AD61
INITOP_L_AD47:
  k_ldl -4
  k_ldri 3
  k_eq
  k_jumpf INITOP_L_AD61
  k_pushib 126
  k_pushi 0
  k_pushiw INITOP_D_CB8E
  k_pushi 2
  k_pushib 22
  k_pushiw $008F
  k_pushib 40
  k_pushi 0
  k_pushi 9
  k_callx syscall, 18  ; sys 9 metasprite_set
INITOP_L_AD61:
  k_ldl -4
  k_inc
  k_stl -4
  k_ldl -4
  k_ldri 15
  k_ult
  k_jumpt INITOP_L_ACA5
  k_return
; calls 3
INITOP_F_AD6B:
  k_func 0
  k_ldla $F320
  k_jumpf INITOP_L_AD76
INITOP_L_AD76:
  k_call INITOP_F_A245
  k_call INITOP_F_A611
  k_ldla $F320
  k_jumpf INITOP_L_AD82
INITOP_L_AD82:
  k_call INITOP_F_A998
  k_ldla $F320
  k_jumpf INITOP_L_AD8C
  k_return
INITOP_L_AD8C:
  k_return
; sys: oam_hide_all, wait_frames, brightness_set, hdma_effect_off, bg_map_base_set | calls 8
INITOP_F_AD8D:
  k_func 2
  k_pushi 0
  k_pushi 0
  k_callx bg_scroll_all, 4
  k_pushi 8
  k_callx syscall, 2  ; sys 8 oam_hide_all
  k_call bg_maps_clear_all
  k_ldli 0
  k_stla $F320
  k_call INITOP_F_9F8A
  k_call INITOP_F_AD6B
  k_pushi 1
  k_pushib 16
  k_callx syscall, 4  ; sys 16 wait_frames
  k_pushi 0
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_call sound_stop_gated
  k_pushib 74
  k_callx syscall, 2  ; sys 74 hdma_effect_off
  k_pushi 8
  k_callx syscall, 2  ; sys 8 oam_hide_all
  k_pushib 121
  k_pushi 3
  k_pushib 75
  k_callx syscall, 6  ; sys 75 bg_map_base_set
  k_call INITOP_F_A26F
  k_pushi 0
  k_callx INITOP_F_A86D, 2
  k_pushi 0
  k_pushi 0
  k_callx bg_scroll_all, 4
  k_call base_gfx_load
  k_pushi 15
  k_pushib 37
  k_callx syscall, 4  ; sys 37 brightness_set
  k_return
INITOP_L_ADE8:
  php
  sep #$20
.a8
  lda #$30
  sta f:$002125
  plp
  rtl
  .byte $00
INITOP_D_ADF4:
  .byte $1B
  .byte "R ", $1B, "E?", $00
  .byte $00
INITOP_D_ADFC:
  .byte "New Adventure", $00
INITOP_D_AE0A:
  .byte "Saved Game", $00
INITOP_D_AE15:
  .byte " Which one?", $00
INITOP_D_AE21:
  .byte "OK", $00
INITOP_D_AE24:
  .word INITOP_D_AE2E, INITOP_D_AE37, INITOP_D_AE3E, INITOP_D_AE44, INITOP_D_AE4C
INITOP_D_AE2E:
  .byte "Charisma", $00
INITOP_D_AE37:
  .byte "Wisdom", $00
INITOP_D_AE3E:
  .byte "Intel", $00
INITOP_D_AE44:
  .byte "Courage", $00
INITOP_D_AE4C:
  .byte "Strength", $00
INITOP_D_AE55:
  .byte "Enter name of hero", $00
INITOP_D_AE68:
  .byte "Cannot use that name", $1B, "W", $00
INITOP_D_AE7F:
  .byte "Is this ", $00
INITOP_D_AE88:
  .byte "Leon Franco", $00
INITOP_D_AE94:
  .byte "%s", $00
INITOP_D_AE97:
  .byte "%3d", $00
INITOP_D_AE9B:
  .byte "Bonus    %3d", $00
INITOP_D_AEA8:
  .byte "Is this ", $00
INITOP_D_AEB1:
  .byte "Please assign", $00
INITOP_D_AEBF:
  .byte "bonus points", $00
INITOP_D_AECC:
  .byte "%3d", $00
INITOP_D_AED0:
  .byte "%3d", $00
INITOP_D_AED4:
  .byte "%3d", $00
INITOP_D_AED8:
  .byte "%3d", $00
INITOP_D_AEDC:
  .byte "%3d", $00
INITOP_D_AEE0:
  .byte "%3d", $00
INITOP_D_AEE4:
  .byte "Is this ", $00
INITOP_D_AEED:
  .byte "Enter name of flagship", $00
INITOP_D_AF04:
  .byte "%s", $00
INITOP_D_AF07:
  .byte "Is this ", $00
INITOP_D_AF10:
  .byte "%3d", $00
INITOP_D_AF14:
  .byte "Ship: %s", $00
INITOP_D_AF1D:
  .byte "Is this ", $00
INITOP_D_AF26:
  .byte "No saved game", $1B, "W", $1B, "W", $00
INITOP_D_AF38:
  .byte "Loading game", $1B, "W", $00
INITOP_D_AF47:
  .byte $00
INITOP_D_AF48:
  .word $0000, $1911, $31D3, $3A37, $46BB, $573D, $4EFD, $573F  ; BGR555
  .word $2A37, $214E, $29D3, $56FB, $3A79, $46BB, $4EFD, $2884  ; BGR555
  .word $0000, $2800, $0059, $011F, $0000, $5FBF, $4F3B, $3AB7  ; BGR555
  .word $0000, $7F2A, $7FF7, $090E, $0000, $2A79, $473D, $7FFF  ; BGR555
  .word $0000, $31D3, $3237, $3A79, $46BB, $3A37, $46BB, $4EFD  ; BGR555
  .word $2A37, $31D3, $3A35, $3A79, $3A79, $46BB, $4EFD, $573F  ; BGR555
  .word $0000, $31D3, $3237, $3A79, $46BB, $3A37, $46BB, $4EFD  ; BGR555
  .word $2A37, $31D3, $3A35, $3A79, $3A79, $46BB, $4EFD, $573F  ; BGR555
  .byte $00, $00, $11, $19, $D3, $31, $37, $3A, $BB, $46, $3D, $57, $FD
  .byte "N?W7*N!"
  .byte $D3, $29, $FB, $56, $79, $3A, $BB, $46, $FD, $4E, $84, $28, $00, $00, $00
  .byte "(Y", $00
  .byte $1F, $01, $00, $00, $BF, $5F, $3B, $4F, $B7, $3A, $00, $00, $2A, $7F, $F7, $7F
  .byte $0E, $09, $00, $00
  .byte "y*=G"
  .byte $FF, $7F, $00, $00, $86, $6D, $64, $7E, $A0, $7E, $E0, $7E, $2A, $7F, $6E, $7F
  .byte $73, $7F, $46, $01, $13, $01, $D9, $01, $BD, $1A, $A6, $02, $2E, $0B, $F5, $13
  .byte $FD, $7F, $00, $00, $00
  .byte "(Y", $00
  .byte $1F, $01, $7F, $02, $CE, $39, $B5
  .byte "V9gd~*"
  .byte $7F, $F7, $7F, $0E, $09, $93, $19
  .byte "y*=G"
  .byte $FF, $7F, $00, $00, $00
  .byte "lY", $00
  .byte $1F, $01, $7F, $02, $CE, $39, $B5
  .byte "V9gd~*"
  .byte $7F, $F7, $7F, $0E, $09, $93, $19
  .byte "y*=G"
  .byte $FF, $7F
INITOP_D_B068:
  .word $0000, $6C00, $0059, $011F, $027F, $39CE, $56B5, $6739  ; BGR555
  .word $7E64, $7F2A, $7FF7, $090E, $1993, $2A79, $473D, $7FFF  ; BGR555
INITOP_D_B088:
  .word $0000, $6D86, $7E64, $7EA0, $7EE0, $7F2A, $7F6E, $7F73  ; BGR555
  .word $0146, $0113, $01D9, $1ABD, $02A6, $0B2E, $13F5, $7FFD  ; BGR555
INITOP_D_B0A8:
  .word $0000, $2800, $0059, $011F, $0000, $5FBF, $4F3B, $3AB7  ; BGR555
  .word $0000, $7F2A, $7FF7, $090E, $0000, $2A79, $473D, $7FFF  ; BGR555
INITOP_D_B0C8:
  .word $0000, $2080, $3100, $3980, $5620, $6EE0, $7FE0, $7FFF  ; BGR555
  .word $0000, $0004, $000A, $00D3, $0197, $3040, $7D00, $7FFF  ; BGR555
INITOP_D_B0E8:
  .word $0000, $00CC, $1993, $3A79, $573D, $4631, $5EF7, $7FFF  ; BGR555
  .word $2880, $4502, $5546, $5D88, $662C, $5671, $77FD, $56B5  ; BGR555
INITOP_D_B108:
  .byte $00, $00, $D3
  .byte "172y:"
  .byte $BB, $46, $37, $3A, $BB, $46, $FD, $4E, $37, $2A, $D3
  .byte "15:y:y:"
  .byte $BB, $46, $FD
  .byte "N?W", $00
  .byte $00, $CE, $31, $D7, $29, $39, $32, $BB, $3A, $37, $3A, $BB, $46, $FD, $4E, $35
  .byte $32, $D3
  .byte "9uN72y:"
  .byte $BB, $46, $FD
  .byte "N?_", $00
  .byte $00, $8C, $31, $97, $21, $D9, $29, $BB, $32, $35, $3A, $B9, $46, $FD
  .byte "N1F1N"
  .byte $F5, $56, $D5, $29, $77, $32, $BB, $3A, $FD, $4E, $7F, $67, $00, $00, $08, $29
  .byte $17, $11, $99, $19, $BD, $22, $33, $3A, $B7, $4E, $FB
  .byte "V.VnVu_"
  .byte $93, $21, $35, $2A, $BB, $32, $FD, $4E, $BF, $6F, $00, $00, $84, $28, $99, $08
  .byte $5B, $09, $7F, $12, $D1, $39, $B5
  .byte "V9_hn"
  .byte $EC, $6E, $B7, $6F, $51, $19, $D3
  .byte "!y*=G"
  .byte $FF, $77
INITOP_D_B1A8:
  .word $0000, $2800, $0059, $011F, $027F, $39CE, $56B5, $6739  ; BGR555
  .word $7E64, $7F2A, $7FF7, $090E, $1993, $2A79, $473D, $7FFF  ; BGR555
INITOP_D_B1C8:
  .word $0000, $6EF7, $394A, $4FFF, $0000, $0000, $0000, $0000  ; BGR555
  .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $7FFF  ; BGR555
INITOP_D_B1E8:
  .word $0000, $0842, $1099, $1091, $108C, $56B5, $6F7B, $7FFF  ; BGR555
  .word $2108, $18C6, $1908, $033F, $0B7F, $33BF, $57BF, $7FFF  ; BGR555
INITOP_D_B208:
  .byte $00, $80
INITOP_D_B20A:
  .byte $A3, $8B
INITOP_D_B20C:
  .byte $B5, $B5
INITOP_D_B20E:
  .byte $11, $CE
INITOP_D_B210:
  .byte $60, $E4
INITOP_D_B212:
  .byte $60, $E6
INITOP_D_B214:
  .byte $DA, $F3
INITOP_D_B216:
  .byte $56, $C7, $5A, $C7, $5E, $C7, $62, $C7, $66, $C7, $6A, $C7, $6E, $C7
INITOP_D_B224:
  .byte $9A, $C7, $C2, $C7, $72, $C7, $9A, $C7, $C2, $C7, $72, $C7, $9A, $C7, $B0, $CD
  .byte $B0, $CD, $B0, $CD, $B0, $CD, $B4, $CD, $B8, $CD, $BC, $CD, $C0, $CD, $C4, $CD
  .byte $C8, $CD, $CC, $CD, $D0, $CD, $D4, $CD, $DA, $CD, $DE, $CD, $E2, $CD, $E6, $CD
  .byte $EA, $CD, $EE, $CD, $F2, $CD, $F6, $CD, $B0, $CD, $B0, $CD, $B0, $CD, $B0, $CD
  .byte $FA, $CD, $F2, $CD, $EE, $CD, $FE, $CD, $02, $CE, $06, $CE, $0A, $CE, $0E, $CE
  .byte $12, $CE, $18, $CE, $1C, $CE, $20, $CE, $24, $CE, $28, $CE, $BC, $CD, $B8, $CD
  .byte $2C, $CE, $30, $CE, $38, $CE, $40, $CE, $48, $CE
INITOP_D_B28E:
  .byte $50, $CE, $C0, $CE, $30, $CF, $A0, $CF, $10, $D0, $80, $D0, $F0, $D0, $60, $D1
  .byte $D0, $D1
INITOP_D_B2A0:
  .byte $00, $0C, $08, $00
INITOP_D_B2A4:
  .byte $D0, $B2, $D5, $B2, $06, $B3, $3E, $B3, $75, $B3, $AD, $B3, $B2, $B3, $EE, $B3
  .byte $23, $B4, $5A, $B4, $5F, $B4, $92, $B4, $C7, $B4, $FD, $B4, $35, $B5, $6C, $B5
  .byte $A2, $B5, $A7, $B5, $E1, $B5, $1B, $B6, $53, $B6, $8C, $B6, $1B, $50, $1B, $57
  .byte $00
  .byte "I am ", $1B, "S.", $1B, "W", $0A, "My ancestors were", $0A, "nobles, but now I", $1B, "W", $00
  .byte "toil as a trader", $0A, "in Lisbon.", $1B, "W Over", $0A, "the last 100 years", $1B, "W"
  .byte $00
  .byte "Portugal, my home,", $0A, "has prospered as", $0A, "new sea routes", $1B, "W", $1B, "X"
  .byte $00
  .byte "opened, yet I have", $0A, "struggled while", $0A, "others profited.", $1B, "W", $1B, "X"
  .byte $00
  .byte $1B, $50, $1B, $57, $00
  .byte "Ah Christiana-", $1B, "W our", $0A, "fair Princess!", $1B, "W Her", $0A, "beauty takes my"
  .byte $1B, "W", $00
  .byte "breath away.", $1B, "W Her", $0A, "father wishes to", $0A, "marry her to a", $1B, "W", $00
  .byte "Spaniard who will", $0A, "succeed him as", $0A, "King of Portugal.", $1B, "W", $1B, "W"
  .byte $00
  .byte $1B, $50, $1B, $57, $00
  .byte "This is my partner", $0A, "and friend, the", $0A, "old sailor.", $1B, "W", $1B, "W", $00
  .byte "One year ago he", $0A, "sailed for India", $0A, "with my father in", $1B, "W", $00
  .byte "hopes of restoring", $0A, "my family to", $0A, "nobility.", $1B, "W Yet, as", $1B, "W"
  .byte $00
  .byte "they sailed home a", $0A, "great storm swept", $0A, "them out to sea,", $1B, "W", $00
  .byte "killing my father.", $1B, "W", $0A, "The old sailor", $0A, "survived to tell", $1B, "W"
  .byte $00
  .byte "me his last words:", $1B, "W", $0A, $22, "Never give up", $0A, "your dreams!", $22, $1B, "W"
  .byte $1B, "W", $00
  .byte $1B, $50, $1B, $57, $00
  .byte "His words gave me", $0A, "strength.", $1B, "W I began", $0A, "to prepare my own", $1B
  .byte "W", $00
  .byte "voyage.", $1B, "W I used my", $0A, "savings for a ship", $0A, "I call the ", $1B, "F."
  .byte $1B, "W", $1B, "W", $00
  .byte "And with the help", $0A, "of the old sailor", $0A, "I started trading", $1B, "W", $00
  .byte "with nearby ports.", $1B, "W", $0A, "I knew that in", $0A, "time I would build", $1B
  .byte "W", $00
  .byte "a great fleet and", $0A, "seek adventure in", $0A, "Uncharted Waters.", $1B, "W", $1B
  .byte "W", $1B, "W", $00
INITOP_D_B6C8:
  .word $0000, $6EF7, $394A, $4FFF, $0000, $0000, $0000, $0000  ; BGR555
  .word $0000, $0000, $0000, $0000, $0000, $0000, $0000, $7FFF  ; BGR555
  .byte $00, $00, $5F, $08, $5F, $08, $5F, $08, $5F, $08, $5B, $08, $57, $08, $F7, $6E
  .byte $57, $08, $57, $08, $00, $00, $5B, $08, $57, $08, $57, $08, $57, $08, $FF, $7F
  .byte $00, $00, $5F, $08, $DF, $08, $DF, $08, $DF, $08, $DF, $18, $5F, $09, $F7, $6E
  .byte $DF, $09, $DF, $09, $00, $00, $5F, $09, $DF, $09, $DF, $09, $DF, $09, $FF, $7F
  .byte $00, $00, $DF, $09, $DF, $09, $DF, $19, $DF, $29, $DF, $09, $DF, $19, $F7, $6E
  .byte $7F, $1B, $7F, $1B, $00, $00, $7F, $1A, $FF, $0A, $7F, $1B, $7F, $1B, $FF, $7F
  .byte $00, $00, $DF, $09, $DF, $19, $DF, $29, $7F, $3A, $DF, $19, $7F, $2A, $F7, $6E
  .byte $FF, $33, $FF, $33, $00, $00, $FF, $2A, $7F, $2B, $FF, $33, $FF, $33, $FF, $7F
  .byte $00, $00, $DF, $19, $DF, $29, $7F, $3A, $FF, $4E, $7F, $2A, $FF, $2A, $F7, $6E
  .byte $FF, $7F, $FF, $7F, $00, $00, $FF, $2A, $7F, $5F, $FF, $7F, $FF, $7F, $FF, $7F
  .byte $00, $00, $5F, $08, $DF, $08, $DF, $08, $DF, $08, $DB, $39, $DB, $19, $F7, $6E
  .byte $DF, $09, $DF, $09, $00, $00, $5F, $09, $DF, $09, $DF, $09, $DF, $09, $FF, $7F
  .byte $00, $00, $5F, $08, $5F, $08, $5F, $08, $5F, $08
  .byte "[){:"
  .byte $F7, $6E, $5F, $08, $5F, $08, $00, $00, $5F, $09, $DF, $39, $5F, $29, $DB, $39
  .byte $FF, $7F, $00, $00, $5F, $08, $5F, $08, $5F, $08, $5F, $08, $5B, $29, $DB
  .byte "9s^_"
  .byte $08, $5F, $08, $00, $00, $5F, $09, $DF, $39, $5F, $29, $DB, $39, $FF, $7F, $00
  .byte $00, $5F, $08, $5F, $08, $5F, $08, $5F, $08, $5B, $29, $D7, $39, $CE, $4D, $5F
  .byte $08, $5F, $08, $00, $00, $5B, $29, $D7, $39, $5B, $29, $D7, $39, $FF, $7F, $00
  .byte $00, $5F, $08, $5F, $08, $5F, $08, $5F, $08, $5B, $10, $57, $08, $4A, $39, $5F
  .byte $08, $5F, $08, $00, $00, $5B, $08, $57, $08, $5B, $08, $57, $08, $FF, $7F, $00
  .byte $00, $5F, $08, $5F, $08, $5F, $08, $5F, $08, $57, $08, $4E, $08, $C6, $28, $5F
  .byte $08, $5F, $08, $00, $00, $57, $08, $4E, $08, $57, $08, $4E, $08, $FF, $7F
INITOP_D_B848:
  .word $0000, $7F7B, $6EF7, $66B5, $5E73, $394A, $4DCE, $458C  ; BGR555
  .word $1955, $2884, $394A, $394A, $394A, $394A, $6EF7, $7FFF  ; BGR555
  .byte $00, $00, $7B, $7F, $F7, $6E, $B5
  .byte "fs^J9"
  .byte $CE, $4D, $8C, $45, $55, $19, $00, $10
  .byte "J9J9J9J9"
  .byte $F7, $6E, $FF, $7F, $00, $00, $7B, $7F, $F7, $6E, $B5
  .byte "fs^J9"
  .byte $CE, $4D, $8C, $45, $55, $19, $00, $10, $42, $18
  .byte "J9J9J9"
  .byte $F7, $6E, $FF, $7F, $00, $00, $7B, $7F, $F7, $6E, $B5
  .byte "fs^J9"
  .byte $CE, $4D, $8C, $45, $55, $19, $00, $10, $42, $18, $84
  .byte " J9J9"
  .byte $F7, $6E, $FF, $7F, $00, $00, $7B, $7F, $F7, $6E, $B5
  .byte "fs^J9"
  .byte $CE, $4D, $8C, $45, $55, $19, $00, $10, $42, $18, $84, $20, $C6, $28, $4A, $39
  .byte $F7, $6E, $FF, $7F, $00, $00, $7B, $7F, $F7, $6E, $B5
  .byte "fs^J9"
  .byte $CE, $4D, $8C, $45, $55, $19, $00, $10, $42, $18, $84, $20, $C6, $28, $08, $31
  .byte $F7, $6E, $FF, $7F, $00, $00, $7B, $7F, $F7, $6E, $B5
  .byte "fs^J9"
  .byte $CE, $4D, $8C, $45, $55, $19, $00, $20, $42, $18, $84, $20, $C6, $28, $08, $31
  .byte $F7, $6E, $FF, $7F, $00, $00, $7B, $7F, $F7, $6E, $B5
  .byte "fs^J9"
  .byte $CE, $4D, $8C, $45, $55, $19, $00, $38, $42, $30, $84, $20, $C6, $28, $08, $31
  .byte $F7, $6E, $FF, $7F, $00, $00, $7B, $7F, $F7, $6E, $B5
  .byte "fs^J9"
  .byte $CE, $4D, $8C, $45, $55, $19, $00, $4C, $46, $38, $84, $20, $C6, $28, $08, $31
  .byte $F7, $6E, $FF, $7F, $00, $00, $7B, $7F, $F7, $6E, $B5
  .byte "fs^J9"
  .byte $CE, $4D, $8C, $45, $55, $19, $06, $64, $48, $4C, $84, $28, $C6, $30, $08, $39
  .byte $F7, $6E, $FF, $7F, $00, $00, $7B, $7F, $F7, $6E, $B5, $66, $73, $5E, $08, $31
  .byte $CE, $4D, $8C, $45, $55, $19, $84, $28, $08, $31, $08, $31, $08, $31, $08, $31
  .byte $F7, $6E, $FF, $7F, $00, $00, $7B, $7F, $F7, $6E, $B5, $66, $73, $5E, $C6, $28
  .byte $CE, $4D, $8C, $45, $55, $19, $84, $28, $C6, $28, $C6, $28, $C6, $28, $C6, $28
  .byte $F7, $6E, $FF, $7F, $00, $00, $7B, $7F, $F7, $6E, $B5, $66, $73, $5E, $84, $20
  .byte $CE, $4D, $8C, $45, $55, $19, $42, $18, $84, $20, $84, $20, $84, $20, $84, $20
  .byte $F7, $6E, $FF, $7F
INITOP_D_B9E8:
  .word $0000, $7F7B, $6EF7, $66B5, $5E73, $0000, $4DCE, $458C  ; BGR555
  .word $1955, $0000, $0000, $0000, $0000, $0000, $6EF7, $7FFF  ; BGR555
  .byte $00, $00, $01, $00, $02, $00, $03, $00, $04, $00, $03, $00, $02, $00, $05, $00
  .byte $06, $00, $06, $00, $07, $00, $08, $00, $09, $00, $0A, $00
INITOP_D_BA24:
  .byte $84, $62, $FC, $62, $74, $63, $EC
  .byte "cdd"
INITOP_D_BA2E:
  .byte $1B, "H", $00
INITOP_D_BA31:
  .byte $0A, $00
INITOP_D_BA33:
  .byte $1B, $43, $30, $1B
  .byte "R'", $1B, "=.'", $00
INITOP_D_BA3E:
  .byte $3F, $FF, $00, $B0, $80, $88, $78, $90, $70, $98, $68, $A0, $60, $A8, $58, $B0
  .byte $50, $B8, $4C, $BC, $48, $C0, $44, $C4, $40, $C8, $3F, $C9, $3D, $CB, $3B, $CD
  .byte $39, $CF, $38, $D0, $37, $D1, $36, $D2, $35, $D3, $34, $D4, $33, $D5, $32, $D6
  .byte $31, $D7, $30, $D8, $2F, $D9, $31, $D7, $32, $D6, $33, $D5, $34, $D4, $35, $D3
  .byte $36, $D2, $37, $D1, $38, $D0, $39, $CF, $3B, $CD, $3D, $CB, $3F, $C9, $40, $C8
  .byte $44, $C4, $48, $C0, $4C, $BC, $50, $B8, $58, $B0, $60, $A8, $68, $A0, $70, $98
  .byte $78, $90, $80, $88, $80, $FF, $00, $00
INITOP_D_BAA6:
  .byte $01, $0C, $01, $0C, $01, $0C, $01, $0C, $02, $0C, $03, $0C, $04, $0C, $01, $0C
  .byte $01, $0C, $01, $0C, $01, $0C, $01, $0C, $01, $0C, $05, $0C, $06, $0C, $07, $0C
  .byte $08, $0C, $09, $0C, $01, $0C, $01, $0C, $01, $0C, $01, $0C, $0A, $0C, $0B, $0C
  .byte $0C, $0C, $0D, $0C, $0E, $0C, $0F, $0C, $01, $0C, $01, $0C, $01, $0C, $01, $0C
  .byte $10, $0C, $11, $0C, $12, $0C, $13, $0C, $14, $0C, $15, $0C, $01, $0C, $01, $0C
  .byte $01, $0C, $16, $0C, $17, $0C, $18, $0C, $19, $0C, $1A, $0C, $1B, $0C, $1C, $0C
  .byte $1D, $0C, $01, $0C, $01, $0C, $1E, $0C, $1F, $0C, $20, $0C, $21, $0C, $22, $0C
  .byte $23, $0C, $24, $0C, $25, $0C, $01, $0C, $01, $0C, $26, $0C, $27, $0C, $28, $0C
  .byte $29, $0C, $2A, $0C, $2B, $0C, $2C, $0C, $2D, $0C, $2E, $0C, $2F, $0C, $30, $0C
  .byte $31, $0C, $32, $0C, $33, $0C, $34, $0C, $35, $0C, $36, $0C, $37, $0C, $01, $0C
  .byte $38, $0C, $39, $0C, $3A, $0C, $3B, $0C, $3C, $0C, $3D, $0C, $3E, $0C, $3F, $0C
  .byte $40, $0C, $01, $0C, $01, $0C, $41, $0C, $42, $0C, $43, $0C, $44, $0C, $45, $0C
  .byte $46, $0C, $47, $0C, $48, $0C, $01, $0C, $01, $0C, $01, $0C, $49, $0C, $4A, $0C
  .byte $4B, $0C, $4C, $0C, $4D, $0C, $4E, $0C, $4F, $0C, $01, $0C, $01, $0C, $50, $0C
  .byte $51, $0C, $52, $0C, $53, $0C, $54, $0C, $55, $0C, $56, $0C, $57, $0C, $58, $0C
INITOP_D_BB96:
  .byte $CE, $08, $CF, $08, $D0, $08, $D1, $08, $D2, $08, $D3, $08, $D4, $08, $D3, $08
  .byte $D5, $08, $D6, $08, $D3, $08, $D3, $08, $D3, $08, $D3, $08, $D3, $08, $D3, $08
  .byte $D3, $08, $D7, $08, $D3, $08, $D8, $08, $D9, $08, $DA, $08, $DB, $08, $DC, $08
  .byte $DD, $08, $DE, $08, $DF, $08, $E0, $08, $E1, $08, $E2, $08, $E3, $08, $CE, $08
  .byte $CE, $08, $E4, $08, $E5, $08, $E6, $08, $E7, $08, $E8, $08, $E9, $08, $EA, $08
  .byte $EB, $08, $EC, $08, $ED, $08, $EE, $08, $EF, $08, $F0, $08, $F1, $08, $F2, $08
  .byte $F3, $08, $F4, $08, $F5, $08, $F6, $08, $F7, $08, $F8, $08, $F9, $08, $FA, $08
  .byte $FB, $08, $FC, $08, $FD, $08, $FE, $08, $FF, $08, $00, $09, $01, $09, $CE, $08
  .byte $CE, $08, $02, $09, $03, $09, $04, $09, $05, $09, $06, $09, $07, $09, $08, $09
  .byte $09, $09, $0A, $09, $0B, $09, $0C, $09, $0D, $09, $0E, $09, $0F, $09, $10, $09
  .byte $11, $09, $12, $09, $13, $09, $14, $09, $15, $09, $16, $09, $17, $09, $18, $09
  .byte $19, $09, $1A, $09, $1B, $09, $1C, $09, $1D, $09, $1E, $09, $1F, $09, $CE, $08
  .byte $CE, $08, $20, $09, $21, $09, $22, $09, $23, $09, $24, $09, $25, $09, $26, $09
  .byte $27, $09, $28, $09, $D3, $08, $29, $09, $2A, $09, $2B, $09, $2C, $09, $2D, $09
  .byte $2E, $09, $2F, $09, $30, $09, $31, $09, $32, $09, $33, $09, $34, $09, $35, $09
  .byte $36, $09, $37, $09, $38, $09, $39, $09, $3A, $09, $3B, $09, $3C, $09, $CE, $08
  .byte $CE, $08, $3D, $09, $3E, $09, $3F, $09, $40, $09, $41, $09, $42, $09, $43, $09
  .byte $44, $09, $45, $09, $46, $09, $47, $09, $48, $09, $49, $09, $4A, $09, $4B, $09
  .byte $4C, $09, $4D, $09, $4E, $09, $D3, $08, $4F, $09, $50, $09, $51, $09, $D3, $08
  .byte $D3, $08, $52, $09, $53, $09, $54, $09, $55, $09, $56, $09, $57, $09, $CE, $08
  .byte $CE, $08, $58, $09, $59, $09, $5A, $09, $5B, $09, $D3, $08, $5C, $09, $5D, $09
  .byte $5E, $09, $5F, $09, $60, $09, $61, $09, $D3, $08, $D3, $08, $62, $09, $63, $09
  .byte $64, $09, $65, $09, $D3, $08, $D3, $08, $66, $09, $67, $09, $68, $09, $D3, $08
  .byte $D3, $08, $D3, $08, $69, $09, $6A, $09, $6B, $09, $6C, $09, $6D, $09, $CE, $08
  .byte $CE, $08, $6E, $09, $6F, $09, $70, $09, $71, $09, $72, $09, $73, $09, $74, $09
  .byte $75, $09, $76, $09, $77, $09, $78, $09, $79, $09, $7A, $09, $7B, $09, $7C, $09
  .byte $7D, $09, $D3, $08, $D3, $08, $D3, $08, $52, $09, $7E, $09, $7F, $09, $80, $09
  .byte $D3, $08, $D3, $08, $81, $09, $82, $09, $83, $09, $84, $09, $85, $09, $86, $09
  .byte $CE, $08, $87, $09, $88, $09, $89, $09, $8A, $09, $8B, $09, $8C, $09, $8D, $09
  .byte $8E, $09, $8F, $09, $90, $09, $91, $09, $92, $09, $93, $09, $94, $09, $95, $09
  .byte $D3, $08, $D3, $08, $D3, $08, $D3, $08, $D3, $08, $96, $09, $97, $09, $98, $09
  .byte $99, $09, $D3, $08, $9A, $09, $9B, $09, $9C, $09, $9D, $09, $9E, $09, $CE, $08
  .byte $CE, $08, $9F, $09, $A0, $09, $A1, $09, $A2, $09, $A3, $09, $A4, $09, $A5, $09
  .byte $A6, $09, $A7, $09, $A8, $09, $A9, $09, $AA, $09, $AB, $09, $AC, $09, $D3, $08
  .byte $D3, $08, $D3, $08, $D3, $08, $D3, $08, $AD, $09, $AE, $09, $AF, $09, $B0, $09
  .byte $B1, $09, $52, $09, $B2, $09, $B3, $09, $B4, $09, $B5, $09, $B6, $09, $CE, $08
  .byte $CE, $08, $B7, $09, $B8, $09, $B9, $09, $BA, $09, $BB, $09, $BC, $09, $BD, $09
  .byte $BE, $09, $D3, $08, $BF, $09, $C0, $09, $C1, $09, $C2, $09, $C3, $09, $C4, $09
  .byte $C5, $09, $D3, $08, $D3, $08, $D3, $08, $C6, $09, $C7, $09, $C8, $09, $C9, $09
  .byte $CA, $09, $D3, $08, $52, $09, $CB, $09, $CC, $09, $D3, $08, $CD, $09, $CE, $08
  .byte $CE, $08, $CE, $09, $CF, $09, $D0, $09, $D1, $09, $D2, $09, $D3, $09, $D4, $09
  .byte $D3, $08, $D5, $09, $D6, $09, $D7, $09, $D8, $09, $D9, $09, $DA, $09, $DB, $09
  .byte $DC, $09, $DD, $09, $D3, $08, $D3, $08, $DE, $09, $DF, $09, $E0, $09, $E1, $09
  .byte $E2, $09, $E3, $09, $D3, $08, $E4, $09, $E5, $09, $D3, $08, $E6, $09, $CE, $08
  .byte $CE, $08, $E7, $09, $E8, $09, $E9, $09, $EA, $09, $EB, $09, $EC, $09, $ED, $09
  .byte $EE, $09, $EF, $09, $F0, $09, $F1, $09, $F2, $09, $F3, $09, $F4, $09, $F5, $09
  .byte $F6, $09, $F7, $09, $F8, $09, $D3, $08, $F9, $09, $FA, $09, $FB, $09, $FC, $09
  .byte $FD, $09, $FE, $09, $FF, $09, $00, $0A, $01, $0A, $02, $0A, $03, $0A, $CE, $08
  .byte $CE, $08, $04, $0A, $05, $0A, $06, $0A, $07, $0A, $08, $0A, $09, $0A, $0A, $0A
  .byte $0B, $0A, $0C, $0A, $D3, $08, $D3, $08, $D3, $08, $D3, $08, $D3, $08, $0D, $0A
  .byte $0E, $0A, $0F, $0A, $D3, $08, $10, $0A, $11, $0A, $12, $0A, $13, $0A, $14, $0A
  .byte $15, $0A, $16, $0A, $17, $0A, $18, $0A, $19, $0A, $1A, $0A, $1B, $0A, $CE, $08
  .byte $CE, $08, $1C, $0A, $1D, $0A, $1E, $0A, $1F, $0A, $20, $0A, $21, $0A, $22, $0A
  .byte $23, $0A, $24, $0A, $25, $0A, $26, $0A, $27, $0A, $28, $0A, $EC, $08, $D3, $08
  .byte $29, $0A, $2A, $0A, $2B, $0A, $2C, $0A, $2D, $0A, $2E, $0A, $2F, $0A, $D3, $08
  .byte $D3, $08, $30, $0A, $31, $0A, $32, $0A, $D3, $08, $33, $0A, $34, $0A, $CE, $08
  .byte $CE, $08, $35, $0A, $36, $0A, $37, $0A, $38, $0A, $39, $0A, $3A, $0A, $3B, $0A
  .byte $3C, $0A, $3D, $0A, $3E, $0A, $3F, $0A, $40, $0A, $41, $0A, $42, $0A, $43, $0A
  .byte $44, $0A, $45, $0A, $46, $0A, $47, $0A, $48, $0A, $49, $0A, $4A, $0A, $4B, $0A
  .byte $D3, $08, $D3, $08, $D3, $08, $4C, $0A, $4D, $0A, $4E, $0A, $4F, $0A, $CE, $08
  .byte $CE, $08, $50, $0A, $51, $0A, $D3, $08, $52, $0A, $53, $0A, $54, $0A, $55, $0A
  .byte $D3, $08, $56, $0A, $57, $0A, $58, $0A, $D3, $08, $59, $0A, $5A, $0A, $5B, $0A
  .byte $5C, $0A, $5D, $0A, $5E, $0A, $5F, $0A, $D3, $08, $60, $0A, $61, $0A, $62, $0A
  .byte $D3, $08, $D3, $08, $D3, $08, $63, $0A, $64, $0A, $65, $0A, $66, $0A, $CE, $08
  .byte $CE, $08, $67, $0A, $68, $0A, $D3, $08, $69, $0A, $6A, $0A, $6B, $0A, $6C, $0A
  .byte $6D, $0A, $6E, $0A, $6F, $0A, $D3, $08, $D3, $08, $70, $0A, $71, $0A, $72, $0A
  .byte $73, $0A, $74, $0A, $D3, $08, $75, $0A, $D3, $08, $D3, $08, $D3, $08, $76, $0A
  .byte $77, $0A, $78, $0A, $79, $0A, $7A, $0A, $7B, $0A, $7C, $0A, $7D, $0A, $CE, $08
  .byte $CE, $08, $7E, $0A, $7F, $0A, $80, $0A, $81, $0A, $82, $0A, $83, $0A, $84, $0A
  .byte $85, $0A, $86, $0A, $87, $0A, $D3, $08, $88, $0A, $89, $0A, $8A, $0A, $8B, $0A
  .byte $8C, $0A, $D3, $08, $D3, $08, $D3, $08, $8D, $0A, $8E, $0A, $D3, $08, $8F, $0A
  .byte $90, $0A, $91, $0A, $92, $0A, $93, $0A, $94, $0A, $95, $0A, $96, $0A, $CE, $08
  .byte $CE, $08, $97, $0A, $98, $0A, $99, $0A, $9A, $0A, $9B, $0A, $9C, $0A, $9D, $0A
  .byte $9E, $0A, $9F, $0A, $A0, $0A, $A1, $0A, $D6, $08, $D3, $08, $A2, $0A, $D3, $08
  .byte $D3, $08, $D3, $08, $D3, $08, $D3, $08, $A3, $0A, $A4, $0A, $A5, $0A, $A6, $0A
  .byte $A7, $0A, $A8, $0A, $A9, $0A, $AA, $0A, $AB, $0A, $AC, $0A, $AD, $0A, $CE, $08
  .byte $CE, $08, $AE, $0A, $AF, $0A, $B0, $0A, $36, $09, $D3, $08, $B1, $0A, $B2, $0A
  .byte $B3, $0A, $B4, $0A, $B5, $0A, $B6, $0A, $B5, $09, $B7, $0A, $B8, $0A, $D3, $08
  .byte $D3, $08, $D3, $08, $D3, $08, $D3, $08, $B9, $0A, $BA, $0A, $BB, $0A, $D2, $08
  .byte $BC, $0A, $BD, $0A, $BE, $0A, $BF, $0A, $C0, $0A, $C1, $0A, $C2, $0A, $CE, $08
  .byte $CE, $08, $C3, $0A, $C4, $0A, $C5, $0A, $C6, $0A, $D3, $08, $C7, $0A, $C8, $0A
  .byte $D3, $08, $C9, $0A, $CA, $0A, $CB, $0A, $CC, $0A, $8C, $0A, $CD, $0A, $D3, $08
  .byte $D3, $08, $CE, $0A, $CF, $0A, $D0, $0A, $F1, $08, $D1, $0A, $D3, $08, $D2, $0A
  .byte $D3, $0A, $D4, $0A, $D3, $08, $D5, $0A, $D3, $08, $D6, $0A, $D7, $0A, $CE, $08
  .byte $CE, $08, $D8, $0A, $D9, $0A, $DA, $0A, $DB, $0A, $EC, $08, $DC, $0A, $DD, $0A
  .byte $DE, $0A, $DF, $0A, $E0, $0A, $E1, $0A, $E2, $0A, $E3, $0A, $E4, $0A, $E5, $0A
  .byte $E6, $0A, $E7, $0A, $E8, $0A, $E9, $0A, $D3, $08, $D3, $08, $D3, $08, $EA, $0A
  .byte $EB, $0A, $EC, $0A, $ED, $0A, $EE, $0A, $EF, $0A, $F0, $0A, $F1, $0A, $CE, $08
  .byte $CE, $08, $F2, $0A, $F3, $0A, $F4, $0A, $F5, $0A, $D3, $08, $F6, $0A, $D3, $08
  .byte $F7, $0A, $F8, $0A, $F9, $0A, $D3, $08, $D3, $08, $FA, $0A, $FB, $0A, $FC, $0A
  .byte $FD, $0A, $FE, $0A, $FF, $0A, $00, $0B, $01, $0B, $02, $0B, $03, $0B, $D3, $08
  .byte $D3, $08, $04, $0B, $D3, $08, $D3, $08, $05, $0B, $06, $0B, $07, $0B, $CE, $08
  .byte $CE, $08, $08, $0B, $09, $0B, $0A, $0B, $0B, $0B, $0C, $0B, $0D, $0B, $0E, $0B
  .byte $0F, $0B, $10, $0B, $11, $0B, $12, $0B, $13, $0B, $14, $0B, $15, $0B, $16, $0B
  .byte $17, $0B, $D3, $08, $18, $0B, $19, $0B, $D3, $08, $D3, $08, $D3, $08, $D3, $08
  .byte $D3, $08, $D3, $08, $04, $0B, $1A, $0B, $1B, $0B, $1C, $0B, $1D, $0B, $CE, $08
  .byte $CE, $08, $1E, $0B, $1F, $0B, $20, $0B, $21, $0B, $22, $0B, $23, $0B, $24, $0B
  .byte $25, $0B, $26, $0B, $27, $0B, $28, $0B, $29, $0B, $2A, $0B, $2B, $0B, $2C, $0B
  .byte $2D, $0B, $2E, $0B, $2F, $0B, $30, $0B, $D3, $08, $31, $0B, $32, $0B, $33, $0B
  .byte $34, $0B, $D3, $08, $35, $0B, $36, $0B, $37, $0B, $38, $0B, $39, $0B, $CE, $08
  .byte $CE, $08, $3A, $0B, $3B, $0B, $3C, $0B, $3D, $0B, $3E, $0B, $3F, $0B, $40, $0B
  .byte $D3, $08, $41, $0B, $42, $0B, $43, $0B, $44, $0B, $45, $0B, $46, $0B, $47, $0B
  .byte $D3, $08, $48, $0B, $49, $0B, $4A, $0B, $4B, $0B, $4C, $0B, $4D, $0B, $4E, $0B
  .byte $D3, $08, $D3, $08, $D3, $08, $D3, $08, $4F, $0B, $50, $0B, $51, $0B, $CE, $08
  .byte $CE, $08, $52, $0B, $53, $0B, $54, $0B, $55, $0B, $56, $0B, $57, $0B, $58, $0B
  .byte $59, $0B, $5A, $0B, $5B, $0B, $D3, $08, $D3, $08, $D3, $08, $D3, $08, $D3, $08
  .byte $D3, $08, $5C, $0B, $5D, $0B, $5E, $0B, $5F, $0B, $60, $0B, $61, $0B, $62, $0B
  .byte $63, $0B, $64, $0B, $65, $0B, $66, $0B, $67, $0B, $68, $0B, $69, $0B, $CE, $08
  .byte $CE, $08, $6A, $0B, $6B, $0B, $6C, $0B, $6D, $0B, $6E, $0B, $6F, $0B, $70, $0B
  .byte $71, $0B, $72, $0B, $73, $0B, $74, $0B, $75, $0B, $75, $0B, $75, $0B, $76, $0B
  .byte $77, $0B, $75, $0B, $75, $0B, $78, $0B, $79, $0B, $7A, $0B, $7B, $0B, $7C, $0B
  .byte $7D, $0B, $7E, $0B, $7F, $0B, $80, $0B, $81, $0B, $82, $0B, $83, $0B, $CE, $08
INITOP_D_C296:
  .byte $CE, $08, $CE, $08, $CE, $08, $CE, $08, $CF, $08, $D0, $08, $D1, $08, $D2, $08
  .byte $D3, $08, $D4, $08, $CE, $08, $D5, $08, $D6, $08, $D7, $08, $D8, $08, $D9, $08
  .byte $DA, $08, $DB, $08, $DC, $08, $DD, $08, $DE, $08, $DF, $08, $E0, $08, $E1, $08
  .byte $E2, $08, $E3, $08, $DE, $08, $E4, $08, $E5, $08, $CE, $08, $CE, $08, $CE, $08
  .byte $E6, $08, $E7, $08, $E8, $08, $E9, $08, $EA, $08, $EB, $08, $EB, $08, $EB, $08
  .byte $EB, $08, $EC, $08, $ED, $08, $EE, $08, $EF, $08, $F0, $08, $F1, $08, $F2, $08
  .byte $F3, $08, $F4, $08, $F5, $08, $F6, $08, $F7, $08, $F8, $08, $DE, $08, $F9, $08
  .byte $FA, $08, $FB, $08, $FC, $08, $FD, $08, $FE, $08, $FF, $08, $00, $09, $01, $09
  .byte $EB, $08, $EB, $08, $02, $09, $03, $09, $04, $09, $EB, $08, $EB, $08, $EB, $08
  .byte $05, $09, $06, $09, $07, $09, $EB, $08, $08, $09, $09, $09, $0A, $09, $0B, $09
  .byte $CE, $08, $0C, $09, $0D, $09, $0E, $09, $0F, $09, $10, $09, $11, $09, $12, $09
  .byte $CE, $08, $CE, $08, $13, $09, $14, $09, $EB, $08, $15, $09, $16, $09, $17, $09
  .byte $18, $09, $19, $09, $EB, $08, $EB, $08, $EB, $08, $1A, $09, $1B, $09, $EB, $08
  .byte $1C, $09, $1D, $09, $EB, $08, $1E, $09, $1F, $09, $20, $09, $21, $09, $22, $09
  .byte $23, $09, $24, $09, $25, $09, $26, $09, $CE, $08, $CE, $08, $CE, $08, $CE, $08
  .byte $CE, $08, $27, $09, $28, $09, $29, $09, $2A, $09, $2B, $09, $EB, $08, $EB, $08
  .byte $2C, $09, $2D, $09, $2E, $09, $2F, $09, $30, $09, $DE, $08, $31, $09, $32, $09
  .byte $33, $09, $34, $09, $35, $09, $36, $09, $37, $09, $38, $09, $39, $09, $3A, $09
  .byte $3B, $09, $CE, $08, $CE, $08, $3C, $09, $3D, $09, $CE, $08, $CE, $08, $CE, $08
  .byte $CE, $08, $CE, $08, $CE, $08, $3E, $09, $3F, $09, $40, $09, $41, $09, $42, $09
  .byte $43, $09, $44, $09, $0A, $09, $45, $09, $46, $09, $47, $09, $48, $09, $49, $09
  .byte $4A, $09, $4B, $09, $CE, $08, $4C, $09, $4D, $09, $4E, $09, $4F, $09, $50, $09
  .byte $51, $09, $52, $09, $53, $09, $54, $09, $55, $09, $56, $09, $57, $09, $58, $09
  .byte $59, $09, $5A, $09, $CE, $08, $5B, $09, $5C, $09, $5D, $09, $5E, $09, $5F, $09
  .byte $60, $09, $61, $09, $62, $09, $63, $09, $64, $09, $65, $09, $66, $09, $67, $09
  .byte $68, $09, $CE, $08, $69, $09, $6A, $09, $6B, $09, $6C, $09, $6D, $09, $6E, $09
  .byte $6F, $09, $70, $09, $71, $09, $71, $09, $72, $09, $73, $09, $74, $09, $75, $09
  .byte $76, $09, $77, $09, $78, $09, $CE, $08, $79, $09, $7A, $09, $7B, $09, $7C, $09
  .byte $7D, $09, $7E, $09, $7F, $09, $CE, $08, $CE, $08, $CE, $08, $CE, $08, $CE, $08
  .byte $80, $09, $81, $09, $82, $09, $83, $09, $84, $09, $85, $09, $86, $09, $87, $09
  .byte $88, $09, $89, $09, $8A, $09, $8B, $09, $8C, $09, $8D, $09, $8E, $09, $8F, $09
  .byte $90, $09, $91, $09, $92, $09, $CE, $08, $CE, $08, $CE, $08, $CE, $08, $93, $09
  .byte $94, $09, $95, $09, $96, $09, $97, $09, $98, $09, $99, $09, $9A, $09, $9A, $09
  .byte $9A, $09, $9A, $09, $9A, $09, $9A, $09, $9A, $09, $9A, $09, $9A, $09, $9A, $09
  .byte $9B, $09, $9C, $09, $9D, $09, $9E, $09, $9F, $09, $A0, $09, $9A, $09, $A1, $09
  .byte $A2, $09, $A3, $09, $A4, $09, $A5, $09, $A6, $09, $A7, $09, $A8, $09, $A9, $09
  .byte $AA, $09, $AB, $09, $AC, $09, $AD, $09, $AE, $09, $AF, $09, $B0, $09, $B1, $09
  .byte $B2, $09, $B3, $09, $B4, $09, $B5, $09, $B6, $09, $B7, $09, $B8, $09, $B8, $09
  .byte $B8, $09, $B9, $09, $BA, $09, $BB, $09, $BC, $09, $BD, $09, $BE, $09, $BF, $09
  .byte $C0, $09, $C1, $09, $C2, $09, $C3, $09, $C4, $09, $C5, $09, $C6, $09, $C7, $09
  .byte $C8, $09, $C9, $09, $CA, $09, $CB, $09, $CC, $09, $CD, $09, $CE, $09, $CF, $09
  .byte $D0, $09, $D1, $09, $D2, $09, $D3, $09, $D4, $09, $D5, $09, $D6, $09, $D6, $09
  .byte $D6, $09, $D6, $09, $D6, $09, $D7, $09, $D8, $09, $D9, $09, $DA, $09, $DB, $09
  .byte $DC, $09, $DD, $09, $DE, $09, $DF, $09, $E0, $09, $E1, $09, $E2, $09, $E3, $09
  .byte $E4, $09, $E5, $09, $E3, $09, $E6, $09, $E7, $09, $E8, $09, $E9, $09, $EA, $09
  .byte $EB, $09, $EC, $09, $ED, $09, $EE, $09, $EF, $09, $F0, $09, $F1, $09, $F2, $09
  .byte $F2, $09, $F3, $09, $F4, $09, $F5, $09, $F6, $09, $F7, $09, $F8, $09, $F9, $09
  .byte $DF, $09, $FA, $09, $E1, $09, $FB, $09, $E3, $09, $FC, $09, $FD, $09, $FE, $09
  .byte $FF, $09, $00, $0A, $01, $0A, $02, $0A, $E3, $09, $03, $0A, $04, $0A, $05, $0A
  .byte $06, $0A, $DF, $09, $07, $0A, $08, $0A, $09, $0A, $0A, $0A, $0B, $0A, $0B, $0A
  .byte $0B, $0A, $0C, $0A, $0D, $0A, $0E, $0A, $0F, $0A, $DF, $09, $10, $0A, $E1, $09
  .byte $FB, $09, $E3, $09, $11, $0A, $12, $0A, $13, $0A, $71, $09, $14, $0A, $15, $0A
  .byte $16, $0A, $17, $0A, $18, $0A, $71, $09, $19, $0A, $1A, $0A, $1B, $0A, $E5, $09
  .byte $E3, $09, $1C, $0A, $04, $0A, $1D, $0A, $1E, $0A, $1F, $0A, $20, $0A, $21, $0A
  .byte $1F, $0A, $1E, $0A, $22, $0A, $23, $0A, $24, $0A, $25, $0A, $E3, $09, $26, $0A
  .byte $27, $0A, $28, $0A, $29, $0A, $71, $09, $2A, $0A, $2B, $0A, $2C, $0A, $2D, $0A
  .byte $2E, $0A, $2F, $0A, $30, $0A, $31, $0A, $32, $0A, $18, $0A, $71, $09, $33, $0A
  .byte $34, $0A, $35, $0A, $36, $0A, $37, $0A, $38, $0A, $39, $0A, $39, $0A, $39, $0A
  .byte $39, $0A, $3A, $0A, $38, $0A, $3B, $0A, $3C, $0A, $3D, $0A, $FE, $09, $71, $09
  .byte $3E, $0A, $3F, $0A, $40, $0A, $41, $0A, $42, $0A, $43, $0A, $44, $0A, $45, $0A
  .byte $46, $0A, $46, $0A, $47, $0A, $48, $0A, $49, $0A, $42, $0A, $4A, $0A, $4B, $0A
  .byte $4C, $0A, $4D, $0A, $4E, $0A, $4F, $0A, $71, $09, $71, $09, $71, $09, $71, $09
  .byte $71, $09, $50, $0A, $51, $0A, $52, $0A, $53, $0A, $54, $0A, $55, $0A, $41, $0A
  .byte $42, $0A, $56, $0A, $57, $0A, $58, $0A, $59, $0A, $46, $0A, $46, $0A, $5A, $0A
  .byte $5B, $0A, $5C, $0A, $46, $0A, $46, $0A, $46, $0A, $5D, $0A, $5E, $0A, $5F, $0A
  .byte $60, $0A, $61, $0A, $62, $0A, $42, $0A, $42, $0A, $42, $0A, $42, $0A, $42, $0A
  .byte $42, $0A, $42, $0A, $42, $0A, $2D, $0A, $62, $0A, $63, $0A, $64, $0A, $65, $0A
  .byte $66, $0A, $67, $0A, $46, $0A, $46, $0A, $46, $0A, $68, $0A, $69, $0A, $6A, $0A
  .byte $DE, $08, $DE, $08, $6B, $0A, $6C, $0A, $6D, $0A, $6E, $0A, $6F, $0A, $70, $0A
  .byte $70, $0A, $46, $0A, $46, $0A, $46, $0A, $46, $0A, $71, $0A, $71, $0A, $71, $0A
  .byte $71, $0A, $72, $0A, $46, $0A, $46, $0A, $73, $0A, $70, $0A, $74, $0A, $75, $0A
  .byte $76, $0A, $77, $0A, $78, $0A, $79, $0A, $7A, $0A, $DE, $08, $DE, $08, $DE, $08
  .byte $7B, $0A, $7C, $0A, $7D, $0A, $7E, $0A, $7F, $0A, $80, $0A, $DE, $08, $DE, $08
  .byte $DE, $08, $DE, $08, $DE, $08, $81, $0A, $82, $0A, $83, $0A, $84, $0A, $84, $0A
  .byte $85, $0A, $82, $0A, $86, $0A, $DE, $08, $DE, $08, $DE, $08, $DE, $08, $DE, $08
  .byte $87, $0A, $7E, $0A, $88, $0A, $89, $0A, $8A, $0A, $8B, $0A, $8C, $0A, $8D, $0A
  .byte $8E, $12, $8F, $12, $90, $12, $91, $12, $92, $12, $93, $12, $94, $12, $95, $12
  .byte $96, $12, $97, $12, $98, $12, $99, $12, $9A, $12, $9B, $12
INITOP_D_C772:
  .byte $9C, $12, $9C, $12, $9D, $12, $9E, $12, $9F, $12, $A0, $12, $A1, $12, $A2, $12
  .byte $A3, $12, $9C, $12, $9C, $12, $A4, $12, $A5, $12, $A6, $12, $A7, $12, $A8, $12
  .byte $A9, $12, $AA, $12, $AB, $12, $AC, $12, $9C, $12, $9C, $12, $AD, $12, $AE, $12
  .byte $9F, $12, $A0, $12, $A1, $12, $A2, $12, $AF, $12, $9C, $12, $9C, $12, $B0, $12
  .byte $B1, $12, $B2, $12, $B3, $12, $B4, $12, $B5, $12, $B6, $12, $B7, $12, $B8, $12
  .byte $9C, $12, $9C, $12, $B9, $12, $BA, $12, $9F, $12, $A0, $12, $A1, $12, $A2, $12
  .byte $A3, $12, $9C, $12, $9C, $12, $BB, $12, $BC, $12, $BD, $12, $BE, $12, $BF, $12
  .byte $C0, $12, $C1, $12, $C2, $12, $C3, $12
INITOP_D_C7EA:
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B
  .byte $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B
  .byte $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B
  .byte $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B
  .byte $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B
  .byte $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B
  .byte $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B
  .byte $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B
  .byte $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B
  .byte $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B, $04, $0B, $08, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
  .byte $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B, $FC, $0A, $00, $0B
INITOP_D_C9AA:
  .byte $01, $30, $02, $30, $03, $30, $04, $30, $05, $30, $06, $30, $07, $30, $08, $30
  .byte $09, $30, $0A, $30, $0B, $30, $0C, $30, $0D, $30, $0E, $30, $0F, $30, $10, $30
  .byte $11, $30, $12, $30, $13, $30, $14, $30, $15, $30, $16, $30, $17, $30, $18, $30
  .byte $19, $30, $1A, $30, $1B, $30, $1C, $30, $1D, $30, $1E, $30, $1F
  .byte "0 0!0"
  .byte $22
  .byte "0#0$0%0&0'0"
  .byte $1C
  .byte "0(0)0*0 0"
  .byte $17, $30, $18, $30, $19
  .byte "0+0,0"
  .byte $1C
  .byte "0-0#0.0 0/000#01020#0304050#0*0 0"
  .byte $17, $30, $18, $30, $19
  .byte "06070"
  .byte $1C
  .byte "08090:0;0<0=0>0:0?0#030@0A0#0*0 0"
  .byte $17, $30, $18, $30, $19
  .byte "0B0C0D0E0F0G0H0I0J0K0L0M0N0O0"
  .byte $1C
  .byte "0P0Q0*0 0"
  .byte $17, $30, $18, $30, $19
  .byte "0R0S0T0U0V0W0X0Y0Z0[0\0]0^0_0`0a0b0*0 0c0d0e0f0g"
  .byte "0h0i0j0k0l0 0"
  .byte $17
  .byte "0m0n0o0p0q0r0s0t0u0v0w0x0y0z0{0|0}0~0"
  .byte $7F, $30, $80, $30, $20, $30, $17, $30, $81, $30, $82, $30, $83, $30, $84, $30
  .byte $85, $30, $86
  .byte "0z0w0"
  .byte $87, $30, $88
  .byte "0z0z0z0z0"
  .byte $89, $30, $8A, $30, $8B, $30, $8C, $30, $8D, $30, $8E, $30, $8F, $30, $90, $30
  .byte $91, $30, $92, $30, $18, $30, $93, $30, $94, $30, $95
  .byte "0z0z0z0z0z0z0z0z0"
  .byte $96, $30, $97, $30, $98, $30, $99, $30, $9A
  .byte "0z0z0z0z0"
  .byte $9B, $30, $9C, $30, $9D, $30, $9E, $30, $9F, $30, $A0, $30, $A1
  .byte "0z0z0z0z0z0z0"
  .byte $A2, $30, $A3
  .byte "0z0z0z0z0z0z0z0z0z0z0"
  .byte $A4, $30, $A5, $30, $A6, $30, $A7
  .byte "0z0z0"
INITOP_D_CB8E:
  .byte $00
  .byte $3B, $01, $3B, $02, $3B, $03, $3B, $04, $3B, $05, $3B, $06, $3B, $07, $3B, $08
  .byte $3B, $09, $3B, $0A, $3B, $0B, $3B, $0C, $3B, $0D, $3B, $0E, $3B, $0F, $3B, $10
  .byte $3B, $11, $3B, $12, $3B, $13, $3B, $14, $3B, $06, $3B, $15, $3B, $16, $3B, $17
  .byte $3B, $18, $3B, $19, $3B, $1A, $3B, $1B, $3B, $1C, $3B, $1D, $3B, $1E, $3B, $1F
  .byte "; ;!;"
  .byte $0D, $3B, $22
  .byte ";#;$;%;&;';(;);h2h2h2h2h2h2i2j2k2l2m2n2o2p2q2r2s"
  .byte "2t2u2v2h2h2h2h2h2h2h2h2h2h2h2w2x2y2z2{2|2}2~2"
  .byte $7F, $32, $80, $32, $81, $32, $82, $32, $83, $32, $84
  .byte "2h2h2h2h2h2h2h2h2h2h2h2"
  .byte $85, $32, $86, $32, $87, $32, $88, $32, $89, $32, $8A, $32, $8B, $32, $8C, $32
  .byte $8D, $32, $8E, $32, $8F, $32, $90, $32, $91, $32, $92
  .byte "2h2h2h2h2h2 : : : : :!:"
  .byte $22
  .byte ":#:$:%:%:%:%:&:#:"
  .byte $22
  .byte ":': : : : : : :(:):*:+:,:-:.:/:0:0:0:0:1:.:-:2:3"
  .byte ":4:5:6: :7:8:9::: : : : : : : : : : : : : : :;:<"
  .byte ":=:>:?: : : : : : : : : : : : : : : : : : : : :@"
  .byte ":A:B:C:D: : : : : : : : : : : : : : :E:F:G:H: : "
  .byte ":I:J:K:L:M:N:O:%:%:%:%:P:N:M:Q:R:S:T: : : : : : "
  .byte ": : : :U:V:0:0:0:0:W:U: : : : : : : :%:0:&:1:#:."
  .byte $3A, $22
  .byte ":-:':2:3: :4:;:5:<:6:=:>:@:H:G: :F:T:E:S:R: :Q: "
  .byte ":M: :N:U:P:W:O:V:L: :K: :D:J:C:I:B: :7:?:A:(:8:)"
  .byte ":9:*:::+: :!:,:$:/:X:Y:Z:[:\:]:^:_:`:a:b:c:d:e:f"
  .byte $3A, $67, $3A, $01, $2C, $02, $2C, $03, $2C, $04, $2C, $05, $2C, $06, $2C, $07
  .byte $2C, $08, $2C, $09, $2C, $0A, $2C, $0B, $2C, $0C, $2C, $0D, $2C, $0E, $2C, $0F
  .byte $2C, $10, $2C, $11, $2C, $12, $2C, $13, $2C, $14, $2C, $15, $2C, $16, $2C, $17
  .byte $2C, $18, $2C, $19, $2C, $1A, $2C, $1B, $2C, $1C, $2C, $1D, $2C, $1E, $2C, $1F
  .byte ", ,!,"
  .byte $22
  .byte ",#,$,%,&,',(,),*,+,,,-,.,/,0,1,2,3,4,5,6,7,8,9,:"
  .byte ",;,<,=,>,?,@,A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R"
  .byte ",S,T,U,V,W,X,Y,Z,[,\,],^,_,`,a,b,c,d,e,f,g,h,i,j"
  .byte ",k,l,m,n,o,p,q,r,s,t,u,v,w,x,y,z,{,|,},~,"
  .byte $7F, $2C, $80, $2C, $81, $2C, $82, $2C, $83, $2C, $84, $2C, $85, $2C, $86, $2C
  .byte $87, $2C, $88, $2C, $89, $2C, $8A, $2C, $8B, $2C, $8C, $2C, $8D, $2C, $8E, $2C
  .byte $8F, $2C, $90, $2C, $91, $2C, $92, $2C, $93, $2C, $94, $2C, $95, $2C, $96, $2C
  .byte $97, $2C, $98, $2C, $99, $2C, $9A, $2C, $9B, $2C, $9C, $2C, $9D, $2C, $9E, $2C
  .byte $9F, $2C, $A0, $2C, $A1, $2C, $A2, $2C, $A3, $2C, $A4, $2C, $A5, $2C, $A6, $2C
  .byte $A7, $2C, $A8, $2C, $A9, $2C, $AA, $2C, $AB, $2C, $AC, $2C, $AD, $2C, $AE, $2C
  .byte $AF, $2C, $B0, $2C, $B1, $2C, $B2, $2C, $B3, $2C, $B4, $2C, $B5, $2C, $B6, $2C
  .byte $B7, $2C, $B8, $2C, $B9, $2C, $BA, $2C, $BB, $2C, $BC, $2C, $BD, $2C, $BE, $2C
  .byte $BF, $2C, $C0, $2C, $C1, $2C, $C2, $2C, $C3, $2C, $C4, $2C, $C5, $2C, $C6, $2C
  .byte $C7, $2C, $C8, $2C, $C9, $2C, $CA, $2C, $CB, $2C, $CC, $2C, $CD, $2C, $CE, $2C
  .byte $CF, $2C, $D0, $2C, $D1, $2C, $D2, $2C, $D3, $2C, $D4, $2C, $D5, $2C, $D6, $2C
  .byte $D7, $2C, $D8, $2C, $D9, $2C, $DA, $2C, $DB, $2C, $DC, $2C, $DD, $2C, $DE, $2C
  .byte $DF, $2C, $E0, $2C, $E1, $2C, $E2, $2C, $E3, $2C, $E4, $2C, $E5, $2C, $E6, $2C
  .byte $E7, $2C, $E8, $2C, $E9, $2C, $EA, $2C, $EB, $2C, $EC, $2C, $ED, $2C, $EE, $2C
  .byte $EF, $2C, $F0, $2C, $F1, $2C, $F2, $2C, $F3, $2C, $F4, $2C, $F5, $2C, $F6, $2C
  .byte $F7, $2C, $F8, $2C, $F9, $2C, $FA, $2C, $FB, $2C, $FC, $2C, $FD, $2C, $FE, $2C
  .byte $FF, $2C, $00, $2D, $01, $2D, $02, $2D, $03, $2D, $04, $2D, $05, $2D, $06, $2D
  .byte $07, $2D, $08, $2D, $09, $2D, $0A, $2D, $0B, $2D, $0C, $2D, $0D, $2D, $0E, $2D
  .byte $0F, $2D, $10, $2D, $11, $2D, $12, $2D, $13, $2D, $14, $2D, $15, $2D, $16, $2D
  .byte $17, $2D, $18, $2D, $19, $2D, $1A, $2D, $1B, $2D, $1C, $2D, $1D, $2D, $1E, $2D
  .byte $1F
  .byte "- -!-"
  .byte $22
  .byte "-#-$-%-&-'-(-)-*-+-,---.-/-0-1-2-3-4-5-6-7-8-9-:"
  .byte "-;-<-=->-?-@-A-B-C-D-E-F-G-H-I-J-K-L-M-N-O-P-Q-R"
  .byte "-S-T-U-V-W-X-Y-Z-[-\-]-^-_-`-a-b-c-d-e-f-g-h-i-j"
  .byte "-k-l-m-n-o-p-q-r-s-t-u-v-w-x-y-z-{-|-}-~-"
  .byte $7F, $2D, $80, $2D, $81, $2D, $82, $2D, $83, $2D, $84, $2D, $85, $2D, $86, $2D
  .byte $87, $2D, $88, $2D, $89, $2D, $8A, $2D, $8B, $2D, $8C, $2D, $8D, $2D, $8E, $2D
  .byte $8F, $2D, $90, $2D, $91, $2D, $92, $2D, $93, $2D, $94, $2D, $95, $2D, $96, $2D
  .byte $97, $2D, $98, $2D, $99, $2D, $9A, $2D, $9B, $2D, $9C, $2D, $9D, $2D, $9E, $2D
  .byte $9F, $2D, $A0, $2D, $A1, $2D, $A2, $2D, $A3, $2D, $A4, $2D, $A5, $2D, $A6, $2D
  .byte $A7, $2D, $A8, $2D, $A9, $2D, $AA, $2D, $AB, $2D, $AC, $2D, $AD, $2D, $AE, $2D
  .byte $AF, $2D, $B0, $2D, $B1, $2D, $B2, $2D, $B3, $2D, $B4, $2D, $B5, $2D, $B6, $2D
  .byte $B7, $2D, $B8, $2D, $B9, $2D, $BA, $2D, $BB, $2D, $BC, $2D, $BD, $2D, $BE, $2D
  .byte $BF, $2D, $C0, $2D, $C1, $2D, $C2, $2D, $C3, $2D, $C4, $2D, $C5, $2D, $C6, $2D
  .byte $C7, $2D, $C8, $2D, $C9, $2D, $CA, $2D, $CB, $2D, $CC, $2D, $CD, $2D, $CE, $2D
  .byte $CF, $2D, $D0, $2D, $D1, $2D, $D2, $2D, $D3, $2D, $D4, $2D, $D5, $2D, $D6, $2D
  .byte $D7, $2D, $D8, $2D, $D9, $2D, $DA, $2D, $DB, $2D, $DC, $2D, $DD, $2D, $DE, $2D
  .byte $DF, $2D, $E0, $2D, $E1, $2D, $E2, $2D, $E3, $2D, $E4, $2D, $E5, $2D, $E6, $2D
  .byte $E7, $2D, $E8, $2D, $E9, $2D, $EA, $2D, $EB, $2D, $EC, $2D, $ED, $2D, $EE, $2D
  .byte $EF, $2D, $F0, $2D, $F1, $2D, $F2, $2D, $F3, $2D, $F4, $2D, $F5, $2D, $F6, $2D
  .byte $F7, $2D, $F8, $2D
INITOP_D_D240:
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $78, $18, $79, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $7A, $18, $7B, $18
  .byte $7B, $18, $7B, $18, $7B, $18, $7B, $18, $7B, $18, $7B, $18, $7C, $18, $7D, $18
  .byte $7E, $18, $7F, $18, $80, $18, $81, $18, $7B, $18, $7B, $18, $7B, $18, $7B, $18
  .byte $7B, $18, $7B, $18, $7B, $18, $82, $18, $83, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $84, $18, $83, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $84, $18
  .byte $83, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
INITOP_D_D300:
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $84, $18, $83, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $84, $18, $83, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $84, $18, $83, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $84, $18
  .byte $83, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $77, $18
  .byte $77, $18, $77, $18, $77, $18, $77, $18, $77, $18, $84, $18, $85, $18, $86, $18
  .byte $86, $18, $86, $18, $86, $18, $86, $18, $86, $18, $86, $18, $86, $18, $86, $18
  .byte $86, $18, $86, $18, $86, $18, $86, $18, $86, $18, $86, $18, $86, $18, $86, $18
  .byte $86, $18, $86, $18, $86, $18, $87, $18
INITOP_D_D3F8:
  .byte $59, $1C, $5A, $1C, $5B, $1C, $5C, $1C, $5D, $1C, $5E, $1C, $5F, $1C, $60, $1C
  .byte $61, $1C, $62, $1C, $63, $1C, $64, $1C, $65, $1C, $66, $1C, $67, $1C, $68, $1C
  .byte $69, $1C, $6A, $1C, $6B, $1C, $6C, $1C, $6D, $1C, $6E, $1C, $6F, $1C, $70, $1C
  .byte $71, $1C, $72, $1C, $73, $1C, $74, $1C, $75, $1C, $76, $1C, $77, $1C, $78, $1C
  .byte $79, $1C, $7A, $1C, $7B, $1C, $6A, $1C, $7C, $1C, $7D, $1C, $7E, $1C, $7F, $1C
  .byte $80, $1C, $81, $1C, $82, $1C, $83, $1C, $84, $1C, $85, $1C, $86, $1C, $87, $1C
  .byte $88, $1C, $89, $1C, $8A, $1C, $8B, $1C, $8C, $1C, $6A, $1C
