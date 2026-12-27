/* _ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i
 * AnimationManager::switchAnimation(Data::AnimationSet&, int, Data::AnimationSet const&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18956
 * Address: 0x005e5b10  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18956
 * Status: analysis listing
 */

005e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>:
  5e5b10:	e92d4070 	push	{r4, r5, r6, lr}
  5e5b14:	e1a05001 	mov	r5, r1
  5e5b18:	e1a04002 	mov	r4, r2
  5e5b1c:	e1a01003 	mov	r1, r3
  5e5b20:	e59d2010 	ldr	r2, [sp, #16]
  5e5b24:	e1a06000 	mov	r6, r0
  5e5b28:	eb0004c9 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  5e5b2c:	e1a01005 	mov	r1, r5
  5e5b30:	e1a02004 	mov	r2, r4
  5e5b34:	e1a03000 	mov	r3, r0
  5e5b38:	e1a00006 	mov	r0, r6
  5e5b3c:	e8bd4070 	pop	{r4, r5, r6, lr}
  5e5b40:	ea0004da 	b	5e6eb0 <_ZNK16AnimationManager12setAnimationERN4Data12AnimationSetEii>
