/* _ZN6Weapon24getTargetPointedByWeaponEP9Character
 * Weapon::getTargetPointedByWeapon(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2957
 * Address: 0x004475a8  Size: 0x190
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2957
 * Status: analysis listing
 */

004475a8 <_ZN6Weapon24getTargetPointedByWeaponEP9Character>:
  4475a8:	e92d4030 	push	{r4, r5, lr}
  4475ac:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4475b0:	e24dd064 	sub	sp, sp, #100	; 0x64
  4475b4:	e1a05001 	mov	r5, r1
  4475b8:	e1a04000 	mov	r4, r0
  4475bc:	eb02e7f8 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4475c0:	eb02eac4 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  4475c4:	edd07a00 	flds	s15, [r0]
  4475c8:	edcd7a14 	fsts	s15, [sp, #80]
  4475cc:	edd07a01 	flds	s15, [r0, #4]
  4475d0:	edcd7a15 	fsts	s15, [sp, #84]
  4475d4:	edd07a02 	flds	s15, [r0, #8]
  4475d8:	edcd7a16 	fsts	s15, [sp, #88]
  4475dc:	eb02e7f0 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4475e0:	e1a01000 	mov	r1, r0
  4475e4:	e28d0044 	add	r0, sp, #68	; 0x44
  4475e8:	eb02eada 	bl	502158 <_ZNK13CameraManager9getLookAtEv>
  4475ec:	eddd7a15 	flds	s15, [sp, #84]
  4475f0:	ed9d9a12 	flds	s18, [sp, #72]
  4475f4:	ee399a67 	fsubs	s18, s18, s15
  4475f8:	ed9d7a14 	flds	s14, [sp, #80]
  4475fc:	eddd8a11 	flds	s17, [sp, #68]
  447600:	ed9d8a13 	flds	s16, [sp, #76]
  447604:	ee697a09 	fmuls	s15, s18, s18
  447608:	ee788ac7 	fsubs	s17, s17, s14
  44760c:	ed9d7a16 	flds	s14, [sp, #88]
  447610:	ee487aa8 	fmacs	s15, s17, s17
  447614:	ee388a47 	fsubs	s16, s16, s14
  447618:	ee487a08 	fmacs	s15, s16, s16
  44761c:	eef57a40 	fcmpzs	s15
  447620:	eef1fa10 	fmstat
  447624:	1a00002d 	bne	4476e0 <_ZN6Weapon24getTargetPointedByWeaponEP9Character+0x138>
  447628:	e1a00004 	mov	r0, r4
  44762c:	eddf7a40 	flds	s15, [pc, #256]
  447630:	e3a04000 	mov	r4, #0	; 0x0
  447634:	edcd7a0d 	fsts	s15, [sp, #52]
  447638:	edcd7a0e 	fsts	s15, [sp, #56]
  44763c:	edcd7a0f 	fsts	s15, [sp, #60]
  447640:	edcd7a10 	fsts	s15, [sp, #64]
  447644:	edcd7a0b 	fsts	s15, [sp, #44]
  447648:	edcd7a0c 	fsts	s15, [sp, #48]
  44764c:	e58d405c 	str	r4, [sp, #92]
  447650:	eb0009bd 	bl	449d4c <_ZNK6Weapon8getRangeEv>
  447654:	e1a03004 	mov	r3, r4
  447658:	e28d1050 	add	r1, sp, #80	; 0x50
  44765c:	e28d2020 	add	r2, sp, #32	; 0x20
  447660:	e3a0c001 	mov	ip, #1	; 0x1
  447664:	e28de038 	add	lr, sp, #56	; 0x38
  447668:	e58d4004 	str	r4, [sp, #4]
  44766c:	e58de00c 	str	lr, [sp, #12]
  447670:	e28de02c 	add	lr, sp, #44	; 0x2c
  447674:	e58d4018 	str	r4, [sp, #24]
  447678:	e58de010 	str	lr, [sp, #16]
  44767c:	e28de05c 	add	lr, sp, #92	; 0x5c
  447680:	e58dc008 	str	ip, [sp, #8]
  447684:	e58de014 	str	lr, [sp, #20]
  447688:	e58dc000 	str	ip, [sp]
  44768c:	ee070a10 	fmsr	s14, r0
  447690:	eef87ac7 	fsitos	s15, s14
  447694:	e1a00005 	mov	r0, r5
  447698:	ee676a88 	fmuls	s13, s15, s16
  44769c:	ee277aa8 	fmuls	s14, s15, s17
  4476a0:	edcd6a0a 	fsts	s13, [sp, #40]
  4476a4:	ee697a27 	fmuls	s15, s18, s15
  4476a8:	ed8d7a08 	fsts	s14, [sp, #32]
  4476ac:	edcd7a09 	fsts	s15, [sp, #36]
  4476b0:	ebfe14c7 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  4476b4:	e59d305c 	ldr	r3, [sp, #92]
  4476b8:	e1530004 	cmp	r3, r4
  4476bc:	0a000011 	beq	447708 <_ZN6Weapon24getTargetPointedByWeaponEP9Character+0x160>
  4476c0:	e5933020 	ldr	r3, [r3, #32]
  4476c4:	e59330a4 	ldr	r3, [r3, #164]
  4476c8:	e1530004 	cmp	r3, r4
  4476cc:	15930000 	ldrne	r0, [r3]
  4476d0:	0a00000c 	beq	447708 <_ZN6Weapon24getTargetPointedByWeaponEP9Character+0x160>
  4476d4:	e28dd064 	add	sp, sp, #100	; 0x64
  4476d8:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4476dc:	e8bd8030 	pop	{r4, r5, pc}
  4476e0:	eeb17ae7 	fsqrts	s14, s15
  4476e4:	eeb47a47 	fcmps	s14, s14
  4476e8:	eef1fa10 	fmstat
  4476ec:	1a000007 	bne	447710 <_ZN6Weapon24getTargetPointedByWeaponEP9Character+0x168>
  4476f0:	eef77a00 	fconsts	s15, #112
  4476f4:	eec77a87 	fdivs	s15, s15, s14
  4476f8:	ee288a27 	fmuls	s16, s16, s15
  4476fc:	ee688aa7 	fmuls	s17, s17, s15
  447700:	ee299a27 	fmuls	s18, s18, s15
  447704:	eaffffc7 	b	447628 <_ZN6Weapon24getTargetPointedByWeaponEP9Character+0x80>
  447708:	e3a00000 	mov	r0, #0	; 0x0
  44770c:	eafffff0 	b	4476d4 <_ZN6Weapon24getTargetPointedByWeaponEP9Character+0x12c>
  447710:	ee170a90 	fmrs	r0, s15
  447714:	ebfca443 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  447718:	eef77a00 	fconsts	s15, #112
  44771c:	ee070a10 	fmsr	s14, r0
  447720:	eec77a87 	fdivs	s15, s15, s14
  447724:	ee288a27 	fmuls	s16, s16, s15
  447728:	ee688aa7 	fmuls	s17, s17, s15
  44772c:	ee299a27 	fmuls	s18, s18, s15
  447730:	eaffffbc 	b	447628 <_ZN6Weapon24getTargetPointedByWeaponEP9Character+0x80>
  447734:	00000000 	.word	0x00000000
