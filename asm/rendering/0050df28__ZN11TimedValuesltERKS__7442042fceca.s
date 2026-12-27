/* _ZN11TimedValuesltERKS_
 * TimedValues::operator<(TimedValues const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3845
 * Address: 0x0050df28  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3845
 * Status: analysis listing
 */

0050df28 <_ZN11TimedValuesltERKS_>:
  50df28:	e5903000 	ldr	r3, [r0]
  50df2c:	e5910000 	ldr	r0, [r1]
  50df30:	e1530000 	cmp	r3, r0
  50df34:	a3a00000 	movge	r0, #0	; 0x0
  50df38:	b3a00001 	movlt	r0, #1	; 0x1
  50df3c:	e12fff1e 	bx	lr
