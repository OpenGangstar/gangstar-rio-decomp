/* _ZN15ShopItemManager20ThrowOutAllShopItemsEv
 * ShopItemManager::ThrowOutAllShopItems()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31898
 * Address: 0x003e8bb0  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31898
 * Status: analysis listing
 */

003e8bb0 <_ZN15ShopItemManager20ThrowOutAllShopItemsEv>:
  3e8bb0:	e59f3078 	ldr	r3, [pc, #120]	; 3e8c30 <_ZN15ShopItemManager20ThrowOutAllShopItemsEv+0x80>
  3e8bb4:	e92d4070 	push	{r4, r5, r6, lr}
  3e8bb8:	e79f3003 	ldr	r3, [pc, r3]
  3e8bbc:	e1a04000 	mov	r4, r0
  3e8bc0:	e5935000 	ldr	r5, [r3]
  3e8bc4:	e1a00005 	mov	r0, r5
  3e8bc8:	eb03415f 	bl	4b914c <_ZN6Player16resetConsumablesEv>
  3e8bcc:	e1a00004 	mov	r0, r4
  3e8bd0:	e1a01004 	mov	r1, r4
  3e8bd4:	e1a02005 	mov	r2, r5
  3e8bd8:	ebffffc8 	bl	3e8b00 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player>
  3e8bdc:	e1a00004 	mov	r0, r4
  3e8be0:	e284100c 	add	r1, r4, #12	; 0xc
  3e8be4:	e1a02005 	mov	r2, r5
  3e8be8:	ebffffc4 	bl	3e8b00 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player>
  3e8bec:	e1a00004 	mov	r0, r4
  3e8bf0:	e2841018 	add	r1, r4, #24	; 0x18
  3e8bf4:	e1a02005 	mov	r2, r5
  3e8bf8:	ebffffaa 	bl	3e8aa8 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player>
  3e8bfc:	e1a00004 	mov	r0, r4
  3e8c00:	e2841024 	add	r1, r4, #36	; 0x24
  3e8c04:	e1a02005 	mov	r2, r5
  3e8c08:	ebffffa6 	bl	3e8aa8 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player>
  3e8c0c:	e1a00004 	mov	r0, r4
  3e8c10:	e2841030 	add	r1, r4, #48	; 0x30
  3e8c14:	e1a02005 	mov	r2, r5
  3e8c18:	ebffffa2 	bl	3e8aa8 <_ZN15ShopItemManager8ThrowOutERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player>
  3e8c1c:	e1a00004 	mov	r0, r4
  3e8c20:	e1a02005 	mov	r2, r5
  3e8c24:	e284103c 	add	r1, r4, #60	; 0x3c
  3e8c28:	e8bd4070 	pop	{r4, r5, r6, lr}
  3e8c2c:	eaffffc9 	b	3e8b58 <_ZN15ShopItemManager8ThrowOutERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player>
  3e8c30:	00aa0034 	.word	0x00aa0034
