/* _ZN5JesusC2Eb
 * Jesus::Jesus(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21331
 * Address: 0x004f8880  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Jesus
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21331
 * Status: analysis listing
 */

004f8880 <_ZN5JesusC2Eb>:
  4f8880:	e92d4070 	push	{r4, r5, r6, lr}
  4f8884:	e59f4028 	ldr	r4, [pc, #40]	; 4f88b4 <_ZN5JesusC2Eb+0x34>
  4f8888:	e1a05000 	mov	r5, r0
  4f888c:	ebfff781 	bl	4f6698 <_ZN10GameObjectC2Eb>
  4f8890:	e59f3020 	ldr	r3, [pc, #32]	; 4f88b8 <_ZN5JesusC2Eb+0x38>
  4f8894:	e08f4004 	add	r4, pc, r4
  4f8898:	e1a00005 	mov	r0, r5
  4f889c:	e7943003 	ldr	r3, [r4, r3]
  4f88a0:	e2832e16 	add	r2, r3, #352	; 0x160
  4f88a4:	e2833008 	add	r3, r3, #8	; 0x8
  4f88a8:	e5852004 	str	r2, [r5, #4]
  4f88ac:	e5853000 	str	r3, [r5]
  4f88b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f88b4:	0098cc10 	.word	0x0098cc10
  4f88b8:	00001d94 	.word	0x00001d94
