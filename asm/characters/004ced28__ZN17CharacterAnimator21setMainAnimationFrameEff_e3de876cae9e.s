/* _ZN17CharacterAnimator21setMainAnimationFrameEff
 * CharacterAnimator::setMainAnimationFrame(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9123
 * Address: 0x004ced28  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9123
 * Status: analysis listing
 */

004ced28 <_ZN17CharacterAnimator21setMainAnimationFrameEff>:
  4ced28:	e92d4070 	push	{r4, r5, r6, lr}
  4ced2c:	e1a04000 	mov	r4, r0
  4ced30:	e1a05002 	mov	r5, r2
  4ced34:	e59003e0 	ldr	r0, [r0, #992]
  4ced38:	e1a02001 	mov	r2, r1
  4ced3c:	e3a01000 	mov	r1, #0	; 0x0
  4ced40:	ebfff813 	bl	4ccd94 <_ZN12AnimatorTree16setAnimatorFrameEif>
  4ced44:	e59403e0 	ldr	r0, [r4, #992]
  4ced48:	e1a02005 	mov	r2, r5
  4ced4c:	e3a01004 	mov	r1, #4	; 0x4
  4ced50:	e8bd4070 	pop	{r4, r5, r6, lr}
  4ced54:	eafff80e 	b	4ccd94 <_ZN12AnimatorTree16setAnimatorFrameEif>
