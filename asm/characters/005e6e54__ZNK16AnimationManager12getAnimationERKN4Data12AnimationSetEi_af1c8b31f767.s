/* _ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi
 * AnimationManager::getAnimation(Data::AnimationSet const&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17908
 * Address: 0x005e6e54  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17908
 * Status: analysis listing
 */

005e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>:
  5e6e54:	e3520000 	cmp	r2, #0	; 0x0
  5e6e58:	ba000003 	blt	5e6e6c <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi+0x18>
  5e6e5c:	e5903048 	ldr	r3, [r0, #72]
  5e6e60:	e1520003 	cmp	r2, r3
  5e6e64:	b1a02102 	lsllt	r2, r2, #2
  5e6e68:	ba000000 	blt	5e6e70 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi+0x1c>
  5e6e6c:	e3a02000 	mov	r2, #0	; 0x0
  5e6e70:	e0812002 	add	r2, r1, r2
  5e6e74:	e5920004 	ldr	r0, [r2, #4]
  5e6e78:	e12fff1e 	bx	lr
