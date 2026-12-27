/* _ZN9Character12reloadWeaponEv
 * Character::reloadWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3126
 * Address: 0x0057a290  Size: 0x2c4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 3126
 * Status: analysis listing
 */

0057a290 <_ZN9Character12reloadWeaponEv>:
  57a290:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  57a294:	e1a05000 	mov	r5, r0
  57a298:	e24dd034 	sub	sp, sp, #52	; 0x34
  57a29c:	e1a04000 	mov	r4, r0
  57a2a0:	e495306c 	ldr	r3, [r5], #108
  57a2a4:	e1a0e00f 	mov	lr, pc
  57a2a8:	e593f068 	ldr	pc, [r3, #104]
  57a2ac:	e3a01090 	mov	r1, #144	; 0x90
  57a2b0:	e1a00005 	mov	r0, r5
  57a2b4:	ebfd4c31 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57a2b8:	e3500000 	cmp	r0, #0	; 0x0
  57a2bc:	0a000001 	beq	57a2c8 <_ZN9Character12reloadWeaponEv+0x38>
  57a2c0:	e28dd034 	add	sp, sp, #52	; 0x34
  57a2c4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  57a2c8:	e1a00005 	mov	r0, r5
  57a2cc:	e3a01096 	mov	r1, #150	; 0x96
  57a2d0:	ebfd4c4f 	bl	4cd414 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>
  57a2d4:	e3500000 	cmp	r0, #0	; 0x0
  57a2d8:	1afffff8 	bne	57a2c0 <_ZN9Character12reloadWeaponEv+0x30>
  57a2dc:	e1a00005 	mov	r0, r5
  57a2e0:	e3a010a9 	mov	r1, #169	; 0xa9
  57a2e4:	ebfd4c4a 	bl	4cd414 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>
  57a2e8:	e3500000 	cmp	r0, #0	; 0x0
  57a2ec:	1afffff3 	bne	57a2c0 <_ZN9Character12reloadWeaponEv+0x30>
  57a2f0:	e1a00004 	mov	r0, r4
  57a2f4:	ebffbd62 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  57a2f8:	e3500000 	cmp	r0, #0	; 0x0
  57a2fc:	1affffef 	bne	57a2c0 <_ZN9Character12reloadWeaponEv+0x30>
  57a300:	e5943884 	ldr	r3, [r4, #2180]
  57a304:	e3530000 	cmp	r3, #0	; 0x0
  57a308:	0a000007 	beq	57a32c <_ZN9Character12reloadWeaponEv+0x9c>
  57a30c:	e30038b8 	movw	r3, #2232	; 0x8b8
  57a310:	e3a00c01 	mov	r0, #256	; 0x100
  57a314:	e3a01000 	mov	r1, #0	; 0x0
  57a318:	e18460d3 	ldrd	r6, [r4, r3]
  57a31c:	e0062000 	and	r2, r6, r0
  57a320:	e0073001 	and	r3, r7, r1
  57a324:	e3520c01 	cmp	r2, #256	; 0x100
  57a328:	0a00003f 	beq	57a42c <_ZN9Character12reloadWeaponEv+0x19c>
  57a32c:	e5943000 	ldr	r3, [r4]
  57a330:	e1a00004 	mov	r0, r4
  57a334:	e1a0e00f 	mov	lr, pc
  57a338:	e593f144 	ldr	pc, [r3, #324]
  57a33c:	e3500000 	cmp	r0, #0	; 0x0
  57a340:	1a000026 	bne	57a3e0 <_ZN9Character12reloadWeaponEv+0x150>
  57a344:	e5943000 	ldr	r3, [r4]
  57a348:	e1a00004 	mov	r0, r4
  57a34c:	e1a0e00f 	mov	lr, pc
  57a350:	e593f144 	ldr	pc, [r3, #324]
  57a354:	e3500000 	cmp	r0, #0	; 0x0
  57a358:	1a000002 	bne	57a368 <_ZN9Character12reloadWeaponEv+0xd8>
  57a35c:	e5d434a6 	ldrb	r3, [r4, #1190]
  57a360:	e3530000 	cmp	r3, #0	; 0x0
  57a364:	0affffd5 	beq	57a2c0 <_ZN9Character12reloadWeaponEv+0x30>
  57a368:	e5943000 	ldr	r3, [r4]
  57a36c:	e1a00004 	mov	r0, r4
  57a370:	e1a0e00f 	mov	lr, pc
  57a374:	e593f184 	ldr	pc, [r3, #388]
  57a378:	e2505000 	subs	r5, r0, #0	; 0x0
  57a37c:	1a00004b 	bne	57a4b0 <_ZN9Character12reloadWeaponEv+0x220>
  57a380:	ebfca5b5 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57a384:	e2841070 	add	r1, r4, #112	; 0x70
  57a388:	e3a02090 	mov	r2, #144	; 0x90
  57a38c:	eb01b2b0 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57a390:	e3500000 	cmp	r0, #0	; 0x0
  57a394:	daffffc9 	ble	57a2c0 <_ZN9Character12reloadWeaponEv+0x30>
  57a398:	e59fc1ac 	ldr	ip, [pc, #428]	; 57a54c <_ZN9Character12reloadWeaponEv+0x2bc>
  57a39c:	e1a03005 	mov	r3, r5
  57a3a0:	e5942a38 	ldr	r2, [r4, #2616]
  57a3a4:	e3a01001 	mov	r1, #1	; 0x1
  57a3a8:	e1a00004 	mov	r0, r4
  57a3ac:	e5c41555 	strb	r1, [r4, #1365]
  57a3b0:	e3a01090 	mov	r1, #144	; 0x90
  57a3b4:	e79fc00c 	ldr	ip, [pc, ip]
  57a3b8:	e58d5004 	str	r5, [sp, #4]
  57a3bc:	e58dc000 	str	ip, [sp]
  57a3c0:	ebfff3ae 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57a3c4:	e5943000 	ldr	r3, [r4]
  57a3c8:	e1a00004 	mov	r0, r4
  57a3cc:	e1a0e00f 	mov	lr, pc
  57a3d0:	e593f164 	ldr	pc, [r3, #356]
  57a3d4:	e1a01004 	mov	r1, r4
  57a3d8:	ebfb3323 	bl	44706c <_ZN6Weapon15playReloadSoundEP9Character>
  57a3dc:	eaffffb7 	b	57a2c0 <_ZN9Character12reloadWeaponEv+0x30>
  57a3e0:	e1a00004 	mov	r0, r4
  57a3e4:	ebffc851 	bl	56c530 <_ZNK9Character13isBehindCoverEv>
  57a3e8:	e3500000 	cmp	r0, #0	; 0x0
  57a3ec:	1affffd4 	bne	57a344 <_ZN9Character12reloadWeaponEv+0xb4>
  57a3f0:	e5d4347e 	ldrb	r3, [r4, #1150]
  57a3f4:	e3530000 	cmp	r3, #0	; 0x0
  57a3f8:	1affffd1 	bne	57a344 <_ZN9Character12reloadWeaponEv+0xb4>
  57a3fc:	e5943000 	ldr	r3, [r4]
  57a400:	e1a00004 	mov	r0, r4
  57a404:	e1a0e00f 	mov	lr, pc
  57a408:	e593f164 	ldr	pc, [r3, #356]
  57a40c:	ebfb3ed9 	bl	449f78 <_ZNK6Weapon13hasSpecialHUDEv>
  57a410:	e3500000 	cmp	r0, #0	; 0x0
  57a414:	0affffa9 	beq	57a2c0 <_ZN9Character12reloadWeaponEv+0x30>
  57a418:	e1a00004 	mov	r0, r4
  57a41c:	ebffc238 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57a420:	e3500000 	cmp	r0, #0	; 0x0
  57a424:	0affffa5 	beq	57a2c0 <_ZN9Character12reloadWeaponEv+0x30>
  57a428:	eaffffc5 	b	57a344 <_ZN9Character12reloadWeaponEv+0xb4>
  57a42c:	e3530000 	cmp	r3, #0	; 0x0
  57a430:	1affffbd 	bne	57a32c <_ZN9Character12reloadWeaponEv+0x9c>
  57a434:	e5943000 	ldr	r3, [r4]
  57a438:	e1a00004 	mov	r0, r4
  57a43c:	e1a0e00f 	mov	lr, pc
  57a440:	e593f164 	ldr	pc, [r3, #356]
  57a444:	e3500000 	cmp	r0, #0	; 0x0
  57a448:	0affffb7 	beq	57a32c <_ZN9Character12reloadWeaponEv+0x9c>
  57a44c:	e59459d4 	ldr	r5, [r4, #2516]
  57a450:	e3550000 	cmp	r5, #0	; 0x0
  57a454:	1a000002 	bne	57a464 <_ZN9Character12reloadWeaponEv+0x1d4>
  57a458:	e1a00004 	mov	r0, r4
  57a45c:	eb00637a 	bl	59324c <_ZN9Character17setReloadingTimerEv>
  57a460:	eaffffb1 	b	57a32c <_ZN9Character12reloadWeaponEv+0x9c>
  57a464:	ebf841c5 	bl	38ab80 <_ZN11Application7getTimeEv>
  57a468:	e5943000 	ldr	r3, [r4]
  57a46c:	e1a06000 	mov	r6, r0
  57a470:	e1a00004 	mov	r0, r4
  57a474:	e1a0e00f 	mov	lr, pc
  57a478:	e593f164 	ldr	pc, [r3, #356]
  57a47c:	e59030f8 	ldr	r3, [r0, #248]
  57a480:	e0866003 	add	r6, r6, r3
  57a484:	e1560005 	cmp	r6, r5
  57a488:	2affffa7 	bcs	57a32c <_ZN9Character12reloadWeaponEv+0x9c>
  57a48c:	e3a03000 	mov	r3, #0	; 0x0
  57a490:	e1a00004 	mov	r0, r4
  57a494:	e58439d4 	str	r3, [r4, #2516]
  57a498:	e5943000 	ldr	r3, [r4]
  57a49c:	e1a0e00f 	mov	lr, pc
  57a4a0:	e593f164 	ldr	pc, [r3, #356]
  57a4a4:	e5941700 	ldr	r1, [r4, #1792]
  57a4a8:	ebfb3d2b 	bl	44995c <_ZN6Weapon6reloadEP11WeaponInfos>
  57a4ac:	eaffff83 	b	57a2c0 <_ZN9Character12reloadWeaponEv+0x30>
  57a4b0:	e28d7024 	add	r7, sp, #36	; 0x24
  57a4b4:	e1a01004 	mov	r1, r4
  57a4b8:	e5943000 	ldr	r3, [r4]
  57a4bc:	e3a05001 	mov	r5, #1	; 0x1
  57a4c0:	e1a00007 	mov	r0, r7
  57a4c4:	e5c45a08 	strb	r5, [r4, #2568]
  57a4c8:	e1a0e00f 	mov	lr, pc
  57a4cc:	e593f06c 	ldr	pc, [r3, #108]
  57a4d0:	e28d6018 	add	r6, sp, #24	; 0x18
  57a4d4:	ebfe1c32 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  57a4d8:	e590301c 	ldr	r3, [r0, #28]
  57a4dc:	e1a00006 	mov	r0, r6
  57a4e0:	e1a01003 	mov	r1, r3
  57a4e4:	e5933000 	ldr	r3, [r3]
  57a4e8:	e1a0e00f 	mov	lr, pc
  57a4ec:	e593f024 	ldr	pc, [r3, #36]
  57a4f0:	e1a01007 	mov	r1, r7
  57a4f4:	e1a02006 	mov	r2, r6
  57a4f8:	e28d000c 	add	r0, sp, #12	; 0xc
  57a4fc:	ebf9e8a5 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  57a500:	ed9d7a04 	flds	s14, [sp, #16]
  57a504:	eddd7a05 	flds	s15, [sp, #20]
  57a508:	eddd6a03 	flds	s13, [sp, #12]
  57a50c:	ee160a90 	fmrs	r0, s13
  57a510:	e58409f4 	str	r0, [r4, #2548]
  57a514:	ee170a90 	fmrs	r0, s15
  57a518:	e58409fc 	str	r0, [r4, #2556]
  57a51c:	e59f002c 	ldr	r0, [pc, #44]	; 57a550 <_ZN9Character12reloadWeaponEv+0x2c0>
  57a520:	ee172a10 	fmrs	r2, s14
  57a524:	e3073af4 	movw	r3, #31476	; 0x7af4
  57a528:	e58429f8 	str	r2, [r4, #2552]
  57a52c:	e79f0000 	ldr	r0, [pc, r0]
  57a530:	e3403001 	movt	r3, #1	; 0x1
  57a534:	e1a01005 	mov	r1, r5
  57a538:	e3a02000 	mov	r2, #0	; 0x0
  57a53c:	e5900000 	ldr	r0, [r0]
  57a540:	e7900003 	ldr	r0, [r0, r3]
  57a544:	ebfb0f66 	bl	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  57a548:	eaffff5c 	b	57a2c0 <_ZN9Character12reloadWeaponEv+0x30>
  57a54c:	0090d430 	.word	0x0090d430
  57a550:	0090f758 	.word	0x0090f758
