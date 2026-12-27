/* _ZN15ShopItemManager3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player
 * ShopItemManager::Buy(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29615
 * Address: 0x003e8788  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29615
 * Status: analysis listing
 */

003e8788 <_ZN15ShopItemManager3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player>:
  3e8788:	e92d4070 	push	{r4, r5, r6, lr}
  3e878c:	e2524000 	subs	r4, r2, #0	; 0x0
  3e8790:	0a000018 	beq	3e87f8 <_ZN15ShopItemManager3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x70>
  3e8794:	ebfffe55 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e8798:	e2505000 	subs	r5, r0, #0	; 0x0
  3e879c:	0a000013 	beq	3e87f0 <_ZN15ShopItemManager3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x68>
  3e87a0:	e1a00004 	mov	r0, r4
  3e87a4:	eb0332e2 	bl	4b5334 <_ZN6Player7getCashEv>
  3e87a8:	e5953008 	ldr	r3, [r5, #8]
  3e87ac:	e1500003 	cmp	r0, r3
  3e87b0:	ba000006 	blt	3e87d0 <_ZN15ShopItemManager3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x48>
  3e87b4:	e1a00005 	mov	r0, r5
  3e87b8:	e1a01004 	mov	r1, r4
  3e87bc:	e5953000 	ldr	r3, [r5]
  3e87c0:	e3a02001 	mov	r2, #1	; 0x1
  3e87c4:	e1a0e00f 	mov	lr, pc
  3e87c8:	e593f004 	ldr	pc, [r3, #4]
  3e87cc:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e87d0:	e5d43c0c 	ldrb	r3, [r4, #3084]
  3e87d4:	e3530000 	cmp	r3, #0	; 0x0
  3e87d8:	1afffff5 	bne	3e87b4 <_ZN15ShopItemManager3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x2c>
  3e87dc:	e59f3024 	ldr	r3, [pc, #36]	; 3e8808 <_ZN15ShopItemManager3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x80>
  3e87e0:	e79f3003 	ldr	r3, [pc, r3]
  3e87e4:	e5d33000 	ldrb	r3, [r3]
  3e87e8:	e3530000 	cmp	r3, #0	; 0x0
  3e87ec:	1afffff0 	bne	3e87b4 <_ZN15ShopItemManager3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x2c>
  3e87f0:	e3a00000 	mov	r0, #0	; 0x0
  3e87f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e87f8:	e59f300c 	ldr	r3, [pc, #12]	; 3e880c <_ZN15ShopItemManager3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x84>
  3e87fc:	e79f3003 	ldr	r3, [pc, r3]
  3e8800:	e5934000 	ldr	r4, [r3]
  3e8804:	eaffffe2 	b	3e8794 <_ZN15ShopItemManager3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0xc>
  3e8808:	00a9f434 	.word	0x00a9f434
  3e880c:	00aa03f0 	.word	0x00aa03f0
