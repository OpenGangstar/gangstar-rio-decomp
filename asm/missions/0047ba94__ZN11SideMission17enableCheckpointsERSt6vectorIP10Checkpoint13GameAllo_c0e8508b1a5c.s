/* _ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE
 * SideMission::enableCheckpoints(std::vector<Checkpoint*, GameAllocator<Checkpoint*> >&, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8084
 * Address: 0x0047ba94  Size: 0x298
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8084
 * Status: analysis listing
 */

0047ba94 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE>:
  47ba94:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  47ba98:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  47ba9c:	e1a04000 	mov	r4, r0
  47baa0:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  47baa4:	e1a08001 	mov	r8, r1
  47baa8:	e5943000 	ldr	r3, [r4]
  47baac:	e28d002c 	add	r0, sp, #44	; 0x2c
  47bab0:	e59f725c 	ldr	r7, [pc, #604]	; 47bd14 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x280>
  47bab4:	e5933000 	ldr	r3, [r3]
  47bab8:	e08f7007 	add	r7, pc, r7
  47babc:	e1a01003 	mov	r1, r3
  47bac0:	e5933000 	ldr	r3, [r3]
  47bac4:	e1a0e00f 	mov	lr, pc
  47bac8:	e593f06c 	ldr	pc, [r3, #108]
  47bacc:	e59f2244 	ldr	r2, [pc, #580]	; 47bd18 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x284>
  47bad0:	e5943000 	ldr	r3, [r4]
  47bad4:	ed989a00 	flds	s18, [r8]
  47bad8:	ed988a01 	flds	s16, [r8, #4]
  47badc:	ed98aa02 	flds	s20, [r8, #8]
  47bae0:	e7975002 	ldr	r5, [r7, r2]
  47bae4:	eddd9a0b 	flds	s19, [sp, #44]
  47bae8:	e5931000 	ldr	r1, [r3]
  47baec:	eddd8a0c 	flds	s17, [sp, #48]
  47baf0:	e1a00005 	mov	r0, r5
  47baf4:	edddaa0d 	flds	s21, [sp, #52]
  47baf8:	eb058d24 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  47bafc:	e5943000 	ldr	r3, [r4]
  47bb00:	e3a01001 	mov	r1, #1	; 0x1
  47bb04:	e1a02001 	mov	r2, r1
  47bb08:	e5930000 	ldr	r0, [r3]
  47bb0c:	ebfe927d 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47bb10:	ebfc53bd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47bb14:	e5943000 	ldr	r3, [r4]
  47bb18:	e5931000 	ldr	r1, [r3]
  47bb1c:	ebff6778 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  47bb20:	e5943000 	ldr	r3, [r4]
  47bb24:	e5942004 	ldr	r2, [r4, #4]
  47bb28:	e0632002 	rsb	r2, r3, r2
  47bb2c:	e1b02142 	asrs	r2, r2, #2
  47bb30:	058d2014 	streq	r2, [sp, #20]
  47bb34:	0a00005f 	beq	47bcb8 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x224>
  47bb38:	ee388a68 	fsubs	s16, s16, s17
  47bb3c:	e59f21d8 	ldr	r2, [pc, #472]	; 47bd1c <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x288>
  47bb40:	e3a06000 	mov	r6, #0	; 0x0
  47bb44:	e59fb1d4 	ldr	fp, [pc, #468]	; 47bd20 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x28c>
  47bb48:	e59fa1d4 	ldr	sl, [pc, #468]	; 47bd24 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x290>
  47bb4c:	e58d2018 	str	r2, [sp, #24]
  47bb50:	e59f21d0 	ldr	r2, [pc, #464]	; 47bd28 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x294>
  47bb54:	e58d5010 	str	r5, [sp, #16]
  47bb58:	e1a05006 	mov	r5, r6
  47bb5c:	e58d6014 	str	r6, [sp, #20]
  47bb60:	e58d201c 	str	r2, [sp, #28]
  47bb64:	e28d2020 	add	r2, sp, #32	; 0x20
  47bb68:	e58d200c 	str	r2, [sp, #12]
  47bb6c:	ee288a08 	fmuls	s16, s16, s16
  47bb70:	ee399a69 	fsubs	s18, s18, s19
  47bb74:	ee098a09 	fmacs	s16, s18, s18
  47bb78:	ee3aaa6a 	fsubs	s20, s20, s21
  47bb7c:	ee0a8a0a 	fmacs	s16, s20, s20
  47bb80:	e7931106 	ldr	r1, [r3, r6, lsl #2]
  47bb84:	e1a09106 	lsl	r9, r6, #2
  47bb88:	e59d0010 	ldr	r0, [sp, #16]
  47bb8c:	eb058cff 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  47bb90:	e5943000 	ldr	r3, [r4]
  47bb94:	e3a01001 	mov	r1, #1	; 0x1
  47bb98:	e1a02001 	mov	r2, r1
  47bb9c:	e7930106 	ldr	r0, [r3, r6, lsl #2]
  47bba0:	ebfe9258 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47bba4:	e797600b 	ldr	r6, [r7, fp]
  47bba8:	e5963000 	ldr	r3, [r6]
  47bbac:	e3130001 	tst	r3, #1	; 0x1
  47bbb0:	0a000045 	beq	47bccc <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x238>
  47bbb4:	e797100a 	ldr	r1, [r7, sl]
  47bbb8:	e5942000 	ldr	r2, [r4]
  47bbbc:	e5b130fc 	ldr	r3, [r1, #252]!
  47bbc0:	e7926009 	ldr	r6, [r2, r9]
  47bbc4:	e1530001 	cmp	r3, r1
  47bbc8:	0a000005 	beq	47bbe4 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x150>
  47bbcc:	e5932008 	ldr	r2, [r3, #8]
  47bbd0:	e1560002 	cmp	r6, r2
  47bbd4:	0a00001b 	beq	47bc48 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x1b4>
  47bbd8:	e5933000 	ldr	r3, [r3]
  47bbdc:	e1530001 	cmp	r3, r1
  47bbe0:	1afffff9 	bne	47bbcc <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x138>
  47bbe4:	e1a00006 	mov	r0, r6
  47bbe8:	ebfd3c2f 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  47bbec:	e797300a 	ldr	r3, [r7, sl]
  47bbf0:	e59330ec 	ldr	r3, [r3, #236]
  47bbf4:	e58d3004 	str	r3, [sp, #4]
  47bbf8:	e58d0008 	str	r0, [sp, #8]
  47bbfc:	e3a00018 	mov	r0, #24	; 0x18
  47bc00:	ebfc41d8 	bl	38c368 <_Z11CustomAllocj>
  47bc04:	e3700008 	cmn	r0, #8	; 0x8
  47bc08:	0a000006 	beq	47bc28 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x194>
  47bc0c:	e59d2004 	ldr	r2, [sp, #4]
  47bc10:	e5802010 	str	r2, [r0, #16]
  47bc14:	e3a02000 	mov	r2, #0	; 0x0
  47bc18:	e59d3008 	ldr	r3, [sp, #8]
  47bc1c:	e5806008 	str	r6, [r0, #8]
  47bc20:	e5802014 	str	r2, [r0, #20]
  47bc24:	e580300c 	str	r3, [r0, #12]
  47bc28:	e797600a 	ldr	r6, [r7, sl]
  47bc2c:	e28610fc 	add	r1, r6, #252	; 0xfc
  47bc30:	eb1efdfa 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  47bc34:	e59630ec 	ldr	r3, [r6, #236]
  47bc38:	e2833001 	add	r3, r3, #1	; 0x1
  47bc3c:	e58630ec 	str	r3, [r6, #236]
  47bc40:	e5943000 	ldr	r3, [r4]
  47bc44:	e7936009 	ldr	r6, [r3, r9]
  47bc48:	e5963000 	ldr	r3, [r6]
  47bc4c:	e1a01006 	mov	r1, r6
  47bc50:	e59d000c 	ldr	r0, [sp, #12]
  47bc54:	e1a0e00f 	mov	lr, pc
  47bc58:	e593f06c 	ldr	pc, [r3, #108]
  47bc5c:	ed987a01 	flds	s14, [r8, #4]
  47bc60:	eddd7a09 	flds	s15, [sp, #36]
  47bc64:	ee777a67 	fsubs	s15, s14, s15
  47bc68:	edd86a00 	flds	s13, [r8]
  47bc6c:	ed9d7a08 	flds	s14, [sp, #32]
  47bc70:	ed986a02 	flds	s12, [r8, #8]
  47bc74:	ee677aa7 	fmuls	s15, s15, s15
  47bc78:	ee766ac7 	fsubs	s13, s13, s14
  47bc7c:	ed9d7a0a 	flds	s14, [sp, #40]
  47bc80:	ee467aa6 	fmacs	s15, s13, s13
  47bc84:	ee367a47 	fsubs	s14, s12, s14
  47bc88:	ee477a07 	fmacs	s15, s14, s14
  47bc8c:	eeb48ae7 	fcmpes	s16, s15
  47bc90:	eef1fa10 	fmstat
  47bc94:	c58d5014 	strgt	r5, [sp, #20]
  47bc98:	e5943000 	ldr	r3, [r4]
  47bc9c:	e2855001 	add	r5, r5, #1	; 0x1
  47bca0:	e5942004 	ldr	r2, [r4, #4]
  47bca4:	ceb08a67 	fcpysgt	s16, s15
  47bca8:	e1a06005 	mov	r6, r5
  47bcac:	e0632002 	rsb	r2, r3, r2
  47bcb0:	e1550142 	cmp	r5, r2, asr #2
  47bcb4:	3affffb1 	bcc	47bb80 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0xec>
  47bcb8:	e59d2014 	ldr	r2, [sp, #20]
  47bcbc:	e7930102 	ldr	r0, [r3, r2, lsl #2]
  47bcc0:	e28dd03c 	add	sp, sp, #60	; 0x3c
  47bcc4:	ecbd8b06 	vldmia	sp!, {d8-d10}
  47bcc8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47bccc:	e1a00006 	mov	r0, r6
  47bcd0:	ebfbd478 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  47bcd4:	e3500000 	cmp	r0, #0	; 0x0
  47bcd8:	0affffb5 	beq	47bbb4 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x120>
  47bcdc:	e797300a 	ldr	r3, [r7, sl]
  47bce0:	e1a00003 	mov	r0, r3
  47bce4:	e58d3000 	str	r3, [sp]
  47bce8:	eb04f8d6 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  47bcec:	e1a00006 	mov	r0, r6
  47bcf0:	ebfbd51e 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  47bcf4:	e59d3000 	ldr	r3, [sp]
  47bcf8:	e1a00003 	mov	r0, r3
  47bcfc:	e59d3018 	ldr	r3, [sp, #24]
  47bd00:	e7971003 	ldr	r1, [r7, r3]
  47bd04:	e59d301c 	ldr	r3, [sp, #28]
  47bd08:	e7972003 	ldr	r2, [r7, r3]
  47bd0c:	ebfbd343 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  47bd10:	eaffffa7 	b	47bbb4 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EEN6glitch4core8vector3dIfEE+0x120>
  47bd14:	00a099ec 	.word	0x00a099ec
  47bd18:	00003600 	.word	0x00003600
  47bd1c:	00003998 	.word	0x00003998
  47bd20:	00000fd4 	.word	0x00000fd4
  47bd24:	00002a7c 	.word	0x00002a7c
  47bd28:	00001838 	.word	0x00001838
