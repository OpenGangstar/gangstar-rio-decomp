/* _ZN14CashShopLayoutD1Ev
 * CashShopLayout::~CashShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19246
 * Address: 0x005c47b4  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CashShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19246
 * Status: analysis listing
 */

005c47b4 <_ZN14CashShopLayoutD1Ev>:
  5c47b4:	e59f3030 	ldr	r3, [pc, #48]	; 5c47ec <_ZN14CashShopLayoutD1Ev+0x38>
  5c47b8:	e59f2030 	ldr	r2, [pc, #48]	; 5c47f0 <_ZN14CashShopLayoutD1Ev+0x3c>
  5c47bc:	e92d4010 	push	{r4, lr}
  5c47c0:	e08f3003 	add	r3, pc, r3
  5c47c4:	e5d01008 	ldrb	r1, [r0, #8]
  5c47c8:	e1a04000 	mov	r4, r0
  5c47cc:	e7932002 	ldr	r2, [r3, r2]
  5c47d0:	e3510000 	cmp	r1, #0	; 0x0
  5c47d4:	e2822008 	add	r2, r2, #8	; 0x8
  5c47d8:	e5802000 	str	r2, [r0]
  5c47dc:	0a000000 	beq	5c47e4 <_ZN14CashShopLayoutD1Ev+0x30>
  5c47e0:	ebffcd6f 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c47e4:	e1a00004 	mov	r0, r4
  5c47e8:	e8bd8010 	pop	{r4, pc}
  5c47ec:	008c0ce4 	.word	0x008c0ce4
  5c47f0:	000038d4 	.word	0x000038d4
