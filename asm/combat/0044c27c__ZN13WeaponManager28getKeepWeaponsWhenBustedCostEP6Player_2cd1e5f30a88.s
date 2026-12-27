/* _ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player
 * WeaponManager::getKeepWeaponsWhenBustedCost(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33355
 * Address: 0x0044c27c  Size: 0x644
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 33355
 * Status: analysis listing
 */

0044c27c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player>:
  44c27c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  44c280:	e59f4628 	ldr	r4, [pc, #1576]	; 44c8b0 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x634>
  44c284:	e5915700 	ldr	r5, [r1, #1792]
  44c288:	e1a07001 	mov	r7, r1
  44c28c:	e59f1620 	ldr	r1, [pc, #1568]	; 44c8b4 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x638>
  44c290:	e08f4004 	add	r4, pc, r4
  44c294:	e3073aec 	movw	r3, #31468	; 0x7aec
  44c298:	e3072ae8 	movw	r2, #31464	; 0x7ae8
  44c29c:	e59560b0 	ldr	r6, [r5, #176]
  44c2a0:	e3403001 	movt	r3, #1	; 0x1
  44c2a4:	e7941001 	ldr	r1, [r4, r1]
  44c2a8:	e3402001 	movt	r2, #1	; 0x1
  44c2ac:	e3560000 	cmp	r6, #0	; 0x0
  44c2b0:	e24dd024 	sub	sp, sp, #36	; 0x24
  44c2b4:	e1a08000 	mov	r8, r0
  44c2b8:	e5911000 	ldr	r1, [r1]
  44c2bc:	e7919002 	ldr	r9, [r1, r2]
  44c2c0:	e791b003 	ldr	fp, [r1, r3]
  44c2c4:	0a000003 	beq	44c2d8 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x5c>
  44c2c8:	e1a00006 	mov	r0, r6
  44c2cc:	ebfff6b9 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44c2d0:	e250a000 	subs	sl, r0, #0	; 0x0
  44c2d4:	0a00013b 	beq	44c7c8 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x54c>
  44c2d8:	e3a06000 	mov	r6, #0	; 0x0
  44c2dc:	e595a0b4 	ldr	sl, [r5, #180]
  44c2e0:	e35a0000 	cmp	sl, #0	; 0x0
  44c2e4:	0a000004 	beq	44c2fc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x80>
  44c2e8:	e1a0000a 	mov	r0, sl
  44c2ec:	ebfff6b1 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44c2f0:	e3500000 	cmp	r0, #0	; 0x0
  44c2f4:	e58d0008 	str	r0, [sp, #8]
  44c2f8:	0a000102 	beq	44c708 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x48c>
  44c2fc:	e595a0b8 	ldr	sl, [r5, #184]
  44c300:	e35a0000 	cmp	sl, #0	; 0x0
  44c304:	0a000004 	beq	44c31c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xa0>
  44c308:	e1a0000a 	mov	r0, sl
  44c30c:	ebfff6a9 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44c310:	e3500000 	cmp	r0, #0	; 0x0
  44c314:	e58d0008 	str	r0, [sp, #8]
  44c318:	0a0000ca 	beq	44c648 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x3cc>
  44c31c:	e595a0bc 	ldr	sl, [r5, #188]
  44c320:	e35a0000 	cmp	sl, #0	; 0x0
  44c324:	0a000004 	beq	44c33c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xc0>
  44c328:	e1a0000a 	mov	r0, sl
  44c32c:	ebfff6a1 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44c330:	e3500000 	cmp	r0, #0	; 0x0
  44c334:	e58d0008 	str	r0, [sp, #8]
  44c338:	0a000092 	beq	44c588 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x30c>
  44c33c:	e595a0c0 	ldr	sl, [r5, #192]
  44c340:	e35a0000 	cmp	sl, #0	; 0x0
  44c344:	0a000004 	beq	44c35c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xe0>
  44c348:	e1a0000a 	mov	r0, sl
  44c34c:	ebfff699 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44c350:	e3500000 	cmp	r0, #0	; 0x0
  44c354:	e58d0008 	str	r0, [sp, #8]
  44c358:	0a00005a 	beq	44c4c8 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x24c>
  44c35c:	e59550c4 	ldr	r5, [r5, #196]
  44c360:	e3550000 	cmp	r5, #0	; 0x0
  44c364:	0a000003 	beq	44c378 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xfc>
  44c368:	e1a00005 	mov	r0, r5
  44c36c:	ebfff691 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44c370:	e250a000 	subs	sl, r0, #0	; 0x0
  44c374:	0a000023 	beq	44c408 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x18c>
  44c378:	e59738a0 	ldr	r3, [r7, #2208]
  44c37c:	e3530000 	cmp	r3, #0	; 0x0
  44c380:	da00001d 	ble	44c3fc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x180>
  44c384:	e303107a 	movw	r1, #12410	; 0x307a
  44c388:	e1a00009 	mov	r0, r9
  44c38c:	eb03606d 	bl	524548 <_ZNK13StringManager9getStringEi>
  44c390:	e28d5014 	add	r5, sp, #20	; 0x14
  44c394:	e28d2018 	add	r2, sp, #24	; 0x18
  44c398:	e1a01000 	mov	r1, r0
  44c39c:	e1a00005 	mov	r0, r5
  44c3a0:	ebfea328 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  44c3a4:	e1a01005 	mov	r1, r5
  44c3a8:	e1a0000b 	mov	r0, fp
  44c3ac:	ebfe6f4f 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  44c3b0:	e59f2500 	ldr	r2, [pc, #1280]	; 44c8b8 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x63c>
  44c3b4:	e3a01064 	mov	r1, #100	; 0x64
  44c3b8:	e59738a0 	ldr	r3, [r7, #2208]
  44c3bc:	e7942002 	ldr	r2, [r4, r2]
  44c3c0:	e5922000 	ldr	r2, [r2]
  44c3c4:	e59228a4 	ldr	r2, [r2, #2212]
  44c3c8:	e0010291 	mul	r1, r1, r2
  44c3cc:	e5902008 	ldr	r2, [r0, #8]
  44c3d0:	e0030293 	mul	r3, r3, r2
  44c3d4:	e0833103 	add	r3, r3, r3, lsl #2
  44c3d8:	e1a00083 	lsl	r0, r3, #1
  44c3dc:	ebfcd453 	bl	381530 <__aeabi_idiv>
  44c3e0:	e59f34d4 	ldr	r3, [pc, #1236]	; 44c8bc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x640>
  44c3e4:	e7943003 	ldr	r3, [r4, r3]
  44c3e8:	e59d4014 	ldr	r4, [sp, #20]
  44c3ec:	e244400c 	sub	r4, r4, #12	; 0xc
  44c3f0:	e1540003 	cmp	r4, r3
  44c3f4:	e0866000 	add	r6, r6, r0
  44c3f8:	1a000123 	bne	44c88c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x610>
  44c3fc:	e1a00006 	mov	r0, r6
  44c400:	e28dd024 	add	sp, sp, #36	; 0x24
  44c404:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  44c408:	e1a00005 	mov	r0, r5
  44c40c:	ebfff670 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  44c410:	e5951050 	ldr	r1, [r5, #80]
  44c414:	e3500000 	cmp	r0, #0	; 0x0
  44c418:	13a00002 	movne	r0, #2	; 0x2
  44c41c:	03a00001 	moveq	r0, #1	; 0x1
  44c420:	e58d0008 	str	r0, [sp, #8]
  44c424:	e1a00008 	mov	r0, r8
  44c428:	eb000425 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44c42c:	e3700001 	cmn	r0, #1	; 0x1
  44c430:	0affffd0 	beq	44c378 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xfc>
  44c434:	e1a01000 	mov	r1, r0
  44c438:	e1a00009 	mov	r0, r9
  44c43c:	eb036041 	bl	524548 <_ZNK13StringManager9getStringEi>
  44c440:	e28d5014 	add	r5, sp, #20	; 0x14
  44c444:	e28d201c 	add	r2, sp, #28	; 0x1c
  44c448:	e1a01000 	mov	r1, r0
  44c44c:	e1a00005 	mov	r0, r5
  44c450:	ebfea2fc 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  44c454:	e1a01005 	mov	r1, r5
  44c458:	e1a0000b 	mov	r0, fp
  44c45c:	ebfe6f23 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  44c460:	e59f2454 	ldr	r2, [pc, #1108]	; 44c8bc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x640>
  44c464:	e59d5014 	ldr	r5, [sp, #20]
  44c468:	e308351f 	movw	r3, #34079	; 0x851f
  44c46c:	e59d1008 	ldr	r1, [sp, #8]
  44c470:	e34531eb 	movt	r3, #20971	; 0x51eb
  44c474:	e7942002 	ldr	r2, [r4, r2]
  44c478:	e245500c 	sub	r5, r5, #12	; 0xc
  44c47c:	e1550002 	cmp	r5, r2
  44c480:	e5902008 	ldr	r2, [r0, #8]
  44c484:	e0822102 	add	r2, r2, r2, lsl #2
  44c488:	e1a02082 	lsl	r2, r2, #1
  44c48c:	e0020291 	mul	r2, r1, r2
  44c490:	e0c30293 	smull	r0, r3, r3, r2
  44c494:	e1a02fc2 	asr	r2, r2, #31
  44c498:	e06232c3 	rsb	r3, r2, r3, asr #5
  44c49c:	e0866003 	add	r6, r6, r3
  44c4a0:	0affffb4 	beq	44c378 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xfc>
  44c4a4:	e2850008 	add	r0, r5, #8	; 0x8
  44c4a8:	e3e01000 	mvn	r1, #0	; 0x0
  44c4ac:	eb20de8b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44c4b0:	e3500000 	cmp	r0, #0	; 0x0
  44c4b4:	caffffaf 	bgt	44c378 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xfc>
  44c4b8:	e1a00005 	mov	r0, r5
  44c4bc:	e1a0100a 	mov	r1, sl
  44c4c0:	ebfcffae 	bl	38c380 <_Z10CustomFreePvi>
  44c4c4:	eaffffab 	b	44c378 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xfc>
  44c4c8:	e1a0000a 	mov	r0, sl
  44c4cc:	ebfff640 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  44c4d0:	e59a1050 	ldr	r1, [sl, #80]
  44c4d4:	e3500000 	cmp	r0, #0	; 0x0
  44c4d8:	13a00002 	movne	r0, #2	; 0x2
  44c4dc:	03a00001 	moveq	r0, #1	; 0x1
  44c4e0:	e58d000c 	str	r0, [sp, #12]
  44c4e4:	e1a00008 	mov	r0, r8
  44c4e8:	eb0003f5 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44c4ec:	e3700001 	cmn	r0, #1	; 0x1
  44c4f0:	0affff99 	beq	44c35c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xe0>
  44c4f4:	e1a01000 	mov	r1, r0
  44c4f8:	e1a00009 	mov	r0, r9
  44c4fc:	eb036011 	bl	524548 <_ZNK13StringManager9getStringEi>
  44c500:	e28da014 	add	sl, sp, #20	; 0x14
  44c504:	e28d201c 	add	r2, sp, #28	; 0x1c
  44c508:	e1a01000 	mov	r1, r0
  44c50c:	e1a0000a 	mov	r0, sl
  44c510:	ebfea2cc 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  44c514:	e1a0100a 	mov	r1, sl
  44c518:	e1a0000b 	mov	r0, fp
  44c51c:	ebfe6ef3 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  44c520:	e59f2394 	ldr	r2, [pc, #916]	; 44c8bc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x640>
  44c524:	e308351f 	movw	r3, #34079	; 0x851f
  44c528:	e34531eb 	movt	r3, #20971	; 0x51eb
  44c52c:	e7941002 	ldr	r1, [r4, r2]
  44c530:	e59d2014 	ldr	r2, [sp, #20]
  44c534:	e242a00c 	sub	sl, r2, #12	; 0xc
  44c538:	e15a0001 	cmp	sl, r1
  44c53c:	e59d100c 	ldr	r1, [sp, #12]
  44c540:	e5902008 	ldr	r2, [r0, #8]
  44c544:	e0822102 	add	r2, r2, r2, lsl #2
  44c548:	e1a02082 	lsl	r2, r2, #1
  44c54c:	e0020291 	mul	r2, r1, r2
  44c550:	e0c30293 	smull	r0, r3, r3, r2
  44c554:	e1a02fc2 	asr	r2, r2, #31
  44c558:	e06232c3 	rsb	r3, r2, r3, asr #5
  44c55c:	e0866003 	add	r6, r6, r3
  44c560:	0affff7d 	beq	44c35c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xe0>
  44c564:	e28a0008 	add	r0, sl, #8	; 0x8
  44c568:	e3e01000 	mvn	r1, #0	; 0x0
  44c56c:	eb20de5b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44c570:	e3500000 	cmp	r0, #0	; 0x0
  44c574:	caffff78 	bgt	44c35c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xe0>
  44c578:	e1a0000a 	mov	r0, sl
  44c57c:	e59d1008 	ldr	r1, [sp, #8]
  44c580:	ebfcff7e 	bl	38c380 <_Z10CustomFreePvi>
  44c584:	eaffff74 	b	44c35c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xe0>
  44c588:	e1a0000a 	mov	r0, sl
  44c58c:	ebfff610 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  44c590:	e59a1050 	ldr	r1, [sl, #80]
  44c594:	e3500000 	cmp	r0, #0	; 0x0
  44c598:	13a00002 	movne	r0, #2	; 0x2
  44c59c:	03a00001 	moveq	r0, #1	; 0x1
  44c5a0:	e58d000c 	str	r0, [sp, #12]
  44c5a4:	e1a00008 	mov	r0, r8
  44c5a8:	eb0003c5 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44c5ac:	e3700001 	cmn	r0, #1	; 0x1
  44c5b0:	0affff61 	beq	44c33c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xc0>
  44c5b4:	e1a01000 	mov	r1, r0
  44c5b8:	e1a00009 	mov	r0, r9
  44c5bc:	eb035fe1 	bl	524548 <_ZNK13StringManager9getStringEi>
  44c5c0:	e28da014 	add	sl, sp, #20	; 0x14
  44c5c4:	e28d201c 	add	r2, sp, #28	; 0x1c
  44c5c8:	e1a01000 	mov	r1, r0
  44c5cc:	e1a0000a 	mov	r0, sl
  44c5d0:	ebfea29c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  44c5d4:	e1a0100a 	mov	r1, sl
  44c5d8:	e1a0000b 	mov	r0, fp
  44c5dc:	ebfe6ec3 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  44c5e0:	e59f22d4 	ldr	r2, [pc, #724]	; 44c8bc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x640>
  44c5e4:	e308351f 	movw	r3, #34079	; 0x851f
  44c5e8:	e34531eb 	movt	r3, #20971	; 0x51eb
  44c5ec:	e7941002 	ldr	r1, [r4, r2]
  44c5f0:	e59d2014 	ldr	r2, [sp, #20]
  44c5f4:	e242a00c 	sub	sl, r2, #12	; 0xc
  44c5f8:	e15a0001 	cmp	sl, r1
  44c5fc:	e59d100c 	ldr	r1, [sp, #12]
  44c600:	e5902008 	ldr	r2, [r0, #8]
  44c604:	e0822102 	add	r2, r2, r2, lsl #2
  44c608:	e1a02082 	lsl	r2, r2, #1
  44c60c:	e0020291 	mul	r2, r1, r2
  44c610:	e0c30293 	smull	r0, r3, r3, r2
  44c614:	e1a02fc2 	asr	r2, r2, #31
  44c618:	e06232c3 	rsb	r3, r2, r3, asr #5
  44c61c:	e0866003 	add	r6, r6, r3
  44c620:	0affff45 	beq	44c33c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xc0>
  44c624:	e28a0008 	add	r0, sl, #8	; 0x8
  44c628:	e3e01000 	mvn	r1, #0	; 0x0
  44c62c:	eb20de2b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44c630:	e3500000 	cmp	r0, #0	; 0x0
  44c634:	caffff40 	bgt	44c33c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xc0>
  44c638:	e1a0000a 	mov	r0, sl
  44c63c:	e59d1008 	ldr	r1, [sp, #8]
  44c640:	ebfcff4e 	bl	38c380 <_Z10CustomFreePvi>
  44c644:	eaffff3c 	b	44c33c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xc0>
  44c648:	e1a0000a 	mov	r0, sl
  44c64c:	ebfff5e0 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  44c650:	e59a1050 	ldr	r1, [sl, #80]
  44c654:	e3500000 	cmp	r0, #0	; 0x0
  44c658:	13a00002 	movne	r0, #2	; 0x2
  44c65c:	03a00001 	moveq	r0, #1	; 0x1
  44c660:	e58d000c 	str	r0, [sp, #12]
  44c664:	e1a00008 	mov	r0, r8
  44c668:	eb000395 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44c66c:	e3700001 	cmn	r0, #1	; 0x1
  44c670:	0affff29 	beq	44c31c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xa0>
  44c674:	e1a01000 	mov	r1, r0
  44c678:	e1a00009 	mov	r0, r9
  44c67c:	eb035fb1 	bl	524548 <_ZNK13StringManager9getStringEi>
  44c680:	e28da014 	add	sl, sp, #20	; 0x14
  44c684:	e28d201c 	add	r2, sp, #28	; 0x1c
  44c688:	e1a01000 	mov	r1, r0
  44c68c:	e1a0000a 	mov	r0, sl
  44c690:	ebfea26c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  44c694:	e1a0100a 	mov	r1, sl
  44c698:	e1a0000b 	mov	r0, fp
  44c69c:	ebfe6e93 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  44c6a0:	e59f2214 	ldr	r2, [pc, #532]	; 44c8bc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x640>
  44c6a4:	e308351f 	movw	r3, #34079	; 0x851f
  44c6a8:	e34531eb 	movt	r3, #20971	; 0x51eb
  44c6ac:	e7941002 	ldr	r1, [r4, r2]
  44c6b0:	e59d2014 	ldr	r2, [sp, #20]
  44c6b4:	e242a00c 	sub	sl, r2, #12	; 0xc
  44c6b8:	e15a0001 	cmp	sl, r1
  44c6bc:	e59d100c 	ldr	r1, [sp, #12]
  44c6c0:	e5902008 	ldr	r2, [r0, #8]
  44c6c4:	e0822102 	add	r2, r2, r2, lsl #2
  44c6c8:	e1a02082 	lsl	r2, r2, #1
  44c6cc:	e0020291 	mul	r2, r1, r2
  44c6d0:	e0c30293 	smull	r0, r3, r3, r2
  44c6d4:	e1a02fc2 	asr	r2, r2, #31
  44c6d8:	e06232c3 	rsb	r3, r2, r3, asr #5
  44c6dc:	e0866003 	add	r6, r6, r3
  44c6e0:	0affff0d 	beq	44c31c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xa0>
  44c6e4:	e28a0008 	add	r0, sl, #8	; 0x8
  44c6e8:	e3e01000 	mvn	r1, #0	; 0x0
  44c6ec:	eb20ddfb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44c6f0:	e3500000 	cmp	r0, #0	; 0x0
  44c6f4:	caffff08 	bgt	44c31c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xa0>
  44c6f8:	e1a0000a 	mov	r0, sl
  44c6fc:	e59d1008 	ldr	r1, [sp, #8]
  44c700:	ebfcff1e 	bl	38c380 <_Z10CustomFreePvi>
  44c704:	eaffff04 	b	44c31c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0xa0>
  44c708:	e1a0000a 	mov	r0, sl
  44c70c:	ebfff5b0 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  44c710:	e59a1050 	ldr	r1, [sl, #80]
  44c714:	e3500000 	cmp	r0, #0	; 0x0
  44c718:	13a00002 	movne	r0, #2	; 0x2
  44c71c:	03a00001 	moveq	r0, #1	; 0x1
  44c720:	e58d000c 	str	r0, [sp, #12]
  44c724:	e1a00008 	mov	r0, r8
  44c728:	eb000365 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44c72c:	e3700001 	cmn	r0, #1	; 0x1
  44c730:	0afffef1 	beq	44c2fc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x80>
  44c734:	e1a01000 	mov	r1, r0
  44c738:	e1a00009 	mov	r0, r9
  44c73c:	eb035f81 	bl	524548 <_ZNK13StringManager9getStringEi>
  44c740:	e28da014 	add	sl, sp, #20	; 0x14
  44c744:	e28d201c 	add	r2, sp, #28	; 0x1c
  44c748:	e1a01000 	mov	r1, r0
  44c74c:	e1a0000a 	mov	r0, sl
  44c750:	ebfea23c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  44c754:	e1a0100a 	mov	r1, sl
  44c758:	e1a0000b 	mov	r0, fp
  44c75c:	ebfe6e63 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  44c760:	e59f2154 	ldr	r2, [pc, #340]	; 44c8bc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x640>
  44c764:	e308351f 	movw	r3, #34079	; 0x851f
  44c768:	e34531eb 	movt	r3, #20971	; 0x51eb
  44c76c:	e7941002 	ldr	r1, [r4, r2]
  44c770:	e59d2014 	ldr	r2, [sp, #20]
  44c774:	e242a00c 	sub	sl, r2, #12	; 0xc
  44c778:	e15a0001 	cmp	sl, r1
  44c77c:	e59d100c 	ldr	r1, [sp, #12]
  44c780:	e5902008 	ldr	r2, [r0, #8]
  44c784:	e0822102 	add	r2, r2, r2, lsl #2
  44c788:	e1a02082 	lsl	r2, r2, #1
  44c78c:	e0020291 	mul	r2, r1, r2
  44c790:	e0c30293 	smull	r0, r3, r3, r2
  44c794:	e1a02fc2 	asr	r2, r2, #31
  44c798:	e06232c3 	rsb	r3, r2, r3, asr #5
  44c79c:	e0866003 	add	r6, r6, r3
  44c7a0:	0afffed5 	beq	44c2fc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x80>
  44c7a4:	e28a0008 	add	r0, sl, #8	; 0x8
  44c7a8:	e3e01000 	mvn	r1, #0	; 0x0
  44c7ac:	eb20ddcb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44c7b0:	e3500000 	cmp	r0, #0	; 0x0
  44c7b4:	cafffed0 	bgt	44c2fc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x80>
  44c7b8:	e1a0000a 	mov	r0, sl
  44c7bc:	e59d1008 	ldr	r1, [sp, #8]
  44c7c0:	ebfcfeee 	bl	38c380 <_Z10CustomFreePvi>
  44c7c4:	eafffecc 	b	44c2fc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x80>
  44c7c8:	e1a00006 	mov	r0, r6
  44c7cc:	ebfff580 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  44c7d0:	e5961050 	ldr	r1, [r6, #80]
  44c7d4:	e3500000 	cmp	r0, #0	; 0x0
  44c7d8:	13a00002 	movne	r0, #2	; 0x2
  44c7dc:	03a00001 	moveq	r0, #1	; 0x1
  44c7e0:	e58d0008 	str	r0, [sp, #8]
  44c7e4:	e1a00008 	mov	r0, r8
  44c7e8:	eb000335 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44c7ec:	e3700001 	cmn	r0, #1	; 0x1
  44c7f0:	0afffeb8 	beq	44c2d8 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x5c>
  44c7f4:	e1a01000 	mov	r1, r0
  44c7f8:	e1a00009 	mov	r0, r9
  44c7fc:	eb035f51 	bl	524548 <_ZNK13StringManager9getStringEi>
  44c800:	e28d6014 	add	r6, sp, #20	; 0x14
  44c804:	e28d201c 	add	r2, sp, #28	; 0x1c
  44c808:	e1a01000 	mov	r1, r0
  44c80c:	e1a00006 	mov	r0, r6
  44c810:	ebfea20c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  44c814:	e1a01006 	mov	r1, r6
  44c818:	e1a0000b 	mov	r0, fp
  44c81c:	ebfe6e33 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  44c820:	e59f2094 	ldr	r2, [pc, #148]	; 44c8bc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x640>
  44c824:	e308351f 	movw	r3, #34079	; 0x851f
  44c828:	e34531eb 	movt	r3, #20971	; 0x51eb
  44c82c:	e7941002 	ldr	r1, [r4, r2]
  44c830:	e59d2014 	ldr	r2, [sp, #20]
  44c834:	e242200c 	sub	r2, r2, #12	; 0xc
  44c838:	e1520001 	cmp	r2, r1
  44c83c:	e5901008 	ldr	r1, [r0, #8]
  44c840:	e59d0008 	ldr	r0, [sp, #8]
  44c844:	e0811101 	add	r1, r1, r1, lsl #2
  44c848:	e1a01081 	lsl	r1, r1, #1
  44c84c:	e0010190 	mul	r1, r0, r1
  44c850:	e0c30193 	smull	r0, r3, r3, r1
  44c854:	e1a01fc1 	asr	r1, r1, #31
  44c858:	e06162c3 	rsb	r6, r1, r3, asr #5
  44c85c:	0afffe9e 	beq	44c2dc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x60>
  44c860:	e2820008 	add	r0, r2, #8	; 0x8
  44c864:	e3e01000 	mvn	r1, #0	; 0x0
  44c868:	e58d2004 	str	r2, [sp, #4]
  44c86c:	eb20dd9b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44c870:	e59d2004 	ldr	r2, [sp, #4]
  44c874:	e3500000 	cmp	r0, #0	; 0x0
  44c878:	cafffe97 	bgt	44c2dc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x60>
  44c87c:	e1a00002 	mov	r0, r2
  44c880:	e1a0100a 	mov	r1, sl
  44c884:	ebfcfebd 	bl	38c380 <_Z10CustomFreePvi>
  44c888:	eafffe93 	b	44c2dc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x60>
  44c88c:	e2840008 	add	r0, r4, #8	; 0x8
  44c890:	e3e01000 	mvn	r1, #0	; 0x0
  44c894:	eb20dd91 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44c898:	e3500000 	cmp	r0, #0	; 0x0
  44c89c:	cafffed6 	bgt	44c3fc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x180>
  44c8a0:	e1a00004 	mov	r0, r4
  44c8a4:	e3a01000 	mov	r1, #0	; 0x0
  44c8a8:	ebfcfeb4 	bl	38c380 <_Z10CustomFreePvi>
  44c8ac:	eafffed2 	b	44c3fc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player+0x180>
  44c8b0:	00a39214 	.word	0x00a39214
  44c8b4:	000047e0 	.word	0x000047e0
  44c8b8:	00003748 	.word	0x00003748
  44c8bc:	000041b8 	.word	0x000041b8
