/* _ZN17CharacterAnimator21setMainAnimationScaleEff
 * CharacterAnimator::setMainAnimationScale(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10411
 * Address: 0x004cecc0  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10411
 * Status: analysis listing
 */

004cecc0 <_ZN17CharacterAnimator21setMainAnimationScaleEff>:
  4cecc0:	e92d4070 	push	{r4, r5, r6, lr}
  4cecc4:	e1a04000 	mov	r4, r0
  4cecc8:	e1a05002 	mov	r5, r2
  4ceccc:	e59003e0 	ldr	r0, [r0, #992]
  4cecd0:	e1a02001 	mov	r2, r1
  4cecd4:	e3a01000 	mov	r1, #0	; 0x0
  4cecd8:	ebfff129 	bl	4cb184 <_ZN12AnimatorTree16setAnimatorScaleEif>
  4cecdc:	e59403e0 	ldr	r0, [r4, #992]
  4cece0:	e1a02005 	mov	r2, r5
  4cece4:	e3a01004 	mov	r1, #4	; 0x4
  4cece8:	e8bd4070 	pop	{r4, r5, r6, lr}
  4cecec:	eafff124 	b	4cb184 <_ZN12AnimatorTree16setAnimatorScaleEif>
