/* _ZNK17CharacterAnimator29getCurrentMainAnimationLengthEv
 * CharacterAnimator::getCurrentMainAnimationLength() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33159
 * Address: 0x004cd4b0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33159
 * Status: analysis listing
 */

004cd4b0 <_ZNK17CharacterAnimator29getCurrentMainAnimationLengthEv>:
  4cd4b0:	e59003e0 	ldr	r0, [r0, #992]
  4cd4b4:	e3500000 	cmp	r0, #0	; 0x0
  4cd4b8:	012fff1e 	bxeq	lr
  4cd4bc:	e3a01000 	mov	r1, #0	; 0x0
  4cd4c0:	eafff76a 	b	4cb270 <_ZN12AnimatorTree21getAnimatorClipLengthEi>
