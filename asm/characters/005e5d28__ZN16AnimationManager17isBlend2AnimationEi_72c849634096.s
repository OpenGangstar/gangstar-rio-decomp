/* _ZN16AnimationManager17isBlend2AnimationEi
 * AnimationManager::isBlend2Animation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13171
 * Address: 0x005e5d28  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13171
 * Status: analysis listing
 */

005e5d28 <_ZN16AnimationManager17isBlend2AnimationEi>:
  5e5d28:	e3500000 	cmp	r0, #0	; 0x0
  5e5d2c:	e92d4010 	push	{r4, lr}
  5e5d30:	b3a00000 	movlt	r0, #0	; 0x0
  5e5d34:	b8bd8010 	poplt	{r4, pc}
  5e5d38:	eb00011f 	bl	5e61bc <_ZN16AnimationManager22getAnimationDescriptorEi>
  5e5d3c:	e5900018 	ldr	r0, [r0, #24]
  5e5d40:	e3500004 	cmp	r0, #4	; 0x4
  5e5d44:	13a00000 	movne	r0, #0	; 0x0
  5e5d48:	03a00001 	moveq	r0, #1	; 0x1
  5e5d4c:	e8bd8010 	pop	{r4, pc}
