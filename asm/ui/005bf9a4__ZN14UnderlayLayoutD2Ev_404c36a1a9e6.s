/* _ZN14UnderlayLayoutD2Ev
 * UnderlayLayout::~UnderlayLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14026
 * Address: 0x005bf9a4  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:UnderlayLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14026
 * Status: analysis listing
 */

005bf9a4 <_ZN14UnderlayLayoutD2Ev>:
  5bf9a4:	e59f3030 	ldr	r3, [pc, #48]	; 5bf9dc <_ZN14UnderlayLayoutD2Ev+0x38>
  5bf9a8:	e59f2030 	ldr	r2, [pc, #48]	; 5bf9e0 <_ZN14UnderlayLayoutD2Ev+0x3c>
  5bf9ac:	e92d4010 	push	{r4, lr}
  5bf9b0:	e08f3003 	add	r3, pc, r3
  5bf9b4:	e5d01008 	ldrb	r1, [r0, #8]
  5bf9b8:	e1a04000 	mov	r4, r0
  5bf9bc:	e7932002 	ldr	r2, [r3, r2]
  5bf9c0:	e3510000 	cmp	r1, #0	; 0x0
  5bf9c4:	e2822008 	add	r2, r2, #8	; 0x8
  5bf9c8:	e5802000 	str	r2, [r0]
  5bf9cc:	0a000000 	beq	5bf9d4 <_ZN14UnderlayLayoutD2Ev+0x30>
  5bf9d0:	ebffe0f3 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5bf9d4:	e1a00004 	mov	r0, r4
  5bf9d8:	e8bd8010 	pop	{r4, pc}
  5bf9dc:	008c5af4 	.word	0x008c5af4
  5bf9e0:	000038d4 	.word	0x000038d4
