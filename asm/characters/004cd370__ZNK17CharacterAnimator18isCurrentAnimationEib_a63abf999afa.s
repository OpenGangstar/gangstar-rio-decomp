/* _ZNK17CharacterAnimator18isCurrentAnimationEib
 * CharacterAnimator::isCurrentAnimation(int, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25016
 * Address: 0x004cd370  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25016
 * Status: analysis listing
 */

004cd370 <_ZNK17CharacterAnimator18isCurrentAnimationEib>:
  4cd370:	e3520000 	cmp	r2, #0	; 0x0
  4cd374:	1a000000 	bne	4cd37c <_ZNK17CharacterAnimator18isCurrentAnimationEib+0xc>
  4cd378:	ea000025 	b	4cd414 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>
  4cd37c:	eaffffff 	b	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
