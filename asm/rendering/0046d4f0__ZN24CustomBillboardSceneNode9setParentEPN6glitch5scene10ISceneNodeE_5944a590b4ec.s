/* _ZN24CustomBillboardSceneNode9setParentEPN6glitch5scene10ISceneNodeE
 * CustomBillboardSceneNode::setParent(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7473
 * Address: 0x0046d4f0  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7473
 * Status: analysis listing
 */

0046d4f0 <_ZN24CustomBillboardSceneNode9setParentEPN6glitch5scene10ISceneNodeE>:
  46d4f0:	e2512000 	subs	r2, r1, #0	; 0x0
  46d4f4:	e92d4010 	push	{r4, lr}
  46d4f8:	0a000009 	beq	46d524 <_ZN24CustomBillboardSceneNode9setParentEPN6glitch5scene10ISceneNodeE+0x34>
  46d4fc:	e59011ac 	ldr	r1, [r0, #428]
  46d500:	e1510002 	cmp	r1, r2
  46d504:	08bd8010 	popeq	{r4, pc}
  46d508:	e3a01001 	mov	r1, #1	; 0x1
  46d50c:	e58021ac 	str	r2, [r0, #428]
  46d510:	e5c011b0 	strb	r1, [r0, #432]
  46d514:	e5903000 	ldr	r3, [r0]
  46d518:	e1a0e00f 	mov	lr, pc
  46d51c:	e593f054 	ldr	pc, [r3, #84]
  46d520:	e8bd8010 	pop	{r4, pc}
  46d524:	e58021ac 	str	r2, [r0, #428]
  46d528:	e5903000 	ldr	r3, [r0]
  46d52c:	e1a0e00f 	mov	lr, pc
  46d530:	e593f054 	ldr	pc, [r3, #84]
  46d534:	e8bd8010 	pop	{r4, pc}
