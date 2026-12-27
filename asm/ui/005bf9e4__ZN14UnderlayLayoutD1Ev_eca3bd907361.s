/* _ZN14UnderlayLayoutD1Ev
 * UnderlayLayout::~UnderlayLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7358
 * Address: 0x005bf9e4  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:UnderlayLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7358
 * Status: analysis listing
 */

005bf9e4 <_ZN14UnderlayLayoutD1Ev>:
  5bf9e4:	e59f3030 	ldr	r3, [pc, #48]	; 5bfa1c <_ZN14UnderlayLayoutD1Ev+0x38>
  5bf9e8:	e59f2030 	ldr	r2, [pc, #48]	; 5bfa20 <_ZN14UnderlayLayoutD1Ev+0x3c>
  5bf9ec:	e92d4010 	push	{r4, lr}
  5bf9f0:	e08f3003 	add	r3, pc, r3
  5bf9f4:	e5d01008 	ldrb	r1, [r0, #8]
  5bf9f8:	e1a04000 	mov	r4, r0
  5bf9fc:	e7932002 	ldr	r2, [r3, r2]
  5bfa00:	e3510000 	cmp	r1, #0	; 0x0
  5bfa04:	e2822008 	add	r2, r2, #8	; 0x8
  5bfa08:	e5802000 	str	r2, [r0]
  5bfa0c:	0a000000 	beq	5bfa14 <_ZN14UnderlayLayoutD1Ev+0x30>
  5bfa10:	ebffe0e3 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5bfa14:	e1a00004 	mov	r0, r4
  5bfa18:	e8bd8010 	pop	{r4, pc}
  5bfa1c:	008c5ab4 	.word	0x008c5ab4
  5bfa20:	000038d4 	.word	0x000038d4
