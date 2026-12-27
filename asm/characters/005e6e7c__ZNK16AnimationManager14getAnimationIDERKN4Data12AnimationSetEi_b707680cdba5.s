/* _ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi
 * AnimationManager::getAnimationID(Data::AnimationSet const&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25227
 * Address: 0x005e6e7c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25227
 * Status: analysis listing
 */

005e6e7c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi>:
  5e6e7c:	e92d4010 	push	{r4, lr}
  5e6e80:	ebfffff3 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  5e6e84:	e3500000 	cmp	r0, #0	; 0x0
  5e6e88:	aa000001 	bge	5e6e94 <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi+0x18>
  5e6e8c:	e3e00000 	mvn	r0, #0	; 0x0
  5e6e90:	e8bd8010 	pop	{r4, pc}
  5e6e94:	ebfffcc8 	bl	5e61bc <_ZN16AnimationManager22getAnimationDescriptorEi>
  5e6e98:	e5900004 	ldr	r0, [r0, #4]
  5e6e9c:	e3500000 	cmp	r0, #0	; 0x0
  5e6ea0:	a8bd8010 	popge	{r4, pc}
  5e6ea4:	eafffff8 	b	5e6e8c <_ZNK16AnimationManager14getAnimationIDERKN4Data12AnimationSetEi+0x10>
