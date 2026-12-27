/* _ZNK16AnimationManager15getAnimationSetEi
 * AnimationManager::getAnimationSet(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27129
 * Address: 0x005e6e1c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27129
 * Status: analysis listing
 */

005e6e1c <_ZNK16AnimationManager15getAnimationSetEi>:
  5e6e1c:	e59f3010 	ldr	r3, [pc, #16]	; 5e6e34 <_ZNK16AnimationManager15getAnimationSetEi+0x18>
  5e6e20:	e3a00fed 	mov	r0, #948	; 0x3b4
  5e6e24:	e79f3003 	ldr	r3, [pc, r3]
  5e6e28:	e5933000 	ldr	r3, [r3]
  5e6e2c:	e0203190 	mla	r0, r0, r1, r3
  5e6e30:	e12fff1e 	bx	lr
  5e6e34:	008a28d4 	.word	0x008a28d4
