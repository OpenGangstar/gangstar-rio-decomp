/* _ZN17CharacterAnimator11resetMotionEPN6glitch5scene10ISceneNodeEi
 * CharacterAnimator::resetMotion(glitch::scene::ISceneNode*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23505
 * Address: 0x004cdb80  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23505
 * Status: analysis listing
 */

004cdb80 <_ZN17CharacterAnimator11resetMotionEPN6glitch5scene10ISceneNodeEi>:
  4cdb80:	e92d4070 	push	{r4, r5, r6, lr}
  4cdb84:	e1a04002 	mov	r4, r2
  4cdb88:	e3a02000 	mov	r2, #0	; 0x0
  4cdb8c:	e1a05000 	mov	r5, r0
  4cdb90:	ebffffeb 	bl	4cdb44 <_ZN17CharacterAnimator7animateEPN6glitch5scene10ISceneNodeEf>
  4cdb94:	e1a00005 	mov	r0, r5
  4cdb98:	e1a03004 	mov	r3, r4
  4cdb9c:	e3a01000 	mov	r1, #0	; 0x0
  4cdba0:	e3a02001 	mov	r2, #1	; 0x1
  4cdba4:	e8bd4070 	pop	{r4, r5, r6, lr}
  4cdba8:	eaffffff 	b	4cdbac <_ZN17CharacterAnimator12updateMotionEbbi>
