/* _ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE
 * SpawnZone::IsPointVisible(glitch::core::vector3d<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31899
 * Address: 0x004c3588  Size: 0x13c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31899
 * Status: analysis listing
 */

004c3588 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE>:
  4c3588:	e92d4010 	push	{r4, lr}
  4c358c:	e5903088 	ldr	r3, [r0, #136]
  4c3590:	e59f2120 	ldr	r2, [pc, #288]	; 4c36b8 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x130>
  4c3594:	e2433001 	sub	r3, r3, #1	; 0x1
  4c3598:	e08f2002 	add	r2, pc, r2
  4c359c:	e3530004 	cmp	r3, #4	; 0x4
  4c35a0:	908ff103 	addls	pc, pc, r3, lsl #2
  4c35a4:	ea000004 	b	4c35bc <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x34>
  4c35a8:	ea000031 	b	4c3674 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0xec>
  4c35ac:	ea000034 	b	4c3684 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0xfc>
  4c35b0:	ea000037 	b	4c3694 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x10c>
  4c35b4:	ea00003a 	b	4c36a4 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x11c>
  4c35b8:	ea000029 	b	4c3664 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0xdc>
  4c35bc:	e59f30f8 	ldr	r3, [pc, #248]	; 4c36bc <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x134>
  4c35c0:	e7923003 	ldr	r3, [r2, r3]
  4c35c4:	edd17a01 	flds	s15, [r1, #4]
  4c35c8:	ed937a0b 	flds	s14, [r3, #44]
  4c35cc:	ee377ac7 	fsubs	s14, s15, s14
  4c35d0:	edd33a08 	flds	s7, [r3, #32]
  4c35d4:	ed916a00 	flds	s12, [r1]
  4c35d8:	edd35a0a 	flds	s11, [r3, #40]
  4c35dc:	ed934a07 	flds	s8, [r3, #28]
  4c35e0:	eddf6a33 	flds	s13, [pc, #204]
  4c35e4:	edd34a06 	flds	s9, [r3, #24]
  4c35e8:	ed935a05 	flds	s10, [r3, #20]
  4c35ec:	ee777ae3 	fsubs	s15, s15, s7
  4c35f0:	ee277a07 	fmuls	s14, s14, s14
  4c35f4:	ee765a65 	fsubs	s11, s12, s11
  4c35f8:	ee677aa7 	fmuls	s15, s15, s15
  4c35fc:	ee366a44 	fsubs	s12, s12, s8
  4c3600:	ee057aa5 	fmacs	s14, s11, s11
  4c3604:	ee467a06 	fmacs	s15, s12, s12
  4c3608:	ee377a26 	fadds	s14, s14, s13
  4c360c:	ee777aa6 	fadds	s15, s15, s13
  4c3610:	eef44ac7 	fcmpes	s9, s14
  4c3614:	eef1fa10 	fmstat
  4c3618:	eeb45ae7 	fcmpes	s10, s15
  4c361c:	53a04000 	movpl	r4, #0	; 0x0
  4c3620:	43a04001 	movmi	r4, #1	; 0x1
  4c3624:	eef1fa10 	fmstat
  4c3628:	d3a00000 	movle	r0, #0	; 0x0
  4c362c:	ca000003 	bgt	4c3640 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0xb8>
  4c3630:	e3540000 	cmp	r4, #0	; 0x0
  4c3634:	13a00000 	movne	r0, #0	; 0x0
  4c3638:	02200001 	eoreq	r0, r0, #1	; 0x1
  4c363c:	e8bd8010 	pop	{r4, pc}
  4c3640:	e59f3078 	ldr	r3, [pc, #120]	; 4c36c0 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x138>
  4c3644:	e7920003 	ldr	r0, [r2, r3]
  4c3648:	ebffe528 	bl	4bcaf0 <_ZN8SpawnMgr14IsForceRespawnEv>
  4c364c:	e3540000 	cmp	r4, #0	; 0x0
  4c3650:	e2200001 	eor	r0, r0, #1	; 0x1
  4c3654:	e6ef0070 	uxtb	r0, r0
  4c3658:	13a00000 	movne	r0, #0	; 0x0
  4c365c:	02200001 	eoreq	r0, r0, #1	; 0x1
  4c3660:	e8bd8010 	pop	{r4, pc}
  4c3664:	e59f3050 	ldr	r3, [pc, #80]	; 4c36bc <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x134>
  4c3668:	e7923003 	ldr	r3, [r2, r3]
  4c366c:	e2833f41 	add	r3, r3, #260	; 0x104
  4c3670:	eaffffd3 	b	4c35c4 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x3c>
  4c3674:	e59f3040 	ldr	r3, [pc, #64]	; 4c36bc <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x134>
  4c3678:	e7923003 	ldr	r3, [r2, r3]
  4c367c:	e2833034 	add	r3, r3, #52	; 0x34
  4c3680:	eaffffcf 	b	4c35c4 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x3c>
  4c3684:	e59f3030 	ldr	r3, [pc, #48]	; 4c36bc <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x134>
  4c3688:	e7923003 	ldr	r3, [r2, r3]
  4c368c:	e2833068 	add	r3, r3, #104	; 0x68
  4c3690:	eaffffcb 	b	4c35c4 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x3c>
  4c3694:	e59f3020 	ldr	r3, [pc, #32]	; 4c36bc <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x134>
  4c3698:	e7923003 	ldr	r3, [r2, r3]
  4c369c:	e283309c 	add	r3, r3, #156	; 0x9c
  4c36a0:	eaffffc7 	b	4c35c4 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x3c>
  4c36a4:	e59f3010 	ldr	r3, [pc, #16]	; 4c36bc <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x134>
  4c36a8:	e7923003 	ldr	r3, [r2, r3]
  4c36ac:	e28330d0 	add	r3, r3, #208	; 0xd0
  4c36b0:	eaffffc3 	b	4c35c4 <_ZNK9SpawnZone14IsPointVisibleERKN6glitch4core8vector3dIfEE+0x3c>
  4c36b4:	00000000 	.word	0x00000000
  4c36b8:	009c1f0c 	.word	0x009c1f0c
  4c36bc:	000049e8 	.word	0x000049e8
  4c36c0:	000029f4 	.word	0x000029f4
