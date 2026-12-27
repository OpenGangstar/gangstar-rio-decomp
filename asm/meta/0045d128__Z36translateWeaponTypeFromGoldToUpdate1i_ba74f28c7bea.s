/* _Z36translateWeaponTypeFromGoldToUpdate1i
 * translateWeaponTypeFromGoldToUpdate1(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33047
 * Address: 0x0045d128  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:translateWeaponTypeFromGoldToUpdate1
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33047
 * Status: analysis listing
 */

0045d128 <_Z36translateWeaponTypeFromGoldToUpdate1i>:
  45d128:	e2400001 	sub	r0, r0, #1	; 0x1
  45d12c:	e350001b 	cmp	r0, #27	; 0x1b
  45d130:	83e00000 	mvnhi	r0, #0	; 0x0
  45d134:	812fff1e 	bxhi	lr
  45d138:	e59f3008 	ldr	r3, [pc, #8]	; 45d148 <_Z36translateWeaponTypeFromGoldToUpdate1i+0x20>
  45d13c:	e08f3003 	add	r3, pc, r3
  45d140:	e7930100 	ldr	r0, [r3, r0, lsl #2]
  45d144:	e12fff1e 	bx	lr
  45d148:	008dda18 	.word	0x008dda18
