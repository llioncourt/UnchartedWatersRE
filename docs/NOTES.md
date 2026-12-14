# Uncharted Waters (SNES US) — notas de engenharia reversa

ROM: `Uncharted Waters (USA).sfc`, 1 MB LoROM, SHA-1 `08aa3634b5cf3b912b1afc74d6ef6183e8c65299`.

## Como remontar

```
python3 build.py "Uncharted Waters (USA).sfc"
```

Monta o código a partir de `src/` com ca65/ld65, copia os dados da sua ROM para `assets/` (nunca vai para o git) e compara byte a byte. Estado atual: **ROM IDENTICAL**.

Para regerar a fonte a partir da ROM: `cd tools_snes && python3 trace.py && python3 emit_src.py && python3 mk_map.py`.

## Mapa da ROM

| Arquivo (offset) | Conteúdo | Fonte |
| --- | --- | --- |
| `$000000-$007FFF` | Banco $00: motor nativo 65816 (VM do bytecode, 79 syscalls, NMI/IRQ, sistema de arquivos, descompressor), diretório de arquivos em `$7800`, cabeçalho em `$7FC0` | `src/bank00.s` |
| `$008000-$00F5AD` | `root`: imagem residente, copiada para `$7E:2000` | `src/root.s` |
| `$00F5AE` | `sgdata` (estado inicial: portos, frotas, personagens) | asset |
| `$010836` | `fdata` (tabelas fixas: mercados, mercadorias, nomes, navios) | asset |
| `$01400E` | `cbmap0` (retratos) | asset |
| `$0228F4-$04DB7B` | 34 overlays + `kdata` | `src/ovl/*.s` |
| `$04DB7C-$0FFFFF` | gráficos (LZ e tiles crus), mapa-múndi, som do APU, preenchimento; mapa byte a byte em `docs/ASSETS.md` | assets |

Diretório: entradas de 16 bytes em `$7800` (nome[8], banco, endereço, tamanho). Offset = banco × $8000 + endereço − $8000.

## Motor (banco $00)

- Vetores: RESET `$800F`, NMI `$8361`, IRQ `$9593`. O boot salta por `JML [$809C]` para `$7E:2000` (root).
- Tabela de saltos em `$00:8000`: `$8000` → `vm_enter` ($A0FD), `$8003` → `syscall_gate` ($A0D9).
- VM: busca em `$A141`; tabela de opcodes em `$A797` (256 words), prefixo `B7` em `$A9AF`. Handlers entram com M=0, X=0.
- Syscalls: `$8DDD` despacha por `$52` na tabela `$99F0` (79 entradas). Argumentos em `$54, $56, ...`.
- Prólogo de função bytecode: `JSR $21BA` (que faz `JSL $008000`) + palavra com −tamanho do frame.
- Chamada de syscall no bytecode: empilha args, empilha o número, `CALL+ $21BE, n`.
- Rotina RAM em `$006C`: `MVN` automodificado + `RTS` (montado no boot).
- `00:9ADD BEQ $9B2E` chega com M=1 num caminho morto (nome de arquivo > 8 letras); decodificado como M=0.

Syscalls de recurso: 11 e 13 (DMA de ROM para VRAM; args banco/endereço), 55, 65 (sobe som para o APU via `$2140`), 76 (descompressor, saída em `$7F`).

## Overlays

Camadas carregadas por cima umas das outras:

- `$9600`: initop, ibento, maituki, cminato, jouriku, scom, sensou, senmain, uarugo, ucom, ending, uminato
- `$B000`: hantei, mdisp1, uminato2, um_sub, oukyu, koueki, sakaba, zousen (senfe em `$A500`)
- `$B800`: s_* (taverna, filhas de sakaba)
- `$D000`: z_tyuuko, z_sinzou (filhas de zousen)

Overlays de `$B000` chamam funções do overlay de `$9600` que estiver carregado (em geral `uminato`).

## RAM conhecida ($7E)

| Endereço | Uso |
| --- | --- |
| `$DF05 + 51×(n−1)` | capitão/almirante da frota n (+4 missão, +5 destino, +6 dias no porto, +7 ponteiro de rota) |
| `$E444` | nome do jogador |
| `$E564 + 16×n` | frota n (0 = jogador): +0..3 posição, +9 ouro, +15 flags |
| `$E56D` | ouro do jogador |
| `$E6B4 + 14×p` | porto p: +0 economia, +2 invest. econ., +4 indústria, +6 invest. ind., +8..10 apoio PT/ES/TR, +11 índice−50, +12 preço da especial |
| `$E9A6 + 24×s` | carga do navio s (+16 água, +18 comida) |
| `$EA8A-$EA8C` | data (dia em `$EA8B`, mês em `$EA8C`) |
| `$EA8F` | relações entre nações (pares) |
| `$EB92 + 7×s` | navios |
| `$EE72` | poupança no palácio |
| `$EE74` | fama (máx. 50.000) |
| `$EE76` | título (0 = sem título … 9 = Duke) |
| `$EE78 + p` | porto p: bits 0-1 dono (nação+1), bit 3 descoberto |
| `$EEBE + 4×n` | nação n (`$EEC0` hostilidade com o jogador, `$EEC1` nação rival da vez) |
| `$EF54-$EF5C` | missão do rei (porto, origem, tipo, alvo, quantidade, recompensa) |
| `$EF61` | flags da princesa (1 missão ativa, 2 resgatada, 8 sequestrada) |
| `$EF69` | porto atual |
| `$F169` | `$FF` = final |
| `$F278` | estado do gerador aleatório, 32 bits (`rng`: estado × $41C64E6D + $3039, devolve (estado >> 16) & $7FFF; `rng_seed` grava o argumento aqui) |
| `$F27E/$F280/$F282/$F284` | handles: sgdata, cbmap0, fdata, kdata |

## Regras do jogo já decodificadas

Ver o guia de comércio (artifact) e o walkthrough. Resumo: preço = base × (índice) / 100; frotas rivais compram a especial (+4..6 no índice, +3 no preço base até 600) e baixam o índice da capital ao voltar (−2..3); o índice volta 0..4 pontos/mês para 100%. Fama para o rei chamar: (título+1)² × 400. Missão por título: 0 caixas, 1 carta, 2 pirata, 3 tesouro, 4 princesa.

## Handoff (2026-12-14, branch `deasm-2026-12-14`)

Feito nesta janela (ROM IDENTICAL conferido com ca65/ld65 depois das trocas):

- `root` $3654 `delay_frames`: laço que chama `wait_frames(1)` tantas vezes quanto o argumento.
- `root` $3F31 `rng_seed`: grava o argumento (estendido para 32 bits) em `$F278`, o estado lido e atualizado por `rng`.
- `root` $2265 `sound_play_gated`: chama `sound_play` com o byte do argumento e o byte `$F277`, só se o bit 2 de `$EA89` estiver ligado.
- `root` $2281 `sound_stop_gated`: chama `sound_stop` só se o bit 2 de `$EA89` estiver ligado; sempre grava `$FF` em `$F277`.
- `root` $33DB `parse_decimal`: lê dígitos decimais a partir de um ponteiro para ponteiro, avança o ponteiro e devolve o valor (× 10 + dígito).
- `root` $3453 `text_vprintf`: formatador estilo printf; copia o formato para um buffer local de 179 bytes, trata `%`, o flag `-` e a largura em dígitos (via `parse_decimal`), fecha com 0 e entrega o buffer a `text_print` junto com o terceiro argumento (modo).
- `root` $3608 `text_printf` e $3619 `text_printf_mode1`: chamam `text_vprintf` com os argumentos variáveis e modo 0 ou 1.
- `root` $2FB9 `text_print`: escreve a string no tilemap (`tilemap_write`, `tilemap_copy`, `tilemap_clear`) a partir da posição `$F188`/`$F18A`; se `$F188` sair de 0..30 volta para `$F18E`, se `$F18A` sair de 0..28 volta para 0.
- `root` $2F8F `text_locate`: grava o primeiro argumento em `$F188` e o segundo em `$F18A` (valor negativo mantém o atual) e chama `text_cursor_clamp`; $2FAC `text_row_set` grava só `$F18A`.
- `root` $2F49 `text_cursor_clamp`: prende `$F188` em 0..31 e `$F18A` em 0..29.
- `root` $33FD `long_to_decimal`: escreve em decimal o número de 32 bits do segundo argumento num buffer apontado pelo primeiro (ponteiro para ponteiro, que avança), recursivo por 10, dígito = valor + `'0'`; devolve a quantidade de dígitos.
- `root` $3D5C `bg_map_clear`: `oam_hide_all` e depois `tilemap_clear` do mapa do argumento (1-3), preenchendo com $2000 no mapa 3 e com 0 nos outros; $3D7C `bg_maps_clear_all` chama para os mapas 1, 2 e 3.
- `root` $3DB2 `delay_frames_breakable`: espera até N quadros (`wait_frames(1)` por volta), mas sai antes se `pad_buttons(0)` devolver botão apertado.
- `root` $362A `pad_buttons`: com argumento n > 0 devolve `pad_read((n − 1) mod 2)`; com 0 devolve `pad_read(0)` e, se vier zero, `pad_read(1)`. $372C `pad_buttons_any` é `pad_buttons(0)`.
- `root` $200C `overlay9600_load`: abre o arquivo cujo nome está em `RD_8ACE[n]`, lê `RD_8B31[n]` bytes para `$7E:9600`, fecha e, se o segundo argumento não for zero, chama `$9600`. Índices conferidos na ROM: 0 initop, 1 ibento, 2 maituki, 3 cminato, 4 ucom, 5 uarugo, 6 jouriku, 7 uminato, 8 sensou, 9 scom, 10 ending.
- `root` $219E `game_main`: chama `game_init`, zera `g_ending`, roda o overlay initop, chama `calendar_loop` e depois roda o overlay ending.
- `root` $21CA `sound_effect_gated`: com argumento n ≥ 23 e o bit 2 de `$EA89` ligado, chama `sound_effect(n − 22)`; abaixo de 23 não faz nada.
- `root` $366B `str_to_long`: pula espaços e tabs e converte os dígitos decimais seguintes num valor de 32 bits.
- `root` $218F `game_init`: chama `display_setup` ($205A, monta uma tabela local e chama `display_init`), `data_files_open` ($2159, abre sgdata, cbmap0, fdata e kdata e guarda os handles em `g_fh_*`) e `base_gfx_load` ($20CC, chamada também pelo overlay initop: `screen_off`, descomprime gráficos do banco $0C com `lz_decompress` e sobe para a VRAM com `vram_load_tiles`).
- `root` $82A5 `calendar_loop`: laço principal do calendário. Para cada mês (`g_month` < 12) chama `daily_step` ($8029) uma vez por dia enquanto `g_day` < `days_in_month(g_year, g_month)` ($7E20), sai se `g_ending` ligar; no fim do mês zera `g_day`, roda o overlay maituki e avança `g_month`; no fim do ano zera `g_month` e chama `deadline_check`.
- `root` $7E20 `days_in_month(ano, mês)`: lê a tabela `RD_949E[mês]` e soma 1 quando o mês é 1 (fevereiro, contando de 0) e `is_leap_year` ($7DF5) dá verdadeiro para `ano + 1500`; logo `g_year` guarda o ano menos 1500.
- `daily_step` começa com `rand(20)`: se der 0, roda o overlay ibento (1 chance em 20 por dia).
- `root` $3D91 `pad_wait_change(estado, n)`: espera até n quadros enquanto `pad_buttons(0)` continuar igual ao primeiro argumento.
- `root` $4F05 `palette_all_black`: zera um buffer local de 512 bytes e manda para a CGRAM com `palette_dma` a partir da cor 0 (as 256 cores ficam pretas).
- `root` $530E `bg_scroll_all(x, y)`: chama `bg_scroll` com o mesmo x e y para as camadas 1, 2 e 3.
- `root` $7DB7 `scene_reset`: se `$EF6A` for diferente de 1, chama `RF_58B6(0, 0, 0)` e `palette_all_black`; depois zera `$F28C` e chama `bg_scroll_all(0, 0)`. `daily_step` chama esta função logo antes de rodar o overlay uminato.
- `root` $3C4E `number_prompt(texto, mín, máx, d)`: `text_print(texto, 1)`, depois `text_printf_mode1("(%d-%d)?", mín, máx)` (string `RD_8EC6`, lida na ROM) e por fim `RF_3935(mín, máx, d)`. $3C7B `number_prompt_from1(texto, máx)` é `number_prompt(texto, 1, máx, 1)`.

Não identificado (fica por endereço): o significado do bit 2 de `$EA89` e do byte `$F277`; `root` $229B chama `sound_effect(0)` (sensou, uarugo, scom), mas o efeito de 0 não está provado; o que o modo 0/1 muda dentro de `text_print`.

Total desta janela: 36 funções de `root` nomeadas; restam 195 rótulos `RF_` no `root`, mais os overlays. Para conferir: `python3 build.py <ROM>` com ca65/ld65 no PATH tem que dar ROM IDENTICAL.

Onde retomar: o próximo passo natural é o resto de `daily_step` ($8029): o laço das frotas e `RF_58B6` (usa `sprite_anim_stream`), depois `RF_3935`, chamada por `number_prompt` logo depois de mostrar a faixa "(mín-máx)?" (converte número em dígitos e mexe em sprites; que é a entrada do número ainda não está provado). Também há funções pequenas de `root` ainda sem nome (lista: rótulos `RF_` com até 9 instruções em `src/root.s`), por exemplo $23C0 e $66E1 (leem os campos +22 e +20 da carga do navio, `$E9A6 + 24×s`, ainda sem significado) e $59A3 (tabela `RD_8FDB`). Cada nome novo entra em `tools_snes/names.py`, na fonte e em `docs/NAMES.md`, e o build tem que continuar ROM IDENTICAL.
