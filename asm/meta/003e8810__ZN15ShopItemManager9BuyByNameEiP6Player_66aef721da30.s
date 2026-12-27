/* _ZN15ShopItemManager9BuyByNameEiP6Player
 * ShopItemManager::BuyByName(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21678
 * Address: 0x003e8810  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21678
 * Status: analysis listing
 */

003e8810 <_ZN15ShopItemManager9BuyByNameEiP6Player>:
  3e8810:	e92d4070 	push	{r4, r5, r6, lr}
  3e8814:	e2524000 	subs	r4, r2, #0	; 0x0
  3e8818:	0a000018 	beq	3e8880 <_ZN15ShopItemManager9BuyByNameEiP6Player+0x70>
  3e881c:	ebfffe42 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3e8820:	e2505000 	subs	r5, r0, #0	; 0x0
  3e8824:	0a000013 	beq	3e8878 <_ZN15ShopItemManager9BuyByNameEiP6Player+0x68>
  3e8828:	e1a00004 	mov	r0, r4
  3e882c:	eb0332c0 	bl	4b5334 <_ZN6Player7getCashEv>
  3e8830:	e5953008 	ldr	r3, [r5, #8]
  3e8834:	e1500003 	cmp	r0, r3
  3e8838:	ba000006 	blt	3e8858 <_ZN15ShopItemManager9BuyByNameEiP6Player+0x48>
  3e883c:	e1a00005 	mov	r0, r5
  3e8840:	e1a01004 	mov	r1, r4
  3e8844:	e5953000 	ldr	r3, [r5]
  3e8848:	e3a02001 	mov	r2, #1	; 0x1
  3e884c:	e1a0e00f 	mov	lr, pc
  3e8850:	e593f004 	ldr	pc, [r3, #4]
  3e8854:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8858:	e5d43c0c 	ldrb	r3, [r4, #3084]
  3e885c:	e3530000 	cmp	r3, #0	; 0x0
  3e8860:	1afffff5 	bne	3e883c <_ZN15ShopItemManager9BuyByNameEiP6Player+0x2c>
  3e8864:	e59f3024 	ldr	r3, [pc, #36]	; 3e8890 <_ZN15ShopItemManager9BuyByNameEiP6Player+0x80>
  3e8868:	e79f3003 	ldr	r3, [pc, r3]
  3e886c:	e5d33000 	ldrb	r3, [r3]
  3e8870:	e3530000 	cmp	r3, #0	; 0x0
  3e8874:	1afffff0 	bne	3e883c <_ZN15ShopItemManager9BuyByNameEiP6Player+0x2c>
  3e8878:	e3a00000 	mov	r0, #0	; 0x0
  3e887c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8880:	e59f300c 	ldr	r3, [pc, #12]	; 3e8894 <_ZN15ShopItemManager9BuyByNameEiP6Player+0x84>
  3e8884:	e79f3003 	ldr	r3, [pc, r3]
  3e8888:	e5934000 	ldr	r4, [r3]
  3e888c:	eaffffe2 	b	3e881c <_ZN15ShopItemManager9BuyByNameEiP6Player+0xc>
  3e8890:	00a9f3ac 	.word	0x00a9f3ac
  3e8894:	00aa0368 	.word	0x00aa0368
