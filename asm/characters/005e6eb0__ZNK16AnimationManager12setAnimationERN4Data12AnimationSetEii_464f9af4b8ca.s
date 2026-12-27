/* _ZNK16AnimationManager12setAnimationERN4Data12AnimationSetEii
 * AnimationManager::setAnimation(Data::AnimationSet&, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31925
 * Address: 0x005e6eb0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31925
 * Status: analysis listing
 */

005e6eb0 <_ZNK16AnimationManager12setAnimationERN4Data12AnimationSetEii>:
  5e6eb0:	e3520000 	cmp	r2, #0	; 0x0
  5e6eb4:	ba000003 	blt	5e6ec8 <_ZNK16AnimationManager12setAnimationERN4Data12AnimationSetEii+0x18>
  5e6eb8:	e5900048 	ldr	r0, [r0, #72]
  5e6ebc:	e1520000 	cmp	r2, r0
  5e6ec0:	b1a02102 	lsllt	r2, r2, #2
  5e6ec4:	ba000000 	blt	5e6ecc <_ZNK16AnimationManager12setAnimationERN4Data12AnimationSetEii+0x1c>
  5e6ec8:	e3a02000 	mov	r2, #0	; 0x0
  5e6ecc:	e0811002 	add	r1, r1, r2
  5e6ed0:	e5813004 	str	r3, [r1, #4]
  5e6ed4:	e12fff1e 	bx	lr
