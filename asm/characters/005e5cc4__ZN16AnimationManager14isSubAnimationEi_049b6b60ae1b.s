/* _ZN16AnimationManager14isSubAnimationEi
 * AnimationManager::isSubAnimation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7533
 * Address: 0x005e5cc4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7533
 * Status: analysis listing
 */

005e5cc4 <_ZN16AnimationManager14isSubAnimationEi>:
  5e5cc4:	e3500000 	cmp	r0, #0	; 0x0
  5e5cc8:	e92d4010 	push	{r4, lr}
  5e5ccc:	b3a00001 	movlt	r0, #1	; 0x1
  5e5cd0:	b8bd8010 	poplt	{r4, pc}
  5e5cd4:	eb000138 	bl	5e61bc <_ZN16AnimationManager22getAnimationDescriptorEi>
  5e5cd8:	e5900018 	ldr	r0, [r0, #24]
  5e5cdc:	e3500003 	cmp	r0, #3	; 0x3
  5e5ce0:	13a00000 	movne	r0, #0	; 0x0
  5e5ce4:	03a00001 	moveq	r0, #1	; 0x1
  5e5ce8:	e8bd8010 	pop	{r4, pc}
