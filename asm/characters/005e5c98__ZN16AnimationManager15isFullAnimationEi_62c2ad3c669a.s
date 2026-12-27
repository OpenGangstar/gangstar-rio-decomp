/* _ZN16AnimationManager15isFullAnimationEi
 * AnimationManager::isFullAnimation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6603
 * Address: 0x005e5c98  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6603
 * Status: analysis listing
 */

005e5c98 <_ZN16AnimationManager15isFullAnimationEi>:
  5e5c98:	e92d4010 	push	{r4, lr}
  5e5c9c:	e2504000 	subs	r4, r0, #0	; 0x0
  5e5ca0:	b3a00000 	movlt	r0, #0	; 0x0
  5e5ca4:	b8bd8010 	poplt	{r4, pc}
  5e5ca8:	eb000143 	bl	5e61bc <_ZN16AnimationManager22getAnimationDescriptorEi>
  5e5cac:	e5900018 	ldr	r0, [r0, #24]
  5e5cb0:	e3500001 	cmp	r0, #1	; 0x1
  5e5cb4:	08bd8010 	popeq	{r4, pc}
  5e5cb8:	e1a00004 	mov	r0, r4
  5e5cbc:	e8bd4010 	pop	{r4, lr}
  5e5cc0:	ea000018 	b	5e5d28 <_ZN16AnimationManager17isBlend2AnimationEi>
