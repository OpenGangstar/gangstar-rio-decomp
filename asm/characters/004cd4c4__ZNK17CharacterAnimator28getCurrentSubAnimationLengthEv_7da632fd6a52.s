/* _ZNK17CharacterAnimator28getCurrentSubAnimationLengthEv
 * CharacterAnimator::getCurrentSubAnimationLength() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22769
 * Address: 0x004cd4c4  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22769
 * Status: analysis listing
 */

004cd4c4 <_ZNK17CharacterAnimator28getCurrentSubAnimationLengthEv>:
  4cd4c4:	e59003e0 	ldr	r0, [r0, #992]
  4cd4c8:	e3500000 	cmp	r0, #0	; 0x0
  4cd4cc:	012fff1e 	bxeq	lr
  4cd4d0:	e3a01001 	mov	r1, #1	; 0x1
  4cd4d4:	eafff765 	b	4cb270 <_ZN12AnimatorTree21getAnimatorClipLengthEi>
