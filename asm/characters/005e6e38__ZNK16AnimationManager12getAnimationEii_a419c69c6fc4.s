/* _ZNK16AnimationManager12getAnimationEii
 * AnimationManager::getAnimation(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28977
 * Address: 0x005e6e38  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28977
 * Status: analysis listing
 */

005e6e38 <_ZNK16AnimationManager12getAnimationEii>:
  5e6e38:	e59f3010 	ldr	r3, [pc, #16]	; 5e6e50 <_ZNK16AnimationManager12getAnimationEii+0x18>
  5e6e3c:	e3a0cfed 	mov	ip, #948	; 0x3b4
  5e6e40:	e79f3003 	ldr	r3, [pc, r3]
  5e6e44:	e5933000 	ldr	r3, [r3]
  5e6e48:	e021319c 	mla	r1, ip, r1, r3
  5e6e4c:	ea000000 	b	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  5e6e50:	008a28b8 	.word	0x008a28b8
