/* _ZN15ShopItemManager15UnlockAllClothsEv
 * ShopItemManager::UnlockAllCloths()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18128
 * Address: 0x003e9390  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18128
 * Status: analysis listing
 */

003e9390 <_ZN15ShopItemManager15UnlockAllClothsEv>:
  3e9390:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3e9394:	e59f60b0 	ldr	r6, [pc, #176]	; 3e944c <_ZN15ShopItemManager15UnlockAllClothsEv+0xbc>
  3e9398:	e1a05000 	mov	r5, r0
  3e939c:	e59f70ac 	ldr	r7, [pc, #172]	; 3e9450 <_ZN15ShopItemManager15UnlockAllClothsEv+0xc0>
  3e93a0:	e08f6006 	add	r6, pc, r6
  3e93a4:	e5904018 	ldr	r4, [r0, #24]
  3e93a8:	ea000004 	b	3e93c0 <_ZN15ShopItemManager15UnlockAllClothsEv+0x30>
  3e93ac:	e7962007 	ldr	r2, [r6, r7]
  3e93b0:	e5143050 	ldr	r3, [r4, #-80]
  3e93b4:	e5921000 	ldr	r1, [r2]
  3e93b8:	e1a0e00f 	mov	lr, pc
  3e93bc:	e593f014 	ldr	pc, [r3, #20]
  3e93c0:	e595201c 	ldr	r2, [r5, #28]
  3e93c4:	e1a03004 	mov	r3, r4
  3e93c8:	e1a00004 	mov	r0, r4
  3e93cc:	e2844050 	add	r4, r4, #80	; 0x50
  3e93d0:	e1520003 	cmp	r2, r3
  3e93d4:	1afffff4 	bne	3e93ac <_ZN15ShopItemManager15UnlockAllClothsEv+0x1c>
  3e93d8:	e5954024 	ldr	r4, [r5, #36]
  3e93dc:	e59f706c 	ldr	r7, [pc, #108]	; 3e9450 <_ZN15ShopItemManager15UnlockAllClothsEv+0xc0>
  3e93e0:	ea000004 	b	3e93f8 <_ZN15ShopItemManager15UnlockAllClothsEv+0x68>
  3e93e4:	e7962007 	ldr	r2, [r6, r7]
  3e93e8:	e5143050 	ldr	r3, [r4, #-80]
  3e93ec:	e5921000 	ldr	r1, [r2]
  3e93f0:	e1a0e00f 	mov	lr, pc
  3e93f4:	e593f014 	ldr	pc, [r3, #20]
  3e93f8:	e5952028 	ldr	r2, [r5, #40]
  3e93fc:	e1a03004 	mov	r3, r4
  3e9400:	e1a00004 	mov	r0, r4
  3e9404:	e2844050 	add	r4, r4, #80	; 0x50
  3e9408:	e1520003 	cmp	r2, r3
  3e940c:	1afffff4 	bne	3e93e4 <_ZN15ShopItemManager15UnlockAllClothsEv+0x54>
  3e9410:	e5954030 	ldr	r4, [r5, #48]
  3e9414:	e59f7034 	ldr	r7, [pc, #52]	; 3e9450 <_ZN15ShopItemManager15UnlockAllClothsEv+0xc0>
  3e9418:	ea000004 	b	3e9430 <_ZN15ShopItemManager15UnlockAllClothsEv+0xa0>
  3e941c:	e7962007 	ldr	r2, [r6, r7]
  3e9420:	e5143050 	ldr	r3, [r4, #-80]
  3e9424:	e5921000 	ldr	r1, [r2]
  3e9428:	e1a0e00f 	mov	lr, pc
  3e942c:	e593f014 	ldr	pc, [r3, #20]
  3e9430:	e5952034 	ldr	r2, [r5, #52]
  3e9434:	e1a03004 	mov	r3, r4
  3e9438:	e1a00004 	mov	r0, r4
  3e943c:	e2844050 	add	r4, r4, #80	; 0x50
  3e9440:	e1520003 	cmp	r2, r3
  3e9444:	1afffff4 	bne	3e941c <_ZN15ShopItemManager15UnlockAllClothsEv+0x8c>
  3e9448:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3e944c:	00a9c104 	.word	0x00a9c104
  3e9450:	00003748 	.word	0x00003748
