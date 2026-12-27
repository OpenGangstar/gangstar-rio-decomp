/* _ZN17CharacterAnimator21setMainAnimationClipsEii
 * CharacterAnimator::setMainAnimationClips(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11594
 * Address: 0x004ced58  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11594
 * Status: analysis listing
 */

004ced58 <_ZN17CharacterAnimator21setMainAnimationClipsEii>:
  4ced58:	e92d4070 	push	{r4, r5, r6, lr}
  4ced5c:	e1a04002 	mov	r4, r2
  4ced60:	e1a05000 	mov	r5, r0
  4ced64:	e1a02001 	mov	r2, r1
  4ced68:	e59003e0 	ldr	r0, [r0, #992]
  4ced6c:	e3a01000 	mov	r1, #0	; 0x0
  4ced70:	ebfff0c7 	bl	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
  4ced74:	e3740001 	cmn	r4, #1	; 0x1
  4ced78:	08bd8070 	popeq	{r4, r5, r6, pc}
  4ced7c:	e59503e0 	ldr	r0, [r5, #992]
  4ced80:	e1a02004 	mov	r2, r4
  4ced84:	e3a01004 	mov	r1, #4	; 0x4
  4ced88:	e8bd4070 	pop	{r4, r5, r6, lr}
  4ced8c:	eafff0c0 	b	4cb094 <_ZN12AnimatorTree15setAnimatorClipEii>
