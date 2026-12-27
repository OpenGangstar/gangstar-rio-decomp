/* _ZN6Player13attackPressedEv
 * Player::attackPressed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33934
 * Address: 0x004b8530  Size: 0x1d4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 33934
 * Status: analysis listing
 */

004b8530 <_ZN6Player13attackPressedEv>:
  4b8530:	e92d4070 	push	{r4, r5, r6, lr}
  4b8534:	e5903000 	ldr	r3, [r0]
  4b8538:	e1a04000 	mov	r4, r0
  4b853c:	e1a0e00f 	mov	lr, pc
  4b8540:	e593f164 	ldr	pc, [r3, #356]
  4b8544:	ebfe4673 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  4b8548:	e3500000 	cmp	r0, #0	; 0x0
  4b854c:	1a000033 	bne	4b8620 <_ZN6Player13attackPressedEv+0xf0>
  4b8550:	e5943000 	ldr	r3, [r4]
  4b8554:	e1a00004 	mov	r0, r4
  4b8558:	e1a0e00f 	mov	lr, pc
  4b855c:	e593f164 	ldr	pc, [r3, #356]
  4b8560:	e1a01004 	mov	r1, r4
  4b8564:	ebfe48a6 	bl	44a804 <_ZN6Weapon10checkSoundEP9Character>
  4b8568:	e5d4397e 	ldrb	r3, [r4, #2430]
  4b856c:	e3530000 	cmp	r3, #0	; 0x0
  4b8570:	1a00002d 	bne	4b862c <_ZN6Player13attackPressedEv+0xfc>
  4b8574:	e1a00004 	mov	r0, r4
  4b8578:	e3a01000 	mov	r1, #0	; 0x0
  4b857c:	eb031ec8 	bl	5800a4 <_ZNK9Character8canMeleeEP11LevelObject>
  4b8580:	e3500000 	cmp	r0, #0	; 0x0
  4b8584:	0a00000c 	beq	4b85bc <_ZN6Player13attackPressedEv+0x8c>
  4b8588:	e5943000 	ldr	r3, [r4]
  4b858c:	e1a00004 	mov	r0, r4
  4b8590:	e1a0e00f 	mov	lr, pc
  4b8594:	e593f164 	ldr	pc, [r3, #356]
  4b8598:	ebfe4650 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  4b859c:	e3500000 	cmp	r0, #0	; 0x0
  4b85a0:	0a00003b 	beq	4b8694 <_ZN6Player13attackPressedEv+0x164>
  4b85a4:	e5d459b4 	ldrb	r5, [r4, #2484]
  4b85a8:	e3550000 	cmp	r5, #0	; 0x0
  4b85ac:	0a000029 	beq	4b8658 <_ZN6Player13attackPressedEv+0x128>
  4b85b0:	e1a00004 	mov	r0, r4
  4b85b4:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b85b8:	ea031575 	b	57db94 <_ZN9Character11meleeAttackEv>
  4b85bc:	e5943000 	ldr	r3, [r4]
  4b85c0:	e1a00004 	mov	r0, r4
  4b85c4:	e1a0e00f 	mov	lr, pc
  4b85c8:	e593f164 	ldr	pc, [r3, #356]
  4b85cc:	ebfe4643 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  4b85d0:	e3500000 	cmp	r0, #0	; 0x0
  4b85d4:	18bd8070 	popne	{r4, r5, r6, pc}
  4b85d8:	e5943000 	ldr	r3, [r4]
  4b85dc:	e1a00004 	mov	r0, r4
  4b85e0:	e1a0e00f 	mov	lr, pc
  4b85e4:	e593f164 	ldr	pc, [r3, #356]
  4b85e8:	e590309c 	ldr	r3, [r0, #156]
  4b85ec:	e3530000 	cmp	r3, #0	; 0x0
  4b85f0:	18bd8070 	popne	{r4, r5, r6, pc}
  4b85f4:	e5943000 	ldr	r3, [r4]
  4b85f8:	e1a00004 	mov	r0, r4
  4b85fc:	e1a0e00f 	mov	lr, pc
  4b8600:	e593f164 	ldr	pc, [r3, #356]
  4b8604:	e5941700 	ldr	r1, [r4, #1792]
  4b8608:	ebfe4462 	bl	449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  4b860c:	e3500000 	cmp	r0, #0	; 0x0
  4b8610:	18bd8070 	popne	{r4, r5, r6, pc}
  4b8614:	e1a00004 	mov	r0, r4
  4b8618:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b861c:	eaffefbc 	b	4b4514 <_ZN6Player22switchToBestSafeWeaponEv>
  4b8620:	e1a00004 	mov	r0, r4
  4b8624:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b8628:	ea000068 	b	4b87d0 <_ZN6Player14grenadePressedEv>
  4b862c:	e1a00004 	mov	r0, r4
  4b8630:	eb031f10 	bl	580278 <_ZN9Character13stopSprintingEv>
  4b8634:	ebfb492f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b8638:	e3a01001 	mov	r1, #1	; 0x1
  4b863c:	ebfda8c3 	bl	422950 <_ZN11CHudManager10hideSprintEb>
  4b8640:	e1a00004 	mov	r0, r4
  4b8644:	e3a01000 	mov	r1, #0	; 0x0
  4b8648:	eb031e95 	bl	5800a4 <_ZNK9Character8canMeleeEP11LevelObject>
  4b864c:	e3500000 	cmp	r0, #0	; 0x0
  4b8650:	0affffd9 	beq	4b85bc <_ZN6Player13attackPressedEv+0x8c>
  4b8654:	eaffffcb 	b	4b8588 <_ZN6Player13attackPressedEv+0x58>
  4b8658:	e1a00004 	mov	r0, r4
  4b865c:	eb031c00 	bl	57f664 <_ZN9Character19getAttackableTargetEv>
  4b8660:	e3500000 	cmp	r0, #0	; 0x0
  4b8664:	e5840964 	str	r0, [r4, #2404]
  4b8668:	0affffd0 	beq	4b85b0 <_ZN6Player13attackPressedEv+0x80>
  4b866c:	e1a01000 	mov	r1, r0
  4b8670:	e1a00004 	mov	r0, r4
  4b8674:	eb0318aa 	bl	57e924 <_ZN9Character12canSeeTargetEP11LevelObject>
  4b8678:	e3500000 	cmp	r0, #0	; 0x0
  4b867c:	0affffcb 	beq	4b85b0 <_ZN6Player13attackPressedEv+0x80>
  4b8680:	e1a02005 	mov	r2, r5
  4b8684:	e1a00004 	mov	r0, r4
  4b8688:	e5941964 	ldr	r1, [r4, #2404]
  4b868c:	ebffdd47 	bl	4afbb0 <_ZN6Player10lockTargetEP11LevelObjectb>
  4b8690:	eaffffc6 	b	4b85b0 <_ZN6Player13attackPressedEv+0x80>
  4b8694:	e5943000 	ldr	r3, [r4]
  4b8698:	e1a00004 	mov	r0, r4
  4b869c:	e1a0e00f 	mov	lr, pc
  4b86a0:	e593f164 	ldr	pc, [r3, #356]
  4b86a4:	e590309c 	ldr	r3, [r0, #156]
  4b86a8:	e3530000 	cmp	r3, #0	; 0x0
  4b86ac:	1affffbc 	bne	4b85a4 <_ZN6Player13attackPressedEv+0x74>
  4b86b0:	e5943000 	ldr	r3, [r4]
  4b86b4:	e1a00004 	mov	r0, r4
  4b86b8:	e1a0e00f 	mov	lr, pc
  4b86bc:	e593f164 	ldr	pc, [r3, #356]
  4b86c0:	e5941700 	ldr	r1, [r4, #1792]
  4b86c4:	ebfe4433 	bl	449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  4b86c8:	e3500000 	cmp	r0, #0	; 0x0
  4b86cc:	0a000006 	beq	4b86ec <_ZN6Player13attackPressedEv+0x1bc>
  4b86d0:	e5943000 	ldr	r3, [r4]
  4b86d4:	e1a00004 	mov	r0, r4
  4b86d8:	e1a0e00f 	mov	lr, pc
  4b86dc:	e593f164 	ldr	pc, [r3, #356]
  4b86e0:	e5941700 	ldr	r1, [r4, #1792]
  4b86e4:	ebfe449c 	bl	44995c <_ZN6Weapon6reloadEP11WeaponInfos>
  4b86e8:	eaffffad 	b	4b85a4 <_ZN6Player13attackPressedEv+0x74>
  4b86ec:	e5943000 	ldr	r3, [r4]
  4b86f0:	e1a00004 	mov	r0, r4
  4b86f4:	e3a01001 	mov	r1, #1	; 0x1
  4b86f8:	e1a0e00f 	mov	lr, pc
  4b86fc:	e593f120 	ldr	pc, [r3, #288]
  4b8700:	eaffffa7 	b	4b85a4 <_ZN6Player13attackPressedEv+0x74>
