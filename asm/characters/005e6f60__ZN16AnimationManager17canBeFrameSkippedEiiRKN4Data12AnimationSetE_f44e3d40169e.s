/* _ZN16AnimationManager17canBeFrameSkippedEiiRKN4Data12AnimationSetE
 * AnimationManager::canBeFrameSkipped(int, int, Data::AnimationSet const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22118
 * Address: 0x005e6f60  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22118
 * Status: analysis listing
 */

005e6f60 <_ZN16AnimationManager17canBeFrameSkippedEiiRKN4Data12AnimationSetE>:
  5e6f60:	e24030b1 	sub	r3, r0, #177	; 0xb1
  5e6f64:	e3530023 	cmp	r3, #35	; 0x23
  5e6f68:	83a00000 	movhi	r0, #0	; 0x0
  5e6f6c:	812fff1e 	bxhi	lr
  5e6f70:	e59f300c 	ldr	r3, [pc, #12]	; 5e6f84 <_ZN16AnimationManager17canBeFrameSkippedEiiRKN4Data12AnimationSetE+0x24>
  5e6f74:	e08f3003 	add	r3, pc, r3
  5e6f78:	e0830000 	add	r0, r3, r0
  5e6f7c:	e55000b1 	ldrb	r0, [r0, #-177]
  5e6f80:	e12fff1e 	bx	lr
  5e6f84:	0076c024 	.word	0x0076c024
