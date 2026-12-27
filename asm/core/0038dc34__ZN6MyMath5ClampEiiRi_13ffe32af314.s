/* _ZN6MyMath5ClampEiiRi
 * MyMath::Clamp(int, int, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16645
 * Address: 0x0038dc34  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16645
 * Status: analysis listing
 */

0038dc34 <_ZN6MyMath5ClampEiiRi>:
  38dc34:	e5923000 	ldr	r3, [r2]
  38dc38:	e1530000 	cmp	r3, r0
  38dc3c:	c5820000 	strgt	r0, [r2]
  38dc40:	c3a00001 	movgt	r0, #1	; 0x1
  38dc44:	c12fff1e 	bxgt	lr
  38dc48:	e1530001 	cmp	r3, r1
  38dc4c:	b5821000 	strlt	r1, [r2]
  38dc50:	a3a00000 	movge	r0, #0	; 0x0
  38dc54:	b3a00001 	movlt	r0, #1	; 0x1
  38dc58:	e12fff1e 	bx	lr
