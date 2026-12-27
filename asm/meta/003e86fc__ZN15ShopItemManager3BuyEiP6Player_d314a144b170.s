/* _ZN15ShopItemManager3BuyEiP6Player
 * ShopItemManager::Buy(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19687
 * Address: 0x003e86fc  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19687
 * Status: analysis listing
 */

003e86fc <_ZN15ShopItemManager3BuyEiP6Player>:
  3e86fc:	e92d4070 	push	{r4, r5, r6, lr}
  3e8700:	e2524000 	subs	r4, r2, #0	; 0x0
  3e8704:	0a00001a 	beq	3e8774 <_ZN15ShopItemManager3BuyEiP6Player+0x78>
  3e8708:	ebfffe69 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e870c:	e2505000 	subs	r5, r0, #0	; 0x0
  3e8710:	0a000015 	beq	3e876c <_ZN15ShopItemManager3BuyEiP6Player+0x70>
  3e8714:	e1a00004 	mov	r0, r4
  3e8718:	eb033305 	bl	4b5334 <_ZN6Player7getCashEv>
  3e871c:	e5953008 	ldr	r3, [r5, #8]
  3e8720:	e1500003 	cmp	r0, r3
  3e8724:	aa000002 	bge	3e8734 <_ZN15ShopItemManager3BuyEiP6Player+0x38>
  3e8728:	e5d43c0c 	ldrb	r3, [r4, #3084]
  3e872c:	e3530000 	cmp	r3, #0	; 0x0
  3e8730:	0a000006 	beq	3e8750 <_ZN15ShopItemManager3BuyEiP6Player+0x54>
  3e8734:	e1a00005 	mov	r0, r5
  3e8738:	e1a01004 	mov	r1, r4
  3e873c:	e5953000 	ldr	r3, [r5]
  3e8740:	e3a02001 	mov	r2, #1	; 0x1
  3e8744:	e1a0e00f 	mov	lr, pc
  3e8748:	e593f004 	ldr	pc, [r3, #4]
  3e874c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8750:	e5953000 	ldr	r3, [r5]
  3e8754:	e1a00005 	mov	r0, r5
  3e8758:	e1a01004 	mov	r1, r4
  3e875c:	e1a0e00f 	mov	lr, pc
  3e8760:	e593f000 	ldr	pc, [r3]
  3e8764:	e3500000 	cmp	r0, #0	; 0x0
  3e8768:	1afffff1 	bne	3e8734 <_ZN15ShopItemManager3BuyEiP6Player+0x38>
  3e876c:	e3a00000 	mov	r0, #0	; 0x0
  3e8770:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8774:	e59f3008 	ldr	r3, [pc, #8]	; 3e8784 <_ZN15ShopItemManager3BuyEiP6Player+0x88>
  3e8778:	e79f3003 	ldr	r3, [pc, r3]
  3e877c:	e5934000 	ldr	r4, [r3]
  3e8780:	eaffffe0 	b	3e8708 <_ZN15ShopItemManager3BuyEiP6Player+0xc>
  3e8784:	00aa0474 	.word	0x00aa0474
