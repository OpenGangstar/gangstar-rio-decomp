/* _ZNK6Weapon12isDoubleBaseEv
 * Weapon::isDoubleBase() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34758
 * Address: 0x00449df8  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34758
 * Status: analysis listing
 */

00449df8 <_ZNK6Weapon12isDoubleBaseEv>:
  449df8:	e5903080 	ldr	r3, [r0, #128]
  449dfc:	e2432008 	sub	r2, r3, #8	; 0x8
  449e00:	e352000c 	cmp	r2, #12	; 0xc
  449e04:	83a00000 	movhi	r0, #0	; 0x0
  449e08:	812fff1e 	bxhi	lr
  449e0c:	e59f200c 	ldr	r2, [pc, #12]	; 449e20 <_ZNK6Weapon12isDoubleBaseEv+0x28>
  449e10:	e08f2002 	add	r2, pc, r2
  449e14:	e0823003 	add	r3, r2, r3
  449e18:	e5530008 	ldrb	r0, [r3, #-8]
  449e1c:	e12fff1e 	bx	lr
  449e20:	008ed6b4 	.word	0x008ed6b4
