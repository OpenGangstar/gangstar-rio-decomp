/* _ZN17CharacterAnimator23setMainAnimationWeightsEff
 * CharacterAnimator::setMainAnimationWeights(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19833
 * Address: 0x004cecf0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19833
 * Status: analysis listing
 */

004cecf0 <_ZN17CharacterAnimator23setMainAnimationWeightsEff>:
  4cecf0:	e92d4070 	push	{r4, r5, r6, lr}
  4cecf4:	e1a03001 	mov	r3, r1
  4cecf8:	e1a04000 	mov	r4, r0
  4cecfc:	e1a05002 	mov	r5, r2
  4ced00:	e59003e0 	ldr	r0, [r0, #992]
  4ced04:	e3a01003 	mov	r1, #3	; 0x3
  4ced08:	e3a02000 	mov	r2, #0	; 0x0
  4ced0c:	ebfff139 	bl	4cb1f8 <_ZN12AnimatorTree16setBlenderWeightEiif>
  4ced10:	e59403e0 	ldr	r0, [r4, #992]
  4ced14:	e1a03005 	mov	r3, r5
  4ced18:	e3a01003 	mov	r1, #3	; 0x3
  4ced1c:	e3a02001 	mov	r2, #1	; 0x1
  4ced20:	e8bd4070 	pop	{r4, r5, r6, lr}
  4ced24:	eafff133 	b	4cb1f8 <_ZN12AnimatorTree16setBlenderWeightEiif>
