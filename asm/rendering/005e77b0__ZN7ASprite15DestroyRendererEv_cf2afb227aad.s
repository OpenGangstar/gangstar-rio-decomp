/* _ZN7ASprite15DestroyRendererEv
 * ASprite::DestroyRenderer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31318
 * Address: 0x005e77b0  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 31318
 * Status: analysis listing
 */

005e77b0 <_ZN7ASprite15DestroyRendererEv>:
  5e77b0:	e92d4070 	push	{r4, r5, r6, lr}
  5e77b4:	e59f4034 	ldr	r4, [pc, #52]	; 5e77f0 <_ZN7ASprite15DestroyRendererEv+0x40>
  5e77b8:	e59f5034 	ldr	r5, [pc, #52]	; 5e77f4 <_ZN7ASprite15DestroyRendererEv+0x44>
  5e77bc:	e08f4004 	add	r4, pc, r4
  5e77c0:	e7943005 	ldr	r3, [r4, r5]
  5e77c4:	e5933000 	ldr	r3, [r3]
  5e77c8:	e3530000 	cmp	r3, #0	; 0x0
  5e77cc:	0a000003 	beq	5e77e0 <_ZN7ASprite15DestroyRendererEv+0x30>
  5e77d0:	e1a00003 	mov	r0, r3
  5e77d4:	e5933000 	ldr	r3, [r3]
  5e77d8:	e1a0e00f 	mov	lr, pc
  5e77dc:	e593f004 	ldr	pc, [r3, #4]
  5e77e0:	e7943005 	ldr	r3, [r4, r5]
  5e77e4:	e3a02000 	mov	r2, #0	; 0x0
  5e77e8:	e5832000 	str	r2, [r3]
  5e77ec:	e8bd8070 	pop	{r4, r5, r6, pc}
  5e77f0:	0089dce8 	.word	0x0089dce8
  5e77f4:	000034bc 	.word	0x000034bc
