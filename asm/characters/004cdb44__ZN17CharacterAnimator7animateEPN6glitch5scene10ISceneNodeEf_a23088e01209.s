/* _ZN17CharacterAnimator7animateEPN6glitch5scene10ISceneNodeEf
 * CharacterAnimator::animate(glitch::scene::ISceneNode*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1961
 * Address: 0x004cdb44  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1961
 * Status: analysis listing
 */

004cdb44 <_ZN17CharacterAnimator7animateEPN6glitch5scene10ISceneNodeEf>:
  4cdb44:	e92d4070 	push	{r4, r5, r6, lr}
  4cdb48:	e59033e0 	ldr	r3, [r0, #992]
  4cdb4c:	e1a05001 	mov	r5, r1
  4cdb50:	e1a04002 	mov	r4, r2
  4cdb54:	e5933004 	ldr	r3, [r3, #4]
  4cdb58:	e1a00003 	mov	r0, r3
  4cdb5c:	e5933000 	ldr	r3, [r3]
  4cdb60:	e1a0e00f 	mov	lr, pc
  4cdb64:	e593f008 	ldr	pc, [r3, #8]
  4cdb68:	e1a01005 	mov	r1, r5
  4cdb6c:	e1a02004 	mov	r2, r4
  4cdb70:	e5903000 	ldr	r3, [r0]
  4cdb74:	e1a0e00f 	mov	lr, pc
  4cdb78:	e593f010 	ldr	pc, [r3, #16]
  4cdb7c:	e8bd8070 	pop	{r4, r5, r6, pc}
