/* _ZN13WeaponManager12unlockWeaponEiR11WeaponInfos
 * WeaponManager::unlockWeapon(int, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1239
 * Address: 0x0044b5a0  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 1239
 * Status: analysis listing
 */

0044b5a0 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos>:
  44b5a0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  44b5a4:	e1a06002 	mov	r6, r2
  44b5a8:	e1a07001 	mov	r7, r1
  44b5ac:	e1a08000 	mov	r8, r0
  44b5b0:	eb0002ac 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b5b4:	e1a04000 	mov	r4, r0
  44b5b8:	ebfff9d9 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  44b5bc:	e280302c 	add	r3, r0, #44	; 0x2c
  44b5c0:	e1a00004 	mov	r0, r4
  44b5c4:	e7965103 	ldr	r5, [r6, r3, lsl #2]
  44b5c8:	ebfffa01 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  44b5cc:	e250a000 	subs	sl, r0, #0	; 0x0
  44b5d0:	1a00000d 	bne	44b60c <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos+0x6c>
  44b5d4:	e3550000 	cmp	r5, #0	; 0x0
  44b5d8:	0a000004 	beq	44b5f0 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos+0x50>
  44b5dc:	e1a00005 	mov	r0, r5
  44b5e0:	ebfff9cd 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44b5e4:	e1500007 	cmp	r0, r7
  44b5e8:	e1a05000 	mov	r5, r0
  44b5ec:	0a00002a 	beq	44b69c <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos+0xfc>
  44b5f0:	e1a00004 	mov	r0, r4
  44b5f4:	ebfff9ef 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44b5f8:	e3500000 	cmp	r0, #0	; 0x0
  44b5fc:	01a05007 	moveq	r5, r7
  44b600:	1a000020 	bne	44b688 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos+0xe8>
  44b604:	e1a00005 	mov	r0, r5
  44b608:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  44b60c:	e1a02006 	mov	r2, r6
  44b610:	e5941150 	ldr	r1, [r4, #336]
  44b614:	e1a00008 	mov	r0, r8
  44b618:	eb000292 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b61c:	e1a06000 	mov	r6, r0
  44b620:	ebfff9bd 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44b624:	e1a05000 	mov	r5, r0
  44b628:	e1a00006 	mov	r0, r6
  44b62c:	ebfff9e1 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44b630:	e3500000 	cmp	r0, #0	; 0x0
  44b634:	1a000033 	bne	44b708 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos+0x168>
  44b638:	e59f20d4 	ldr	r2, [pc, #212]	; 44b714 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos+0x174>
  44b63c:	e3073aec 	movw	r3, #31468	; 0x7aec
  44b640:	e3403001 	movt	r3, #1	; 0x1
  44b644:	e5941050 	ldr	r1, [r4, #80]
  44b648:	e79f2002 	ldr	r2, [pc, r2]
  44b64c:	e1a00008 	mov	r0, r8
  44b650:	e5922000 	ldr	r2, [r2]
  44b654:	e7926003 	ldr	r6, [r2, r3]
  44b658:	eb000799 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b65c:	e3a02000 	mov	r2, #0	; 0x0
  44b660:	e1a01000 	mov	r1, r0
  44b664:	e1a00006 	mov	r0, r6
  44b668:	ebfe7697 	bl	3e90cc <_ZN15ShopItemManager14IsLockedByNameEiP6Player>
  44b66c:	e3500000 	cmp	r0, #0	; 0x0
  44b670:	1affffe3 	bne	44b604 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos+0x64>
  44b674:	e1a00004 	mov	r0, r4
  44b678:	ebfffa5c 	bl	449ff0 <_ZN6Weapon6unlockEv>
  44b67c:	e1a00004 	mov	r0, r4
  44b680:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  44b684:	eafff9a4 	b	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44b688:	e1a00004 	mov	r0, r4
  44b68c:	e1a05007 	mov	r5, r7
  44b690:	ebfffa56 	bl	449ff0 <_ZN6Weapon6unlockEv>
  44b694:	e1a00005 	mov	r0, r5
  44b698:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  44b69c:	e1a00004 	mov	r0, r4
  44b6a0:	ebfff9d4 	bl	449df8 <_ZNK6Weapon12isDoubleBaseEv>
  44b6a4:	e3500000 	cmp	r0, #0	; 0x0
  44b6a8:	0affffd0 	beq	44b5f0 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos+0x50>
  44b6ac:	e59f2064 	ldr	r2, [pc, #100]	; 44b718 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos+0x178>
  44b6b0:	e3073aec 	movw	r3, #31468	; 0x7aec
  44b6b4:	e3403001 	movt	r3, #1	; 0x1
  44b6b8:	e1a00004 	mov	r0, r4
  44b6bc:	e79f2002 	ldr	r2, [pc, r2]
  44b6c0:	e5922000 	ldr	r2, [r2]
  44b6c4:	e7927003 	ldr	r7, [r2, r3]
  44b6c8:	ebfff9d5 	bl	449e24 <_ZNK6Weapon9getDoubleEv>
  44b6cc:	e1a02006 	mov	r2, r6
  44b6d0:	e1a01000 	mov	r1, r0
  44b6d4:	e1a00008 	mov	r0, r8
  44b6d8:	eb000262 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b6dc:	e1a04000 	mov	r4, r0
  44b6e0:	e1a00008 	mov	r0, r8
  44b6e4:	e5941050 	ldr	r1, [r4, #80]
  44b6e8:	eb000775 	bl	44d4c4 <_ZN13WeaponManager23getStringIdFromMetatypeEi>
  44b6ec:	e1a0200a 	mov	r2, sl
  44b6f0:	e1a01000 	mov	r1, r0
  44b6f4:	e1a00007 	mov	r0, r7
  44b6f8:	ebfe7673 	bl	3e90cc <_ZN15ShopItemManager14IsLockedByNameEiP6Player>
  44b6fc:	e3500000 	cmp	r0, #0	; 0x0
  44b700:	1affffbf 	bne	44b604 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos+0x64>
  44b704:	eaffffda 	b	44b674 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos+0xd4>
  44b708:	e1a00006 	mov	r0, r6
  44b70c:	ebfffa37 	bl	449ff0 <_ZN6Weapon6unlockEv>
  44b710:	eaffffc8 	b	44b638 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfos+0x98>
  44b714:	00a3e63c 	.word	0x00a3e63c
  44b718:	00a3e5c8 	.word	0x00a3e5c8
