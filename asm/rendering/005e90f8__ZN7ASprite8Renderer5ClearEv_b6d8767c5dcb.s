/* _ZN7ASprite8Renderer5ClearEv
 * ASprite::Renderer::Clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4562
 * Address: 0x005e90f8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 4562
 * Status: analysis listing
 */

005e90f8 <_ZN7ASprite8Renderer5ClearEv>:
  5e90f8:	e2503000 	subs	r3, r0, #0	; 0x0
  5e90fc:	e92d4010 	push	{r4, lr}
  5e9100:	08bd8010 	popeq	{r4, pc}
  5e9104:	e5933000 	ldr	r3, [r3]
  5e9108:	e1a0e00f 	mov	lr, pc
  5e910c:	e593f004 	ldr	pc, [r3, #4]
  5e9110:	e8bd8010 	pop	{r4, pc}
