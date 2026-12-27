/* _ZN16AnimationManager22getAnimationDescriptorEi
 * AnimationManager::getAnimationDescriptor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13666
 * Address: 0x005e61bc  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13666
 * Status: analysis listing
 */

005e61bc <_ZN16AnimationManager22getAnimationDescriptorEi>:
  5e61bc:	e59f2014 	ldr	r2, [pc, #20]	; 5e61d8 <_ZN16AnimationManager22getAnimationDescriptorEi+0x1c>
  5e61c0:	e1a03100 	lsl	r3, r0, #2
  5e61c4:	e0633280 	rsb	r3, r3, r0, lsl #5
  5e61c8:	e79f2002 	ldr	r2, [pc, r2]
  5e61cc:	e5920000 	ldr	r0, [r2]
  5e61d0:	e0800003 	add	r0, r0, r3
  5e61d4:	e12fff1e 	bx	lr
  5e61d8:	008a31ec 	.word	0x008a31ec
