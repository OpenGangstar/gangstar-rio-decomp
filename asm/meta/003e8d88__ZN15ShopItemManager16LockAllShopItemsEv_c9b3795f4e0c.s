/* _ZN15ShopItemManager16LockAllShopItemsEv
 * ShopItemManager::LockAllShopItems()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8155
 * Address: 0x003e8d88  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8155
 * Status: analysis listing
 */

003e8d88 <_ZN15ShopItemManager16LockAllShopItemsEv>:
  3e8d88:	e59f306c 	ldr	r3, [pc, #108]	; 3e8dfc <_ZN15ShopItemManager16LockAllShopItemsEv+0x74>
  3e8d8c:	e1a01000 	mov	r1, r0
  3e8d90:	e92d4070 	push	{r4, r5, r6, lr}
  3e8d94:	e79f3003 	ldr	r3, [pc, r3]
  3e8d98:	e1a04000 	mov	r4, r0
  3e8d9c:	e5935000 	ldr	r5, [r3]
  3e8da0:	e1a02005 	mov	r2, r5
  3e8da4:	eb000025 	bl	3e8e40 <_ZN15ShopItemManager4LockERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player>
  3e8da8:	e1a00004 	mov	r0, r4
  3e8dac:	e284100c 	add	r1, r4, #12	; 0xc
  3e8db0:	e1a02005 	mov	r2, r5
  3e8db4:	eb000021 	bl	3e8e40 <_ZN15ShopItemManager4LockERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player>
  3e8db8:	e1a00004 	mov	r0, r4
  3e8dbc:	e2841018 	add	r1, r4, #24	; 0x18
  3e8dc0:	e1a02005 	mov	r2, r5
  3e8dc4:	eb00000d 	bl	3e8e00 <_ZN15ShopItemManager4LockERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player>
  3e8dc8:	e1a00004 	mov	r0, r4
  3e8dcc:	e2841024 	add	r1, r4, #36	; 0x24
  3e8dd0:	e1a02005 	mov	r2, r5
  3e8dd4:	eb000009 	bl	3e8e00 <_ZN15ShopItemManager4LockERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player>
  3e8dd8:	e1a00004 	mov	r0, r4
  3e8ddc:	e2841030 	add	r1, r4, #48	; 0x30
  3e8de0:	e1a02005 	mov	r2, r5
  3e8de4:	eb000005 	bl	3e8e00 <_ZN15ShopItemManager4LockERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player>
  3e8de8:	e1a00004 	mov	r0, r4
  3e8dec:	e1a02005 	mov	r2, r5
  3e8df0:	e284103c 	add	r1, r4, #60	; 0x3c
  3e8df4:	e8bd4070 	pop	{r4, r5, r6, lr}
  3e8df8:	ea000020 	b	3e8e80 <_ZN15ShopItemManager4LockERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player>
  3e8dfc:	00a9fe58 	.word	0x00a9fe58
