/* _ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE
 * SpawnZone::IsPointVisible(int, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24712
 * Address: 0x004c36c4  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24712
 * Status: analysis listing
 */

004c36c4 <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE>:
  4c36c4:	e59f3124 	ldr	r3, [pc, #292]	; 4c37f0 <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x12c>
  4c36c8:	e2400001 	sub	r0, r0, #1	; 0x1
  4c36cc:	e92d4010 	push	{r4, lr}
  4c36d0:	e08f3003 	add	r3, pc, r3
  4c36d4:	e3500004 	cmp	r0, #4	; 0x4
  4c36d8:	908ff100 	addls	pc, pc, r0, lsl #2
  4c36dc:	ea000004 	b	4c36f4 <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x30>
  4c36e0:	ea000031 	b	4c37ac <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0xe8>
  4c36e4:	ea000034 	b	4c37bc <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0xf8>
  4c36e8:	ea000037 	b	4c37cc <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x108>
  4c36ec:	ea00003a 	b	4c37dc <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x118>
  4c36f0:	ea000029 	b	4c379c <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0xd8>
  4c36f4:	e59f20f8 	ldr	r2, [pc, #248]	; 4c37f4 <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x130>
  4c36f8:	e7932002 	ldr	r2, [r3, r2]
  4c36fc:	edd17a01 	flds	s15, [r1, #4]
  4c3700:	ed927a0b 	flds	s14, [r2, #44]
  4c3704:	ee377ac7 	fsubs	s14, s15, s14
  4c3708:	edd23a08 	flds	s7, [r2, #32]
  4c370c:	ed916a00 	flds	s12, [r1]
  4c3710:	edd25a0a 	flds	s11, [r2, #40]
  4c3714:	ed924a07 	flds	s8, [r2, #28]
  4c3718:	eddf6a33 	flds	s13, [pc, #204]
  4c371c:	edd24a06 	flds	s9, [r2, #24]
  4c3720:	ed925a05 	flds	s10, [r2, #20]
  4c3724:	ee777ae3 	fsubs	s15, s15, s7
  4c3728:	ee277a07 	fmuls	s14, s14, s14
  4c372c:	ee765a65 	fsubs	s11, s12, s11
  4c3730:	ee677aa7 	fmuls	s15, s15, s15
  4c3734:	ee366a44 	fsubs	s12, s12, s8
  4c3738:	ee057aa5 	fmacs	s14, s11, s11
  4c373c:	ee467a06 	fmacs	s15, s12, s12
  4c3740:	ee377a26 	fadds	s14, s14, s13
  4c3744:	ee777aa6 	fadds	s15, s15, s13
  4c3748:	eef44ac7 	fcmpes	s9, s14
  4c374c:	eef1fa10 	fmstat
  4c3750:	eeb45ae7 	fcmpes	s10, s15
  4c3754:	53a04000 	movpl	r4, #0	; 0x0
  4c3758:	43a04001 	movmi	r4, #1	; 0x1
  4c375c:	eef1fa10 	fmstat
  4c3760:	d3a00000 	movle	r0, #0	; 0x0
  4c3764:	ca000003 	bgt	4c3778 <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0xb4>
  4c3768:	e3540000 	cmp	r4, #0	; 0x0
  4c376c:	13a00000 	movne	r0, #0	; 0x0
  4c3770:	02200001 	eoreq	r0, r0, #1	; 0x1
  4c3774:	e8bd8010 	pop	{r4, pc}
  4c3778:	e59f2078 	ldr	r2, [pc, #120]	; 4c37f8 <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x134>
  4c377c:	e7930002 	ldr	r0, [r3, r2]
  4c3780:	ebffe4da 	bl	4bcaf0 <_ZN8SpawnMgr14IsForceRespawnEv>
  4c3784:	e3540000 	cmp	r4, #0	; 0x0
  4c3788:	e2200001 	eor	r0, r0, #1	; 0x1
  4c378c:	e6ef0070 	uxtb	r0, r0
  4c3790:	13a00000 	movne	r0, #0	; 0x0
  4c3794:	02200001 	eoreq	r0, r0, #1	; 0x1
  4c3798:	e8bd8010 	pop	{r4, pc}
  4c379c:	e59f2050 	ldr	r2, [pc, #80]	; 4c37f4 <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x130>
  4c37a0:	e7932002 	ldr	r2, [r3, r2]
  4c37a4:	e2822f41 	add	r2, r2, #260	; 0x104
  4c37a8:	eaffffd3 	b	4c36fc <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x38>
  4c37ac:	e59f2040 	ldr	r2, [pc, #64]	; 4c37f4 <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x130>
  4c37b0:	e7932002 	ldr	r2, [r3, r2]
  4c37b4:	e2822034 	add	r2, r2, #52	; 0x34
  4c37b8:	eaffffcf 	b	4c36fc <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x38>
  4c37bc:	e59f2030 	ldr	r2, [pc, #48]	; 4c37f4 <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x130>
  4c37c0:	e7932002 	ldr	r2, [r3, r2]
  4c37c4:	e2822068 	add	r2, r2, #104	; 0x68
  4c37c8:	eaffffcb 	b	4c36fc <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x38>
  4c37cc:	e59f2020 	ldr	r2, [pc, #32]	; 4c37f4 <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x130>
  4c37d0:	e7932002 	ldr	r2, [r3, r2]
  4c37d4:	e282209c 	add	r2, r2, #156	; 0x9c
  4c37d8:	eaffffc7 	b	4c36fc <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x38>
  4c37dc:	e59f2010 	ldr	r2, [pc, #16]	; 4c37f4 <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x130>
  4c37e0:	e7932002 	ldr	r2, [r3, r2]
  4c37e4:	e28220d0 	add	r2, r2, #208	; 0xd0
  4c37e8:	eaffffc3 	b	4c36fc <_ZN9SpawnZone14IsPointVisibleEiRKN6glitch4core8vector3dIfEE+0x38>
  4c37ec:	00000000 	.word	0x00000000
  4c37f0:	009c1dd4 	.word	0x009c1dd4
  4c37f4:	000049e8 	.word	0x000049e8
  4c37f8:	000029f4 	.word	0x000029f4
