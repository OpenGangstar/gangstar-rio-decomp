/* _ZN16AnimationManager17isBlend9AnimationEi
 * AnimationManager::isBlend9Animation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17956
 * Address: 0x005e5d00  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17956
 * Status: analysis listing
 */

005e5d00 <_ZN16AnimationManager17isBlend9AnimationEi>:
  5e5d00:	e3500000 	cmp	r0, #0	; 0x0
  5e5d04:	e92d4010 	push	{r4, lr}
  5e5d08:	b3a00000 	movlt	r0, #0	; 0x0
  5e5d0c:	b8bd8010 	poplt	{r4, pc}
  5e5d10:	eb000129 	bl	5e61bc <_ZN16AnimationManager22getAnimationDescriptorEi>
  5e5d14:	e5900018 	ldr	r0, [r0, #24]
  5e5d18:	e3500005 	cmp	r0, #5	; 0x5
  5e5d1c:	13a00000 	movne	r0, #0	; 0x0
  5e5d20:	03a00001 	moveq	r0, #1	; 0x1
  5e5d24:	e8bd8010 	pop	{r4, pc}
