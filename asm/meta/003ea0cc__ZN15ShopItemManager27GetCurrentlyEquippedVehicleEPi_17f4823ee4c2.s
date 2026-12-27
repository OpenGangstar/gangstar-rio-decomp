/* _ZN15ShopItemManager27GetCurrentlyEquippedVehicleEPi
 * ShopItemManager::GetCurrentlyEquippedVehicle(int*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16106
 * Address: 0x003ea0cc  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16106
 * Status: analysis listing
 */

003ea0cc <_ZN15ShopItemManager27GetCurrentlyEquippedVehicleEPi>:
  3ea0cc:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3ea0d0:	e59f5060 	ldr	r5, [pc, #96]	; 3ea138 <_ZN15ShopItemManager27GetCurrentlyEquippedVehicleEPi+0x6c>
  3ea0d4:	e1a06000 	mov	r6, r0
  3ea0d8:	e1a0a001 	mov	sl, r1
  3ea0dc:	e08f5005 	add	r5, pc, r5
  3ea0e0:	e59f8054 	ldr	r8, [pc, #84]	; 3ea13c <_ZN15ShopItemManager27GetCurrentlyEquippedVehicleEPi+0x70>
  3ea0e4:	e590403c 	ldr	r4, [r0, #60]
  3ea0e8:	ea000007 	b	3ea10c <_ZN15ShopItemManager27GetCurrentlyEquippedVehicleEPi+0x40>
  3ea0ec:	e7952008 	ldr	r2, [r5, r8]
  3ea0f0:	e5943000 	ldr	r3, [r4]
  3ea0f4:	e284403c 	add	r4, r4, #60	; 0x3c
  3ea0f8:	e5921000 	ldr	r1, [r2]
  3ea0fc:	e1a0e00f 	mov	lr, pc
  3ea100:	e593f018 	ldr	pc, [r3, #24]
  3ea104:	e3500000 	cmp	r0, #0	; 0x0
  3ea108:	1a000006 	bne	3ea128 <_ZN15ShopItemManager27GetCurrentlyEquippedVehicleEPi+0x5c>
  3ea10c:	e5963040 	ldr	r3, [r6, #64]
  3ea110:	e1a00004 	mov	r0, r4
  3ea114:	e1a07004 	mov	r7, r4
  3ea118:	e1530004 	cmp	r3, r4
  3ea11c:	1afffff2 	bne	3ea0ec <_ZN15ShopItemManager27GetCurrentlyEquippedVehicleEPi+0x20>
  3ea120:	e3a00000 	mov	r0, #0	; 0x0
  3ea124:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3ea128:	e597300c 	ldr	r3, [r7, #12]
  3ea12c:	e3a00001 	mov	r0, #1	; 0x1
  3ea130:	e58a3000 	str	r3, [sl]
  3ea134:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3ea138:	00a9b3c8 	.word	0x00a9b3c8
  3ea13c:	00003748 	.word	0x00003748
