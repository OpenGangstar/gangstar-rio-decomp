/* _ZN9GS3DStuff8drawNodeEPN6glitch5scene10ISceneNodeE
 * GS3DStuff::drawNode(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31394
 * Address: 0x003a9654  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 31394
 * Status: analysis listing
 */

003a9654 <_ZN9GS3DStuff8drawNodeEPN6glitch5scene10ISceneNodeE>:
  3a9654:	e92d4030 	push	{r4, r5, lr}
  3a9658:	e2504000 	subs	r4, r0, #0	; 0x0
  3a965c:	e24dd014 	sub	sp, sp, #20	; 0x14
  3a9660:	0a000009 	beq	3a968c <_ZN9GS3DStuff8drawNodeEPN6glitch5scene10ISceneNodeE+0x38>
  3a9664:	e28d5004 	add	r5, sp, #4	; 0x4
  3a9668:	e1a01004 	mov	r1, r4
  3a966c:	e1a00005 	mov	r0, r5
  3a9670:	eb0bbc9a 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  3a9674:	e3002000 	movw	r2, #0	; 0x0
  3a9678:	e1a00005 	mov	r0, r5
  3a967c:	e3a01000 	mov	r1, #0	; 0x0
  3a9680:	e3e03000 	mvn	r3, #0	; 0x0
  3a9684:	e34420a0 	movt	r2, #16544	; 0x40a0
  3a9688:	eb002742 	bl	3b3398 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  3a968c:	e5b450dc 	ldr	r5, [r4, #220]!
  3a9690:	ea000003 	b	3a96a4 <_ZN9GS3DStuff8drawNodeEPN6glitch5scene10ISceneNodeE+0x50>
  3a9694:	e3550000 	cmp	r5, #0	; 0x0
  3a9698:	01a00005 	moveq	r0, r5
  3a969c:	ebffffec 	bl	3a9654 <_ZN9GS3DStuff8drawNodeEPN6glitch5scene10ISceneNodeE>
  3a96a0:	e5955000 	ldr	r5, [r5]
  3a96a4:	e1540005 	cmp	r4, r5
  3a96a8:	e2450004 	sub	r0, r5, #4	; 0x4
  3a96ac:	1afffff8 	bne	3a9694 <_ZN9GS3DStuff8drawNodeEPN6glitch5scene10ISceneNodeE+0x40>
  3a96b0:	e28dd014 	add	sp, sp, #20	; 0x14
  3a96b4:	e8bd8030 	pop	{r4, r5, pc}
