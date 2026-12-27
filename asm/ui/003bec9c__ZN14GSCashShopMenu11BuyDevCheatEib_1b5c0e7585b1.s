/* _ZN14GSCashShopMenu11BuyDevCheatEib
 * GSCashShopMenu::BuyDevCheat(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23423
 * Address: 0x003bec9c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCashShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23423
 * Status: analysis listing
 */

003bec9c <_ZN14GSCashShopMenu11BuyDevCheatEib>:
  3bec9c:	e59f303c 	ldr	r3, [pc, #60]	; 3bece0 <_ZN14GSCashShopMenu11BuyDevCheatEib+0x44>
  3beca0:	e92d4010 	push	{r4, lr}
  3beca4:	e79f3003 	ldr	r3, [pc, r3]
  3beca8:	e5d33000 	ldrb	r3, [r3]
  3becac:	e3530000 	cmp	r3, #0	; 0x0
  3becb0:	08bd8010 	popeq	{r4, pc}
  3becb4:	e5903004 	ldr	r3, [r0, #4]
  3becb8:	e0811101 	add	r1, r1, r1, lsl #2
  3becbc:	e0831101 	add	r1, r3, r1, lsl #2
  3becc0:	e5d1300d 	ldrb	r3, [r1, #13]
  3becc4:	e3530000 	cmp	r3, #0	; 0x0
  3becc8:	13a00000 	movne	r0, #0	; 0x0
  3beccc:	03a00001 	moveq	r0, #1	; 0x1
  3becd0:	e5c1000d 	strb	r0, [r1, #13]
  3becd4:	e1a0e00f 	mov	lr, pc
  3becd8:	e591f010 	ldr	pc, [r1, #16]
  3becdc:	e8bd8010 	pop	{r4, pc}
  3bece0:	00aca3a0 	.word	0x00aca3a0
