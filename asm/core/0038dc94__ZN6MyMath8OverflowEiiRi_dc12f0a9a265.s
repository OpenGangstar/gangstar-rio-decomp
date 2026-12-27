/* _ZN6MyMath8OverflowEiiRi
 * MyMath::Overflow(int, int, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25268
 * Address: 0x0038dc94  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25268
 * Status: analysis listing
 */

0038dc94 <_ZN6MyMath8OverflowEiiRi>:
  38dc94:	e1a03000 	mov	r3, r0
  38dc98:	e5920000 	ldr	r0, [r2]
  38dc9c:	e1500003 	cmp	r0, r3
  38dca0:	c5821000 	strgt	r1, [r2]
  38dca4:	c3a00001 	movgt	r0, #1	; 0x1
  38dca8:	c12fff1e 	bxgt	lr
  38dcac:	e1500001 	cmp	r0, r1
  38dcb0:	b5823000 	strlt	r3, [r2]
  38dcb4:	a3a00000 	movge	r0, #0	; 0x0
  38dcb8:	b3a00001 	movlt	r0, #1	; 0x1
  38dcbc:	e12fff1e 	bx	lr
