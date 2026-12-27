/* _ZN5JesusC1Eb
 * Jesus::Jesus(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14686
 * Address: 0x004f88bc  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Jesus
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14686
 * Status: analysis listing
 */

004f88bc <_ZN5JesusC1Eb>:
  4f88bc:	e92d4070 	push	{r4, r5, r6, lr}
  4f88c0:	e59f4028 	ldr	r4, [pc, #40]	; 4f88f0 <_ZN5JesusC1Eb+0x34>
  4f88c4:	e1a05000 	mov	r5, r0
  4f88c8:	ebfff772 	bl	4f6698 <_ZN10GameObjectC2Eb>
  4f88cc:	e59f3020 	ldr	r3, [pc, #32]	; 4f88f4 <_ZN5JesusC1Eb+0x38>
  4f88d0:	e08f4004 	add	r4, pc, r4
  4f88d4:	e1a00005 	mov	r0, r5
  4f88d8:	e7943003 	ldr	r3, [r4, r3]
  4f88dc:	e2832e16 	add	r2, r3, #352	; 0x160
  4f88e0:	e2833008 	add	r3, r3, #8	; 0x8
  4f88e4:	e5852004 	str	r2, [r5, #4]
  4f88e8:	e5853000 	str	r3, [r5]
  4f88ec:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f88f0:	0098cbd4 	.word	0x0098cbd4
  4f88f4:	00001d94 	.word	0x00001d94
