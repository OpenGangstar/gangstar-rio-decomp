/* _ZN10GameObject5cleanEv
 * GameObject::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35042
 * Address: 0x004f74b0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 35042
 * Status: analysis listing
 */

004f74b0 <_ZN10GameObject5cleanEv>:
  4f74b0:	e92d4070 	push	{r4, r5, r6, lr}
  4f74b4:	e1a05000 	mov	r5, r0
  4f74b8:	e1a04000 	mov	r4, r0
  4f74bc:	e49530b0 	ldr	r3, [r5], #176
  4f74c0:	e1a0e00f 	mov	lr, pc
  4f74c4:	e593f100 	ldr	pc, [r3, #256]
  4f74c8:	e59f301c 	ldr	r3, [pc, #28]	; 4f74ec <_ZN10GameObject5cleanEv+0x3c>
  4f74cc:	e1a01005 	mov	r1, r5
  4f74d0:	e3a02001 	mov	r2, #1	; 0x1
  4f74d4:	e79f3003 	ldr	r3, [pc, r3]
  4f74d8:	e5930000 	ldr	r0, [r3]
  4f74dc:	ebfb60c7 	bl	3cf800 <_Z11DestroyBodyP7b2WorldRP6b2Bodyb>
  4f74e0:	e3a03000 	mov	r3, #0	; 0x0
  4f74e4:	e58430b4 	str	r3, [r4, #180]
  4f74e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f74ec:	0098f8fc 	.word	0x0098f8fc
