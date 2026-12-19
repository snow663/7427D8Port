#include <stdint.h>

/* V6_r4 semantic projection, not replacement firmware or an emulator.
 * Ordered bus accesses retained. Stack, CCR, timing and interrupt boundaries
 * are not modeled by these C functions. Addresses are CPU addresses.
 * No physical signal names assigned until hardware evidence is established.
 */
extern uint8_t read8(uint16_t address);
extern void write8(uint16_t address, uint8_t value);
extern void L421B(void); /* JMP $43F0; separate routine to reconstruct */

/* $40A0-$40B1: PSHA; TPA; PSHA; LDAA $0810; ORAA #$04;
 * STAA $0810; JSR $421B; PULA; TAP; PULA; RTS.
 * Machine routine saves/restores A and CCR. Transitive effects of call open.
 */
void L40A0(void) {
    write8(0x0810, (uint8_t)(read8(0x0810) | 0x04)); /* $40A3-$40A8 */
    L421B(); /* $40AB */
}

/* $40B2-$40C3: same save/restore structure, ANDA #$FB. */
void L40B2(void) {
    write8(0x0810, (uint8_t)(read8(0x0810) & 0xFB)); /* $40B5-$40BA */
    L421B(); /* $40BD */
}

/* $40C4-$40D2: save A/CCR, set bit 7, restore A/CCR. */
void L40C4(void) {
    write8(0x0830, (uint8_t)(read8(0x0830) | 0x80)); /* $40C7-$40CC */
}

/* $40D3-$40E1: save A/CCR, clear bit 6, restore A/CCR.
 * Mask BF is not the inverse of mask 80 above. Do not normalize.
 */
void L40D3(void) {
    write8(0x0830, (uint8_t)(read8(0x0830) & 0xBF)); /* $40D6-$40DB */
}

/* $40E2-$40F2: ASLA x3; ANDA #$38; PSHB; LDAB $3008;
 * ANDB #$C7; ABA; STAA $3008; PULB; RTS.
 * A returns merged value, B restored. CCR effects of ABA not modeled.
 */
uint8_t L40E2(uint8_t a) {
    uint8_t field = (uint8_t)((a << 3) & 0x38); /* $40E2-$40E5 */
    uint8_t old = read8(0x3008); /* $40E8 */
    uint8_t merged = (uint8_t)(field + (old & 0xC7)); /* $40EB-$40ED */
    write8(0x3008, merged); /* $40EE */
    return merged;
}
