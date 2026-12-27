/* _ZN9GS3DStuff19SetDebugDataVisibleEPN6glitch5scene10ISceneNodeEi
 * GS3DStuff::SetDebugDataVisible(glitch::scene::ISceneNode*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26567
 * Address: 0x003a961c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 26567
 * Status: analysis listing
 */

003a961c <_ZN9GS3DStuff19SetDebugDataVisibleEPN6glitch5scene10ISceneNodeEi>:
  3a961c:	e92d4070 	push	{r4, r5, r6, lr}
  3a9620:	e1a05000 	mov	r5, r0
  3a9624:	e1a06001 	mov	r6, r1
  3a9628:	e5b540dc 	ldr	r4, [r5, #220]!
  3a962c:	ea000004 	b	3a9644 <_ZN9GS3DStuff19SetDebugDataVisibleEPN6glitch5scene10ISceneNodeEi+0x28>
  3a9630:	e3540000 	cmp	r4, #0	; 0x0
  3a9634:	e1a01006 	mov	r1, r6
  3a9638:	01a00004 	moveq	r0, r4
  3a963c:	ebfffff6 	bl	3a961c <_ZN9GS3DStuff19SetDebugDataVisibleEPN6glitch5scene10ISceneNodeEi>
  3a9640:	e5944000 	ldr	r4, [r4]
  3a9644:	e1550004 	cmp	r5, r4
  3a9648:	e2440004 	sub	r0, r4, #4	; 0x4
  3a964c:	1afffff7 	bne	3a9630 <_ZN9GS3DStuff19SetDebugDataVisibleEPN6glitch5scene10ISceneNodeEi+0x14>
  3a9650:	e8bd8070 	pop	{r4, r5, r6, pc}
