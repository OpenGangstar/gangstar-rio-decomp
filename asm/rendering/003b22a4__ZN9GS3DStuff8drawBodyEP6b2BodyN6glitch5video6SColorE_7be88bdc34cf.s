/* _ZN9GS3DStuff8drawBodyEP6b2BodyN6glitch5video6SColorE
 * GS3DStuff::drawBody(b2Body*, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27651
 * Address: 0x003b22a4  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 27651
 * Status: analysis listing
 */

003b22a4 <_ZN9GS3DStuff8drawBodyEP6b2BodyN6glitch5video6SColorE>:
  3b22a4:	e92d4070 	push	{r4, r5, r6, lr}
  3b22a8:	e5904078 	ldr	r4, [r0, #120]
  3b22ac:	e1a05001 	mov	r5, r1
  3b22b0:	e3540000 	cmp	r4, #0	; 0x0
  3b22b4:	08bd8070 	popeq	{r4, r5, r6, pc}
  3b22b8:	e1a00004 	mov	r0, r4
  3b22bc:	e1a01005 	mov	r1, r5
  3b22c0:	eb000003 	bl	3b22d4 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE>
  3b22c4:	e594401c 	ldr	r4, [r4, #28]
  3b22c8:	e3540000 	cmp	r4, #0	; 0x0
  3b22cc:	1afffff9 	bne	3b22b8 <_ZN9GS3DStuff8drawBodyEP6b2BodyN6glitch5video6SColorE+0x14>
  3b22d0:	e8bd8070 	pop	{r4, r5, r6, pc}
