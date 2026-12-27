/* _Z22util_number_is_power_2j
 * util_number_is_power_2(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12961
 * Address: 0x00833de0  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:util_number_is_power_2
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12961
 * Status: analysis listing
 */

00833de0 <_Z22util_number_is_power_2j>:
  833de0:	e3500000 	cmp	r0, #0	; 0x0
  833de4:	012fff1e 	bxeq	lr
  833de8:	e2403001 	sub	r3, r0, #1	; 0x1
  833dec:	e0232000 	eor	r2, r3, r0
  833df0:	e1830000 	orr	r0, r3, r0
  833df4:	e1500002 	cmp	r0, r2
  833df8:	13a00000 	movne	r0, #0	; 0x0
  833dfc:	03a00001 	moveq	r0, #1	; 0x1
  833e00:	e12fff1e 	bx	lr
