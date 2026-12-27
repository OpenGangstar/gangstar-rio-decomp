/* _ZN15ShopItemManager19GetAllOwnedVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE
 * ShopItemManager::GetAllOwnedVehicles(std::vector<CarRentalItem*, GameAllocator<CarRentalItem*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28493
 * Address: 0x003ea040  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28493
 * Status: analysis listing
 */

003ea040 <_ZN15ShopItemManager19GetAllOwnedVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE>:
  3ea040:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  3ea044:	e1a06000 	mov	r6, r0
  3ea048:	e590403c 	ldr	r4, [r0, #60]
  3ea04c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3ea050:	e5963040 	ldr	r3, [r6, #64]
  3ea054:	e1a0a001 	mov	sl, r1
  3ea058:	e59f5064 	ldr	r5, [pc, #100]	; 3ea0c4 <_ZN15ShopItemManager19GetAllOwnedVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x84>
  3ea05c:	e28d8004 	add	r8, sp, #4	; 0x4
  3ea060:	e1530004 	cmp	r3, r4
  3ea064:	e59f705c 	ldr	r7, [pc, #92]	; 3ea0c8 <_ZN15ShopItemManager19GetAllOwnedVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x88>
  3ea068:	e08f5005 	add	r5, pc, r5
  3ea06c:	e1a00004 	mov	r0, r4
  3ea070:	0a00000b 	beq	3ea0a4 <_ZN15ShopItemManager19GetAllOwnedVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x64>
  3ea074:	e7952007 	ldr	r2, [r5, r7]
  3ea078:	e5943000 	ldr	r3, [r4]
  3ea07c:	e5921000 	ldr	r1, [r2]
  3ea080:	e1a0e00f 	mov	lr, pc
  3ea084:	e593f000 	ldr	pc, [r3]
  3ea088:	e3500000 	cmp	r0, #0	; 0x0
  3ea08c:	1a000006 	bne	3ea0ac <_ZN15ShopItemManager19GetAllOwnedVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x6c>
  3ea090:	e284403c 	add	r4, r4, #60	; 0x3c
  3ea094:	e5963040 	ldr	r3, [r6, #64]
  3ea098:	e1a00004 	mov	r0, r4
  3ea09c:	e1530004 	cmp	r3, r4
  3ea0a0:	1afffff3 	bne	3ea074 <_ZN15ShopItemManager19GetAllOwnedVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x34>
  3ea0a4:	e28dd00c 	add	sp, sp, #12	; 0xc
  3ea0a8:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  3ea0ac:	e1a0000a 	mov	r0, sl
  3ea0b0:	e1a01008 	mov	r1, r8
  3ea0b4:	e58d4004 	str	r4, [sp, #4]
  3ea0b8:	eb003809 	bl	3f80e4 <_ZNSt6vectorIP13CarRentalItem13GameAllocatorIS1_EE9push_backERKS1_>
  3ea0bc:	e284403c 	add	r4, r4, #60	; 0x3c
  3ea0c0:	eafffff3 	b	3ea094 <_ZN15ShopItemManager19GetAllOwnedVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE+0x54>
  3ea0c4:	00a9b43c 	.word	0x00a9b43c
  3ea0c8:	00003748 	.word	0x00003748
