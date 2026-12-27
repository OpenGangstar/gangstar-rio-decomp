/* _ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb
 * WeaponManager::lockWeaponInCarryingList(WeaponInfos&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4591
 * Address: 0x0044b070  Size: 0x3c8
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 4591
 * Status: analysis listing
 */

0044b070 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb>:
  44b070:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44b074:	e2527000 	subs	r7, r2, #0	; 0x0
  44b078:	e59f23b0 	ldr	r2, [pc, #944]	; 44b430 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x3c0>
  44b07c:	e3073aec 	movw	r3, #31468	; 0x7aec
  44b080:	e3403001 	movt	r3, #1	; 0x1
  44b084:	e1a04001 	mov	r4, r1
  44b088:	e79f2002 	ldr	r2, [pc, r2]
  44b08c:	e1a06000 	mov	r6, r0
  44b090:	e5922000 	ldr	r2, [r2]
  44b094:	e7925003 	ldr	r5, [r2, r3]
  44b098:	1a00005a 	bne	44b208 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x198>
  44b09c:	e59130b0 	ldr	r3, [r1, #176]
  44b0a0:	e3530000 	cmp	r3, #0	; 0x0
  44b0a4:	0a000008 	beq	44b0cc <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x5c>
  44b0a8:	e5931050 	ldr	r1, [r3, #80]
  44b0ac:	e35100f4 	cmp	r1, #244	; 0xf4
  44b0b0:	0a000005 	beq	44b0cc <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x5c>
  44b0b4:	eb000902 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b0b8:	e1a02007 	mov	r2, r7
  44b0bc:	e1a01000 	mov	r1, r0
  44b0c0:	e1a00005 	mov	r0, r5
  44b0c4:	ebfe7664 	bl	3e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>
  44b0c8:	e58470b0 	str	r7, [r4, #176]
  44b0cc:	e59430b4 	ldr	r3, [r4, #180]
  44b0d0:	e3530000 	cmp	r3, #0	; 0x0
  44b0d4:	0a00000a 	beq	44b104 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x94>
  44b0d8:	e5931050 	ldr	r1, [r3, #80]
  44b0dc:	e35100f4 	cmp	r1, #244	; 0xf4
  44b0e0:	0a000007 	beq	44b104 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x94>
  44b0e4:	e1a00006 	mov	r0, r6
  44b0e8:	eb0008f5 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b0ec:	e3a02000 	mov	r2, #0	; 0x0
  44b0f0:	e1a01000 	mov	r1, r0
  44b0f4:	e1a00005 	mov	r0, r5
  44b0f8:	ebfe7657 	bl	3e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>
  44b0fc:	e3a03000 	mov	r3, #0	; 0x0
  44b100:	e58430b4 	str	r3, [r4, #180]
  44b104:	e59430b8 	ldr	r3, [r4, #184]
  44b108:	e3530000 	cmp	r3, #0	; 0x0
  44b10c:	0a00000a 	beq	44b13c <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0xcc>
  44b110:	e5931050 	ldr	r1, [r3, #80]
  44b114:	e35100f4 	cmp	r1, #244	; 0xf4
  44b118:	0a000007 	beq	44b13c <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0xcc>
  44b11c:	e1a00006 	mov	r0, r6
  44b120:	eb0008e7 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b124:	e3a02000 	mov	r2, #0	; 0x0
  44b128:	e1a01000 	mov	r1, r0
  44b12c:	e1a00005 	mov	r0, r5
  44b130:	ebfe7649 	bl	3e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>
  44b134:	e3a03000 	mov	r3, #0	; 0x0
  44b138:	e58430b8 	str	r3, [r4, #184]
  44b13c:	e59430bc 	ldr	r3, [r4, #188]
  44b140:	e3530000 	cmp	r3, #0	; 0x0
  44b144:	0a00000a 	beq	44b174 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x104>
  44b148:	e5931050 	ldr	r1, [r3, #80]
  44b14c:	e35100f4 	cmp	r1, #244	; 0xf4
  44b150:	0a000007 	beq	44b174 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x104>
  44b154:	e1a00006 	mov	r0, r6
  44b158:	eb0008d9 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b15c:	e3a02000 	mov	r2, #0	; 0x0
  44b160:	e1a01000 	mov	r1, r0
  44b164:	e1a00005 	mov	r0, r5
  44b168:	ebfe763b 	bl	3e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>
  44b16c:	e3a03000 	mov	r3, #0	; 0x0
  44b170:	e58430bc 	str	r3, [r4, #188]
  44b174:	e59430c0 	ldr	r3, [r4, #192]
  44b178:	e3530000 	cmp	r3, #0	; 0x0
  44b17c:	0a00000a 	beq	44b1ac <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x13c>
  44b180:	e5931050 	ldr	r1, [r3, #80]
  44b184:	e35100f4 	cmp	r1, #244	; 0xf4
  44b188:	0a000007 	beq	44b1ac <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x13c>
  44b18c:	e1a00006 	mov	r0, r6
  44b190:	eb0008cb 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b194:	e3a02000 	mov	r2, #0	; 0x0
  44b198:	e1a01000 	mov	r1, r0
  44b19c:	e1a00005 	mov	r0, r5
  44b1a0:	ebfe762d 	bl	3e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>
  44b1a4:	e3a03000 	mov	r3, #0	; 0x0
  44b1a8:	e58430c0 	str	r3, [r4, #192]
  44b1ac:	e59430c4 	ldr	r3, [r4, #196]
  44b1b0:	e3530000 	cmp	r3, #0	; 0x0
  44b1b4:	0a00000a 	beq	44b1e4 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x174>
  44b1b8:	e5931050 	ldr	r1, [r3, #80]
  44b1bc:	e35100f4 	cmp	r1, #244	; 0xf4
  44b1c0:	0a000007 	beq	44b1e4 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x174>
  44b1c4:	e1a00006 	mov	r0, r6
  44b1c8:	eb0008bd 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b1cc:	e3a02000 	mov	r2, #0	; 0x0
  44b1d0:	e1a01000 	mov	r1, r0
  44b1d4:	e1a00005 	mov	r0, r5
  44b1d8:	ebfe761f 	bl	3e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>
  44b1dc:	e3a03000 	mov	r3, #0	; 0x0
  44b1e0:	e58430c4 	str	r3, [r4, #196]
  44b1e4:	e59f3248 	ldr	r3, [pc, #584]	; 44b434 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x3c4>
  44b1e8:	e3a01001 	mov	r1, #1	; 0x1
  44b1ec:	e79f3003 	ldr	r3, [pc, r3]
  44b1f0:	e5933000 	ldr	r3, [r3]
  44b1f4:	e1a00003 	mov	r0, r3
  44b1f8:	e5933000 	ldr	r3, [r3]
  44b1fc:	e1a0e00f 	mov	lr, pc
  44b200:	e593f120 	ldr	pc, [r3, #288]
  44b204:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  44b208:	e59170b0 	ldr	r7, [r1, #176]
  44b20c:	e3570000 	cmp	r7, #0	; 0x0
  44b210:	0a000012 	beq	44b260 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x1f0>
  44b214:	e5971050 	ldr	r1, [r7, #80]
  44b218:	e35100f4 	cmp	r1, #244	; 0xf4
  44b21c:	0a00000f 	beq	44b260 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x1f0>
  44b220:	eb0008a7 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b224:	e3a02000 	mov	r2, #0	; 0x0
  44b228:	e1a01000 	mov	r1, r0
  44b22c:	e1a00005 	mov	r0, r5
  44b230:	ebfe7609 	bl	3e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>
  44b234:	e1a00007 	mov	r0, r7
  44b238:	ebfffabb 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44b23c:	e3700001 	cmn	r0, #1	; 0x1
  44b240:	0a000004 	beq	44b258 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x1e8>
  44b244:	e1a00007 	mov	r0, r7
  44b248:	ebfffab7 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44b24c:	e3a03000 	mov	r3, #0	; 0x0
  44b250:	e2800032 	add	r0, r0, #50	; 0x32
  44b254:	e7843100 	str	r3, [r4, r0, lsl #2]
  44b258:	e3a03000 	mov	r3, #0	; 0x0
  44b25c:	e58430b0 	str	r3, [r4, #176]
  44b260:	e59470b4 	ldr	r7, [r4, #180]
  44b264:	e3570000 	cmp	r7, #0	; 0x0
  44b268:	0a000013 	beq	44b2bc <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x24c>
  44b26c:	e5971050 	ldr	r1, [r7, #80]
  44b270:	e35100f4 	cmp	r1, #244	; 0xf4
  44b274:	0a000010 	beq	44b2bc <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x24c>
  44b278:	e1a00006 	mov	r0, r6
  44b27c:	eb000890 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b280:	e3a02000 	mov	r2, #0	; 0x0
  44b284:	e1a01000 	mov	r1, r0
  44b288:	e1a00005 	mov	r0, r5
  44b28c:	ebfe75f2 	bl	3e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>
  44b290:	e1a00007 	mov	r0, r7
  44b294:	ebfffaa4 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44b298:	e3700001 	cmn	r0, #1	; 0x1
  44b29c:	0a000004 	beq	44b2b4 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x244>
  44b2a0:	e1a00007 	mov	r0, r7
  44b2a4:	ebfffaa0 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44b2a8:	e3a03000 	mov	r3, #0	; 0x0
  44b2ac:	e2800032 	add	r0, r0, #50	; 0x32
  44b2b0:	e7843100 	str	r3, [r4, r0, lsl #2]
  44b2b4:	e3a03000 	mov	r3, #0	; 0x0
  44b2b8:	e58430b4 	str	r3, [r4, #180]
  44b2bc:	e59470b8 	ldr	r7, [r4, #184]
  44b2c0:	e3570000 	cmp	r7, #0	; 0x0
  44b2c4:	0a000013 	beq	44b318 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x2a8>
  44b2c8:	e5971050 	ldr	r1, [r7, #80]
  44b2cc:	e35100f4 	cmp	r1, #244	; 0xf4
  44b2d0:	0a000010 	beq	44b318 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x2a8>
  44b2d4:	e1a00006 	mov	r0, r6
  44b2d8:	eb000879 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b2dc:	e3a02000 	mov	r2, #0	; 0x0
  44b2e0:	e1a01000 	mov	r1, r0
  44b2e4:	e1a00005 	mov	r0, r5
  44b2e8:	ebfe75db 	bl	3e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>
  44b2ec:	e1a00007 	mov	r0, r7
  44b2f0:	ebfffa8d 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44b2f4:	e3700001 	cmn	r0, #1	; 0x1
  44b2f8:	0a000004 	beq	44b310 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x2a0>
  44b2fc:	e1a00007 	mov	r0, r7
  44b300:	ebfffa89 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44b304:	e3a03000 	mov	r3, #0	; 0x0
  44b308:	e2800032 	add	r0, r0, #50	; 0x32
  44b30c:	e7843100 	str	r3, [r4, r0, lsl #2]
  44b310:	e3a03000 	mov	r3, #0	; 0x0
  44b314:	e58430b8 	str	r3, [r4, #184]
  44b318:	e59470bc 	ldr	r7, [r4, #188]
  44b31c:	e3570000 	cmp	r7, #0	; 0x0
  44b320:	0a000013 	beq	44b374 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x304>
  44b324:	e5971050 	ldr	r1, [r7, #80]
  44b328:	e35100f4 	cmp	r1, #244	; 0xf4
  44b32c:	0a000010 	beq	44b374 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x304>
  44b330:	e1a00006 	mov	r0, r6
  44b334:	eb000862 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b338:	e3a02000 	mov	r2, #0	; 0x0
  44b33c:	e1a01000 	mov	r1, r0
  44b340:	e1a00005 	mov	r0, r5
  44b344:	ebfe75c4 	bl	3e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>
  44b348:	e1a00007 	mov	r0, r7
  44b34c:	ebfffa76 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44b350:	e3700001 	cmn	r0, #1	; 0x1
  44b354:	0a000004 	beq	44b36c <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x2fc>
  44b358:	e1a00007 	mov	r0, r7
  44b35c:	ebfffa72 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44b360:	e3a03000 	mov	r3, #0	; 0x0
  44b364:	e2800032 	add	r0, r0, #50	; 0x32
  44b368:	e7843100 	str	r3, [r4, r0, lsl #2]
  44b36c:	e3a03000 	mov	r3, #0	; 0x0
  44b370:	e58430bc 	str	r3, [r4, #188]
  44b374:	e59470c0 	ldr	r7, [r4, #192]
  44b378:	e3570000 	cmp	r7, #0	; 0x0
  44b37c:	0a000013 	beq	44b3d0 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x360>
  44b380:	e5971050 	ldr	r1, [r7, #80]
  44b384:	e35100f4 	cmp	r1, #244	; 0xf4
  44b388:	0a000010 	beq	44b3d0 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x360>
  44b38c:	e1a00006 	mov	r0, r6
  44b390:	eb00084b 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b394:	e3a02000 	mov	r2, #0	; 0x0
  44b398:	e1a01000 	mov	r1, r0
  44b39c:	e1a00005 	mov	r0, r5
  44b3a0:	ebfe75ad 	bl	3e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>
  44b3a4:	e1a00007 	mov	r0, r7
  44b3a8:	ebfffa5f 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44b3ac:	e3700001 	cmn	r0, #1	; 0x1
  44b3b0:	0a000004 	beq	44b3c8 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x358>
  44b3b4:	e1a00007 	mov	r0, r7
  44b3b8:	ebfffa5b 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44b3bc:	e3a03000 	mov	r3, #0	; 0x0
  44b3c0:	e2800032 	add	r0, r0, #50	; 0x32
  44b3c4:	e7843100 	str	r3, [r4, r0, lsl #2]
  44b3c8:	e3a03000 	mov	r3, #0	; 0x0
  44b3cc:	e58430c0 	str	r3, [r4, #192]
  44b3d0:	e59470c4 	ldr	r7, [r4, #196]
  44b3d4:	e3570000 	cmp	r7, #0	; 0x0
  44b3d8:	0affff81 	beq	44b1e4 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x174>
  44b3dc:	e5971050 	ldr	r1, [r7, #80]
  44b3e0:	e35100f4 	cmp	r1, #244	; 0xf4
  44b3e4:	0affff7e 	beq	44b1e4 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x174>
  44b3e8:	e1a00006 	mov	r0, r6
  44b3ec:	eb000834 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b3f0:	e3a02000 	mov	r2, #0	; 0x0
  44b3f4:	e1a01000 	mov	r1, r0
  44b3f8:	e1a00005 	mov	r0, r5
  44b3fc:	ebfe7596 	bl	3e8a5c <_ZN15ShopItemManager14ThrowOutByNameEiP6Player>
  44b400:	e1a00007 	mov	r0, r7
  44b404:	ebfffa48 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44b408:	e3700001 	cmn	r0, #1	; 0x1
  44b40c:	0a000004 	beq	44b424 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x3b4>
  44b410:	e1a00007 	mov	r0, r7
  44b414:	ebfffa44 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44b418:	e3a03000 	mov	r3, #0	; 0x0
  44b41c:	e2800032 	add	r0, r0, #50	; 0x32
  44b420:	e7843100 	str	r3, [r4, r0, lsl #2]
  44b424:	e3a03000 	mov	r3, #0	; 0x0
  44b428:	e58430c4 	str	r3, [r4, #196]
  44b42c:	eaffff6c 	b	44b1e4 <_ZN13WeaponManager24lockWeaponInCarryingListER11WeaponInfosb+0x174>
  44b430:	00a3ebfc 	.word	0x00a3ebfc
  44b434:	00a3da00 	.word	0x00a3da00
