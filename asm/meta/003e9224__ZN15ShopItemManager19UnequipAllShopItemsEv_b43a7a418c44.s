/* _ZN15ShopItemManager19UnequipAllShopItemsEv
 * ShopItemManager::UnequipAllShopItems()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34733
 * Address: 0x003e9224  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34733
 * Status: analysis listing
 */

003e9224 <_ZN15ShopItemManager19UnequipAllShopItemsEv>:
  3e9224:	e59f306c 	ldr	r3, [pc, #108]	; 3e9298 <_ZN15ShopItemManager19UnequipAllShopItemsEv+0x74>
  3e9228:	e2801018 	add	r1, r0, #24	; 0x18
  3e922c:	e92d4070 	push	{r4, r5, r6, lr}
  3e9230:	e79f3003 	ldr	r3, [pc, r3]
  3e9234:	e1a04000 	mov	r4, r0
  3e9238:	e5935000 	ldr	r5, [r3]
  3e923c:	e1a02005 	mov	r2, r5
  3e9240:	ebffffba 	bl	3e9130 <_ZN15ShopItemManager7UnequipERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player>
  3e9244:	e1a00004 	mov	r0, r4
  3e9248:	e2841024 	add	r1, r4, #36	; 0x24
  3e924c:	e1a02005 	mov	r2, r5
  3e9250:	ebffffb6 	bl	3e9130 <_ZN15ShopItemManager7UnequipERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player>
  3e9254:	e1a00004 	mov	r0, r4
  3e9258:	e2841030 	add	r1, r4, #48	; 0x30
  3e925c:	e1a02005 	mov	r2, r5
  3e9260:	ebffffb2 	bl	3e9130 <_ZN15ShopItemManager7UnequipERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player>
  3e9264:	e1a00004 	mov	r0, r4
  3e9268:	e1a01004 	mov	r1, r4
  3e926c:	e1a02005 	mov	r2, r5
  3e9270:	ebffffbe 	bl	3e9170 <_ZN15ShopItemManager7UnequipERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player>
  3e9274:	e1a00004 	mov	r0, r4
  3e9278:	e284100c 	add	r1, r4, #12	; 0xc
  3e927c:	e1a02005 	mov	r2, r5
  3e9280:	ebffffba 	bl	3e9170 <_ZN15ShopItemManager7UnequipERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player>
  3e9284:	e1a00004 	mov	r0, r4
  3e9288:	e1a02005 	mov	r2, r5
  3e928c:	e284103c 	add	r1, r4, #60	; 0x3c
  3e9290:	e8bd4070 	pop	{r4, r5, r6, lr}
  3e9294:	eaffffc5 	b	3e91b0 <_ZN15ShopItemManager7UnequipERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player>
  3e9298:	00a9f9bc 	.word	0x00a9f9bc
