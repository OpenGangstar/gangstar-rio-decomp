/* _ZNK17CharacterAnimator16isAnimationEndedEb
 * CharacterAnimator::isAnimationEnded(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18157
 * Address: 0x004cd4a0  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18157
 * Status: analysis listing
 */

004cd4a0 <_ZNK17CharacterAnimator16isAnimationEndedEb>:
  4cd4a0:	e3510000 	cmp	r1, #0	; 0x0
  4cd4a4:	15d00412 	ldrbne	r0, [r0, #1042]
  4cd4a8:	05d0043a 	ldrbeq	r0, [r0, #1082]
  4cd4ac:	e12fff1e 	bx	lr
