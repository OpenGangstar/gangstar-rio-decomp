/* _ZN6Weapon33getProjectileMetatypeFromAmmoTypeEi
 * Weapon::getProjectileMetatypeFromAmmoType(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1897
 * Address: 0x00449a50  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1897
 * Status: analysis listing
 */

00449a50 <_ZN6Weapon33getProjectileMetatypeFromAmmoTypeEi>:
  449a50:	e2400007 	sub	r0, r0, #7	; 0x7
  449a54:	e350000b 	cmp	r0, #11	; 0xb
  449a58:	83e00000 	mvnhi	r0, #0	; 0x0
  449a5c:	812fff1e 	bxhi	lr
  449a60:	e59f3008 	ldr	r3, [pc, #8]	; 449a70 <_ZN6Weapon33getProjectileMetatypeFromAmmoTypeEi+0x20>
  449a64:	e08f3003 	add	r3, pc, r3
  449a68:	e7930100 	ldr	r0, [r3, r0, lsl #2]
  449a6c:	e12fff1e 	bx	lr
  449a70:	008eda30 	.word	0x008eda30
