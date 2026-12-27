/* _ZN9Character23reloadWeaponImmediatelyEv
 * Character::reloadWeaponImmediately()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1700
 * Address: 0x0057a554  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 1700
 * Status: analysis listing
 */

0057a554 <_ZN9Character23reloadWeaponImmediatelyEv>:
  57a554:	e92d4010 	push	{r4, lr}
  57a558:	e1a04000 	mov	r4, r0
  57a55c:	e24dd008 	sub	sp, sp, #8	; 0x8
  57a560:	e5903000 	ldr	r3, [r0]
  57a564:	e1a0e00f 	mov	lr, pc
  57a568:	e593f164 	ldr	pc, [r3, #356]
  57a56c:	e5941700 	ldr	r1, [r4, #1792]
  57a570:	ebfb3c88 	bl	449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  57a574:	e3500000 	cmp	r0, #0	; 0x0
  57a578:	1a000001 	bne	57a584 <_ZN9Character23reloadWeaponImmediatelyEv+0x30>
  57a57c:	e28dd008 	add	sp, sp, #8	; 0x8
  57a580:	e8bd8010 	pop	{r4, pc}
  57a584:	e5943000 	ldr	r3, [r4]
  57a588:	e1a00004 	mov	r0, r4
  57a58c:	e1a0e00f 	mov	lr, pc
  57a590:	e593f068 	ldr	pc, [r3, #104]
  57a594:	e3500000 	cmp	r0, #0	; 0x0
  57a598:	0a000034 	beq	57a670 <_ZN9Character23reloadWeaponImmediatelyEv+0x11c>
  57a59c:	e284006c 	add	r0, r4, #108	; 0x6c
  57a5a0:	e3a01090 	mov	r1, #144	; 0x90
  57a5a4:	ebfd4b75 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57a5a8:	e3500000 	cmp	r0, #0	; 0x0
  57a5ac:	1afffff2 	bne	57a57c <_ZN9Character23reloadWeaponImmediatelyEv+0x28>
  57a5b0:	e5943000 	ldr	r3, [r4]
  57a5b4:	e1a00004 	mov	r0, r4
  57a5b8:	e1a0e00f 	mov	lr, pc
  57a5bc:	e593f164 	ldr	pc, [r3, #356]
  57a5c0:	e3500000 	cmp	r0, #0	; 0x0
  57a5c4:	0a000016 	beq	57a624 <_ZN9Character23reloadWeaponImmediatelyEv+0xd0>
  57a5c8:	e5943000 	ldr	r3, [r4]
  57a5cc:	e1a00004 	mov	r0, r4
  57a5d0:	e1a0e00f 	mov	lr, pc
  57a5d4:	e593f164 	ldr	pc, [r3, #356]
  57a5d8:	ebfb3e4e 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  57a5dc:	e3500000 	cmp	r0, #0	; 0x0
  57a5e0:	0a00000f 	beq	57a624 <_ZN9Character23reloadWeaponImmediatelyEv+0xd0>
  57a5e4:	e5943000 	ldr	r3, [r4]
  57a5e8:	e1a00004 	mov	r0, r4
  57a5ec:	e1a0e00f 	mov	lr, pc
  57a5f0:	e593f164 	ldr	pc, [r3, #356]
  57a5f4:	e5941700 	ldr	r1, [r4, #1792]
  57a5f8:	ebfb3cd7 	bl	44995c <_ZN6Weapon6reloadEP11WeaponInfos>
  57a5fc:	e5943000 	ldr	r3, [r4]
  57a600:	e1a00004 	mov	r0, r4
  57a604:	e1a0e00f 	mov	lr, pc
  57a608:	e593f164 	ldr	pc, [r3, #356]
  57a60c:	e5941700 	ldr	r1, [r4, #1792]
  57a610:	ebfb3d17 	bl	449a74 <_ZN6Weapon16reloadProjectileEP11WeaponInfos>
  57a614:	e1a00004 	mov	r0, r4
  57a618:	e28dd008 	add	sp, sp, #8	; 0x8
  57a61c:	e8bd4010 	pop	{r4, lr}
  57a620:	ea0062f9 	b	59320c <_ZN9Character14setAimingTimerEv>
  57a624:	ebfca50c 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57a628:	e2841070 	add	r1, r4, #112	; 0x70
  57a62c:	e3a02090 	mov	r2, #144	; 0x90
  57a630:	eb01b207 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57a634:	e3500000 	cmp	r0, #0	; 0x0
  57a638:	daffffcf 	ble	57a57c <_ZN9Character23reloadWeaponImmediatelyEv+0x28>
  57a63c:	e3a0c000 	mov	ip, #0	; 0x0
  57a640:	e59fe060 	ldr	lr, [pc, #96]	; 57a6a8 <_ZN9Character23reloadWeaponImmediatelyEv+0x154>
  57a644:	e3a00001 	mov	r0, #1	; 0x1
  57a648:	e1a0300c 	mov	r3, ip
  57a64c:	e5c40555 	strb	r0, [r4, #1365]
  57a650:	e3a01090 	mov	r1, #144	; 0x90
  57a654:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57a658:	e1a00004 	mov	r0, r4
  57a65c:	e79fe00e 	ldr	lr, [pc, lr]
  57a660:	e58dc004 	str	ip, [sp, #4]
  57a664:	e58de000 	str	lr, [sp]
  57a668:	ebfff304 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57a66c:	ea000005 	b	57a688 <_ZN9Character23reloadWeaponImmediatelyEv+0x134>
  57a670:	e5943000 	ldr	r3, [r4]
  57a674:	e1a00004 	mov	r0, r4
  57a678:	e1a0e00f 	mov	lr, pc
  57a67c:	e593f164 	ldr	pc, [r3, #356]
  57a680:	e5941700 	ldr	r1, [r4, #1792]
  57a684:	ebfb3cb4 	bl	44995c <_ZN6Weapon6reloadEP11WeaponInfos>
  57a688:	e5943000 	ldr	r3, [r4]
  57a68c:	e1a00004 	mov	r0, r4
  57a690:	e1a0e00f 	mov	lr, pc
  57a694:	e593f164 	ldr	pc, [r3, #356]
  57a698:	e1a01004 	mov	r1, r4
  57a69c:	e28dd008 	add	sp, sp, #8	; 0x8
  57a6a0:	e8bd4010 	pop	{r4, lr}
  57a6a4:	eafb3270 	b	44706c <_ZN6Weapon15playReloadSoundEP9Character>
  57a6a8:	0090d188 	.word	0x0090d188
