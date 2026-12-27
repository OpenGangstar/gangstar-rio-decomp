/* _ZNK7ASprite12GetFrameRectEii
 * ASprite::GetFrameRect(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17575
 * Address: 0x005eb244  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 17575
 * Status: analysis listing
 */

005eb244 <_ZNK7ASprite12GetFrameRectEii>:
  5eb244:	e92d4070 	push	{r4, r5, r6, lr}
  5eb248:	e1a04002 	mov	r4, r2
  5eb24c:	e1a05000 	mov	r5, r0
  5eb250:	ebffffe9 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  5eb254:	e5953004 	ldr	r3, [r5, #4]
  5eb258:	e5932024 	ldr	r2, [r3, #36]
  5eb25c:	e0833002 	add	r3, r3, r2
  5eb260:	e5d0c017 	ldrb	ip, [r0, #23]
  5eb264:	e5d01016 	ldrb	r1, [r0, #22]
  5eb268:	e181140c 	orr	r1, r1, ip, lsl #8
  5eb26c:	e6b44071 	sxtah	r4, r4, r1
  5eb270:	e0830204 	add	r0, r3, r4, lsl #4
  5eb274:	e8bd8070 	pop	{r4, r5, r6, pc}
