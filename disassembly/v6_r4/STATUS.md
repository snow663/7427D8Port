# v6_r4 first-pass archive status

2026-12-19. Historical baseline `D8_7427-v6_r4 (1).bin`, 65536 bytes, SHA-256 `c3f29be0f9ef1764c0efa7c4b624a2d3a876ff0277ca7e584c3c19c06760fe15`. Current engine image not supplied. No firmware changes.

All three archived files have Git blob hashes verified against local artifacts:

- `D8_7427-v6_r4.asm`: `98dfda509fde71356b991c3acb083bdd9797c05c`
- `D8_7427-v6_r4.txt`: `e36e3a745ac9a44b5335d1dfa8c046c5a9094a8b`
- `../../tools/disassemble_hc11.py`: `23214932cee571770868dd60771271e428ca3a1a`

This snapshot is separate from the earlier README's pass-2 results. It has 5717 candidate instructions, 13287 candidate instruction bytes and 111 distinct identified call destinations including table targets. Reconstruction from annotated raw bytes passed; this is NOT a mnemonic assembler round trip. Code/data classification, opcode coverage, indirect flow, hardware semantics and comparison against factory images remain incomplete. Do not flash or treat unclassified ROM as free space.

## Follow-up: indexed call F033

Direct baseline byte inspection: F030 `FE 02 AE` LDX $02AE; F033 `AD 00` JSR 0,X. X is a big-endian 16-bit value at $02AE–$02AF. F03E `FE 02 AE` loads the same value; F041 `18 CE 02 B0` LDY #$02B0; F045 `C6 20` LDAB #$20. F047–F051 copies 32 bytes from $02B0 onward to the destination in X. F052 `73 02 84` COM $0284. EF60 `18 CE 02 AE` LDY #$02AE and EF79 `18 E7 00` STAB 0,Y demonstrate a possible byte producer (Y may instead be $02B9 via EF6F). Mode gating at F01B–F03D uses $0284 and bit 0 at $01. F033 therefore cannot be resolved to a fixed ROM address from these instructions alone. Hypothesis: service/data-transfer path; full producer tracing, input origin, execution conditions, donor comparison and any RAM execution remain unresolved.

## Follow-up: calls to apparent fill

Direct inspection confirms all 512 bytes at file offsets $5800–$59FF are FF in this image. Raw call bytes: AD1A BD5800; B2F8 BD5803; ECF9 BD5806; ED0A BD580C; B723 BD580F; B5E5 BD5812; DD28 BD5815; A3C2 BD581B. This establishes encoded calls in candidate paths, not that these paths execute or that the physical target returns FF. Mapping and reachability must be resolved before any fix; no changes proposed.
