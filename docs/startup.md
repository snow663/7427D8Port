# V6_r4 startup trace

Historical image identity in root README. CPU addresses equal file offsets under the observed ROM mapping. Static inspection only; no execution or board measurement.

```asm
FFFE  F1 BA       FDB $F1BA
F1BA  14 00 80    BSET $00,#$80
F1BD  7E A0 00    JMP $A000
A000  7E 40 00    JMP $4000
4000  0F          SEI
4001  8E 03 FF    LDS #$03FF
4004  CE 10 00    LDX #$1000
4007  86 03       LDAA #$03
4009  A7 3D       STAA $3D,X
400B  CE 30 00    LDX #$3000
400E  86 B8       LDAA #$B8
4010  A7 39       STAA $39,X
4012  86 1B       LDAA #$1B
4014  A7 35       STAA $35,X
4016  86 03       LDAA #$03
4018  A7 24       STAA $24,X
401A  1D 38 20    BCLR $38,X,#$20
401D  BD 40 43    JSR $4043
4020  CE 08 00    LDX #$0800
4023  6F 00       CLR $00,X
4025  08          INX
4026  8C 09 00    CPX #$0900
4029  26 F8       BNE $4023
402B  86 04       LDAA #$04
402D  B7 08 10    STAA $0810
4030  86 B8       LDAA #$B8
4032  B7 08 70    STAA $0870
4035  CE 30 00    LDX #$3000
4038  4F          CLRA
4039  A7 00       STAA $00,X
403B  A7 08       STAA $08,X
403D  BD 42 1B    JSR $421B
4040  7E A0 20    JMP $A020
```

The effective store at 4009 is 103D = 03; subsequent indexed stores use X=3000. This is consistent with INIT register relocation on HC11F1. The loop issues 256 byte clears at 0800–08FF, then writes 0810=04 and 0870=B8. Hardware backing and physical effects are not yet verified.

## Configuration routine at 4043

X=3000; direct effective stores include 305C=00 (4053), 303C=15 (406D), 305D=AC (4071), 305F=CB (4075), 305E=00 (4078). Extended writes include 3061=90, 3063=FF, 3065=00, 3060=00, 3062=00, 3067=00, 306E=7F, 306F=00. RTS at 409A. These values are port observations; compare against actual stock target bytes and manufacturer definitions before assigning hardware effects.

## Open control-flow issues

Direct calls A3C2→581B, AD1A→5800, B2F8→5803, B5E5→5812, B723→580F target an all-FF interval in this supplied image. Their runtime reachability and backing are unknown. Initial decoder incorrectly traversed FF as STX through this interval and overlapped the 5A00 entry; pass 2 stops at those targets. Indirect calls at A437 and F033 are unresolved. No assumption that the missing routines are executed or unused.
