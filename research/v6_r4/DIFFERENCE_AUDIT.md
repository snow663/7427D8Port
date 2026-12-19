# V6_r4 difference audit — 2026-12-19

## Inputs and identity
- Historical port: D8_7427-v6_r4 (1).bin, 65536 bytes, SHA256 c3f29be0f9ef1764c0efa7c4b624a2d3a876ff0277ca7e584c3c19c06760fe15. Offsets 0000–3FFF FF padding. Stored and calculated upper-ROM additive checksum 2D37.
- V6_r3: 65536 bytes, SHA256 a9320f8b74f716549f3484f85a378e8bdb2ddc4504cc263b7e8cb689ad5bf50a, checksum 37DF.
- D8-v3-idle-async.bin: 65536 bytes, SHA256 8d5b57291f231bd2b145be61cbd4dacbbdb4748ad60f2558ef8ce28b0a0c8046, checksum 3641. Not established as exact V3 parent.
- Factory BMHM: reconstructed 49152 bytes at 4000–FFFF from snow663/7427HWContract commit 4578f689b8caf1b300ba97bdb9c2703a7ede2dd7, maps/structure/bmhm_ownership_rom_evidence.json blob 8d3e778c62cf15c63e087b149564909c81690b70, prefixed with 16384 FF bytes. Independently calculated full SHA256 6188975246cf0042979f3a1694e3d43a2985a1452e7547a3b9e8a66d10e65004, matches repository reference identity. Physical original not separately obtained.
- Stock BAMW: expected SHA256 00b68d760a5a7c610957ae531a124d6f292bc3a8bcf34471ce1eeff03ddff0e8, 32768 bytes at CPU 8000–FFFF. Repository identifies original as 85/BAMW.BIN in 85.zip; not found in available uploads. Complete donor difference audit blocked. Do not substitute BANF or HAC listing.

## Historical port comparison
V6_r3 to r4: 199 differing bytes, four contiguous ranges: 8006–8007, 800F, 801D, 8030–80F2. No differences outside 8000–9FFF.
V3-idle-async to r4: 349 differing bytes, 37 contiguous ranges. 315 in 8000–9FFF, 32 at 6000–601F, two at D6E4–D6E5. At D6E3 BD E9 0E becomes BD 60 00. Wrapper: JSR E90E; A=80 writes 01FD,01A2; A=66 writes 0167; A=0 writes 020A,021E,0210,0220; A=80; RTS. E90E bytes CE 02 32 86 80 A7 00 08 8C 02 41 23 F8 39: writes 80 to 0232–0241 inclusive. Semantic roles and flags/consumer implications remain to verify against BAMW.

## Cross-ROM transfers
See cross_rom_transfers.csv: 67 prior-pass candidate upper-to-lower and 18 lower-to-upper extended JSR/JMP, 41 and 2 extra raw matches respectively, plus three vector words. Raw scan does not establish reachability or include all computed transfers. First-pass opcode table and instruction boundaries not independently closed. No claim of exhaustive executable transfers.

## 5800 extension boundary — refined
5800–59FF all FF in this exact port image. Nine candidate calls have immediately preceding BRCLR direct 43 mask 40: A3C2, AD1A, B2F8, B5E5, B723, D836, DD28, DFC8, ECF9. D836 and DFC8 were missed by prior traversal; locally aligned raw patterns only. D836 gate at D832 skips five bytes (call and following conditional branch); DFC8 gate at DFC4 skips three. ED02 FE5800; ED05 8C7E58; ED08 2603; ED0A BD580C. ED0A is admitted only if read word 5800 equals 7E58 on that path. Under ordinary ROM read mapping the recorded FF FF does not match. Remaining issue: bit 6 of 0043 lifetime, including direct/indirect writers, retained state and alias effects; not proved unreachable. Stock repository reports ten out-of-image extension calls, not independently verified against BAMW. No firmware defect established.

## Target startup comparison
Port 4001–4011 and factory 7100–7110 have the same prefix bytes 8E03FF CE1000 8603 A73D CE3000 86B8 A739 (SP, INIT, then register page selection and write). Actual port adds SEI at 4000, moves 861B A735 before 8603 A724 and 1D3820; factory ordering differs. Port 406B–4079 and factory CCA1–CCB0 set HPRIO 15, CSCTL AC, CSGSIZ CB, CSGADR 00 (port clears A with CLRA, factory loads immediate 00). Software register values match; exact chip-select decoding, board effects and interrupt context still require independent verification. Factory F400 onward accesses 3060,3062,3064,3067. Port adaptation must be traced independently, not assumed equivalent.

## Next steps
Obtain exact stock BAMW; run full difference ledger; classify changed regions through consumers and control flow. Close 0043 bit6 admission and computed transfers; compare IRQ/OC1/OC2 handlers and peripheral configuration against both stock references. Keep this snapshot separate from current engine firmware. No firmware modified, no bench or emulation tests performed.
