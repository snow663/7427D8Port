# 7427D8Port

Byte-backed reconstruction of the 7060 D8 firmware port to GM 16197427 hardware. Preserve implemented behavior; reconstruction does not authorize firmware changes.

## Baseline

Latest supplied historical image: `D8_7427-v6_r4 (1).bin`, 65536 bytes, SHA-256 `c3f29be0f9ef1764c0efa7c4b624a2d3a876ff0277ca7e584c3c19c06760fe15`. Owner reports V3 and V6_r4 ran correctly and V6_r4 is calibration changes on V3. Current engine firmware is newer and not supplied. Do not use historical images as an approved modification baseline.

Observed reset vector F1BA; stored and computed additive D8 checksum 2D37 (sum of offsets 8008–FFFF modulo 65536). Offsets 0000–3FFF are FF padding. CPU/file identity mapping for ROM is consistent with reset and absolute transfer operands; board decoding still requires verification.

## Evidence

- Donor: https://github.com/snow663/7060HWContract
- Factory target: https://github.com/snow663/7427HWContract
- Actual port bytes govern implemented software behavior. Factory binaries must be checked independently; repository annotations alone are not proof.

## Initial analysis

Preliminary direct-flow pass 2: 4554 candidate instructions, 959 below 8000. Opcode table not independently validated; indirect paths incomplete. Calls into the all-FF interval 5800–59FF are unresolved; do not decode that interval as ordinary code. Initial disassembly is not reassemblable source. No physical validation or factory binary comparison performed in this pass.

See [startup trace](docs/startup.md). Original binary not published here.
