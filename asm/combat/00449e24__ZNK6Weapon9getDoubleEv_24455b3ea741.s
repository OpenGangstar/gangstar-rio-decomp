/* _ZNK6Weapon9getDoubleEv
 * Weapon::getDouble() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9415
 * Address: 0x00449e24  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9415
 * Status: analysis listing
 */

00449e24 <_ZNK6Weapon9getDoubleEv>:
  449e24:	e5903080 	ldr	r3, [r0, #128]
  449e28:	e2433008 	sub	r3, r3, #8	; 0x8
  449e2c:	e353000c 	cmp	r3, #12	; 0xc
  449e30:	83e00000 	mvnhi	r0, #0	; 0x0
  449e34:	812fff1e 	bxhi	lr
  449e38:	e59f2008 	ldr	r2, [pc, #8]	; 449e48 <_ZNK6Weapon9getDoubleEv+0x24>
  449e3c:	e08f2002 	add	r2, pc, r2
  449e40:	e7920103 	ldr	r0, [r2, r3, lsl #2]
  449e44:	e12fff1e 	bx	lr
  449e48:	008ed698 	.word	0x008ed698
