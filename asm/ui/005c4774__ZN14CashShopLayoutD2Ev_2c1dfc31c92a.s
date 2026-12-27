/* _ZN14CashShopLayoutD2Ev
 * CashShopLayout::~CashShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30346
 * Address: 0x005c4774  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CashShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30346
 * Status: analysis listing
 */

005c4774 <_ZN14CashShopLayoutD2Ev>:
  5c4774:	e59f3030 	ldr	r3, [pc, #48]	; 5c47ac <_ZN14CashShopLayoutD2Ev+0x38>
  5c4778:	e59f2030 	ldr	r2, [pc, #48]	; 5c47b0 <_ZN14CashShopLayoutD2Ev+0x3c>
  5c477c:	e92d4010 	push	{r4, lr}
  5c4780:	e08f3003 	add	r3, pc, r3
  5c4784:	e5d01008 	ldrb	r1, [r0, #8]
  5c4788:	e1a04000 	mov	r4, r0
  5c478c:	e7932002 	ldr	r2, [r3, r2]
  5c4790:	e3510000 	cmp	r1, #0	; 0x0
  5c4794:	e2822008 	add	r2, r2, #8	; 0x8
  5c4798:	e5802000 	str	r2, [r0]
  5c479c:	0a000000 	beq	5c47a4 <_ZN14CashShopLayoutD2Ev+0x30>
  5c47a0:	ebffcd7f 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c47a4:	e1a00004 	mov	r0, r4
  5c47a8:	e8bd8010 	pop	{r4, pc}
  5c47ac:	008c0d24 	.word	0x008c0d24
  5c47b0:	000038d4 	.word	0x000038d4
