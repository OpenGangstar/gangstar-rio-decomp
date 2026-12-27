/* _ZN15ShopItemManager12BuyAllClothsEv
 * ShopItemManager::BuyAllCloths()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27923
 * Address: 0x003e94ac  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27923
 * Status: analysis listing
 */

003e94ac <_ZN15ShopItemManager12BuyAllClothsEv>:
  3e94ac:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3e94b0:	e59f60bc 	ldr	r6, [pc, #188]	; 3e9574 <_ZN15ShopItemManager12BuyAllClothsEv+0xc8>
  3e94b4:	e1a05000 	mov	r5, r0
  3e94b8:	e59f70b8 	ldr	r7, [pc, #184]	; 3e9578 <_ZN15ShopItemManager12BuyAllClothsEv+0xcc>
  3e94bc:	e08f6006 	add	r6, pc, r6
  3e94c0:	e5904018 	ldr	r4, [r0, #24]
  3e94c4:	ea000004 	b	3e94dc <_ZN15ShopItemManager12BuyAllClothsEv+0x30>
  3e94c8:	e7961007 	ldr	r1, [r6, r7]
  3e94cc:	e5143050 	ldr	r3, [r4, #-80]
  3e94d0:	e5911000 	ldr	r1, [r1]
  3e94d4:	e1a0e00f 	mov	lr, pc
  3e94d8:	e593f004 	ldr	pc, [r3, #4]
  3e94dc:	e595101c 	ldr	r1, [r5, #28]
  3e94e0:	e1a03004 	mov	r3, r4
  3e94e4:	e3a02001 	mov	r2, #1	; 0x1
  3e94e8:	e2844050 	add	r4, r4, #80	; 0x50
  3e94ec:	e1510003 	cmp	r1, r3
  3e94f0:	e1a00003 	mov	r0, r3
  3e94f4:	1afffff3 	bne	3e94c8 <_ZN15ShopItemManager12BuyAllClothsEv+0x1c>
  3e94f8:	e5954024 	ldr	r4, [r5, #36]
  3e94fc:	e59f7074 	ldr	r7, [pc, #116]	; 3e9578 <_ZN15ShopItemManager12BuyAllClothsEv+0xcc>
  3e9500:	ea000004 	b	3e9518 <_ZN15ShopItemManager12BuyAllClothsEv+0x6c>
  3e9504:	e7961007 	ldr	r1, [r6, r7]
  3e9508:	e5143050 	ldr	r3, [r4, #-80]
  3e950c:	e5911000 	ldr	r1, [r1]
  3e9510:	e1a0e00f 	mov	lr, pc
  3e9514:	e593f004 	ldr	pc, [r3, #4]
  3e9518:	e5951028 	ldr	r1, [r5, #40]
  3e951c:	e1a03004 	mov	r3, r4
  3e9520:	e3a02001 	mov	r2, #1	; 0x1
  3e9524:	e2844050 	add	r4, r4, #80	; 0x50
  3e9528:	e1510003 	cmp	r1, r3
  3e952c:	e1a00003 	mov	r0, r3
  3e9530:	1afffff3 	bne	3e9504 <_ZN15ShopItemManager12BuyAllClothsEv+0x58>
  3e9534:	e5954030 	ldr	r4, [r5, #48]
  3e9538:	e59f7038 	ldr	r7, [pc, #56]	; 3e9578 <_ZN15ShopItemManager12BuyAllClothsEv+0xcc>
  3e953c:	ea000004 	b	3e9554 <_ZN15ShopItemManager12BuyAllClothsEv+0xa8>
  3e9540:	e7961007 	ldr	r1, [r6, r7]
  3e9544:	e5143050 	ldr	r3, [r4, #-80]
  3e9548:	e5911000 	ldr	r1, [r1]
  3e954c:	e1a0e00f 	mov	lr, pc
  3e9550:	e593f004 	ldr	pc, [r3, #4]
  3e9554:	e5951034 	ldr	r1, [r5, #52]
  3e9558:	e1a03004 	mov	r3, r4
  3e955c:	e3a02001 	mov	r2, #1	; 0x1
  3e9560:	e2844050 	add	r4, r4, #80	; 0x50
  3e9564:	e1510003 	cmp	r1, r3
  3e9568:	e1a00003 	mov	r0, r3
  3e956c:	1afffff3 	bne	3e9540 <_ZN15ShopItemManager12BuyAllClothsEv+0x94>
  3e9570:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3e9574:	00a9bfe8 	.word	0x00a9bfe8
  3e9578:	00003748 	.word	0x00003748
