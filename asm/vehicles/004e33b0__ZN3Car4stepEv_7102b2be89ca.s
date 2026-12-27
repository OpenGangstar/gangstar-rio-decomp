/* _ZN3Car4stepEv
 * Car::step()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 558
 * Address: 0x004e33b0  Size: 0xf00
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 558
 * Status: analysis listing
 */

004e33b0 <_ZN3Car4stepEv>:
  4e33b0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4e33b4:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  4e33b8:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  4e33bc:	e1a04000 	mov	r4, r0
  4e33c0:	ebfba38b 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4e33c4:	e3500000 	cmp	r0, #0	; 0x0
  4e33c8:	0a00030d 	beq	4e4004 <_ZN3Car4stepEv+0xc54>
  4e33cc:	e59f34a8 	ldr	r3, [pc, #1192]	; 4e387c <_ZN3Car4stepEv+0x4cc>
  4e33d0:	e59452f0 	ldr	r5, [r4, #752]
  4e33d4:	e79f3003 	ldr	r3, [pc, r3]
  4e33d8:	e5d33000 	ldrb	r3, [r3]
  4e33dc:	e3530000 	cmp	r3, #0	; 0x0
  4e33e0:	0a000009 	beq	4e340c <_ZN3Car4stepEv+0x5c>
  4e33e4:	e59437d0 	ldr	r3, [r4, #2000]
  4e33e8:	e3530000 	cmp	r3, #0	; 0x0
  4e33ec:	da000006 	ble	4e340c <_ZN3Car4stepEv+0x5c>
  4e33f0:	e59437dc 	ldr	r3, [r4, #2012]
  4e33f4:	e5930000 	ldr	r0, [r3]
  4e33f8:	e3500000 	cmp	r0, #0	; 0x0
  4e33fc:	0a000002 	beq	4e340c <_ZN3Car4stepEv+0x5c>
  4e3400:	eb021e3f 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4e3404:	e3500000 	cmp	r0, #0	; 0x0
  4e3408:	1a000339 	bne	4e40f4 <_ZN3Car4stepEv+0xd44>
  4e340c:	ee065a90 	fmsr	s13, r5
  4e3410:	eeb88a66 	fuitos	s16, s13
  4e3414:	e5943000 	ldr	r3, [r4]
  4e3418:	e1a00004 	mov	r0, r4
  4e341c:	e1a0e00f 	mov	lr, pc
  4e3420:	e593f154 	ldr	pc, [r3, #340]
  4e3424:	e3500000 	cmp	r0, #0	; 0x0
  4e3428:	0a00030a 	beq	4e4058 <_ZN3Car4stepEv+0xca8>
  4e342c:	e59437d0 	ldr	r3, [r4, #2000]
  4e3430:	e3530000 	cmp	r3, #0	; 0x0
  4e3434:	da00000c 	ble	4e346c <_ZN3Car4stepEv+0xbc>
  4e3438:	e59437dc 	ldr	r3, [r4, #2012]
  4e343c:	e5930000 	ldr	r0, [r3]
  4e3440:	e3500000 	cmp	r0, #0	; 0x0
  4e3444:	0a000008 	beq	4e346c <_ZN3Car4stepEv+0xbc>
  4e3448:	eb021e2d 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4e344c:	e3500000 	cmp	r0, #0	; 0x0
  4e3450:	0a000005 	beq	4e346c <_ZN3Car4stepEv+0xbc>
  4e3454:	e5943000 	ldr	r3, [r4]
  4e3458:	e1a00004 	mov	r0, r4
  4e345c:	e3a01001 	mov	r1, #1	; 0x1
  4e3460:	e3a020c0 	mov	r2, #192	; 0xc0
  4e3464:	e1a0e00f 	mov	lr, pc
  4e3468:	e593f19c 	ldr	pc, [r3, #412]
  4e346c:	e5942518 	ldr	r2, [r4, #1304]
  4e3470:	edd47a51 	flds	s15, [r4, #324]
  4e3474:	e5943184 	ldr	r3, [r4, #388]
  4e3478:	edc47a4e 	fsts	s15, [r4, #312]
  4e347c:	e3c2200f 	bic	r2, r2, #15	; 0xf
  4e3480:	edd47a52 	flds	s15, [r4, #328]
  4e3484:	e5842518 	str	r2, [r4, #1304]
  4e3488:	edc47a4f 	fsts	s15, [r4, #316]
  4e348c:	e3a02000 	mov	r2, #0	; 0x0
  4e3490:	edd47a53 	flds	s15, [r4, #332]
  4e3494:	e5c4250c 	strb	r2, [r4, #1292]
  4e3498:	edc47a50 	fsts	s15, [r4, #320]
  4e349c:	ed9f7aed 	flds	s14, [pc, #948]
  4e34a0:	eddf7aed 	flds	s15, [pc, #948]
  4e34a4:	ee172a10 	fmrs	r2, s14
  4e34a8:	e5842510 	str	r2, [r4, #1296]
  4e34ac:	edd36a15 	flds	s13, [r3, #84]
  4e34b0:	ed937a16 	flds	s14, [r3, #88]
  4e34b4:	edc46a51 	fsts	s13, [r4, #324]
  4e34b8:	ed847a52 	fsts	s14, [r4, #328]
  4e34bc:	ed937a14 	flds	s14, [r3, #80]
  4e34c0:	ee677a27 	fmuls	s15, s14, s15
  4e34c4:	ed9f7ae5 	flds	s14, [pc, #916]
  4e34c8:	e1a00004 	mov	r0, r4
  4e34cc:	ee676a87 	fmuls	s13, s15, s14
  4e34d0:	edc47ab4 	fsts	s15, [r4, #720]
  4e34d4:	ee161a90 	fmrs	r1, s13
  4e34d8:	eb050378 	bl	6242c0 <_ZN7Vehicle7_setYawEf>
  4e34dc:	ed946a52 	flds	s12, [r4, #328]
  4e34e0:	edd47a4f 	flds	s15, [r4, #316]
  4e34e4:	ee767a67 	fsubs	s15, s12, s15
  4e34e8:	ed947aab 	flds	s14, [r4, #684]
  4e34ec:	edd4ba51 	flds	s23, [r4, #324]
  4e34f0:	ed944a4e 	flds	s8, [r4, #312]
  4e34f4:	ed94baaa 	flds	s22, [r4, #680]
  4e34f8:	edd4aaa8 	flds	s21, [r4, #672]
  4e34fc:	ed94aa53 	flds	s20, [r4, #332]
  4e3500:	edd44a50 	flds	s9, [r4, #320]
  4e3504:	ed940aac 	flds	s0, [r4, #688]
  4e3508:	edd49aa7 	flds	s19, [r4, #668]
  4e350c:	edd43aa9 	flds	s7, [r4, #676]
  4e3510:	eddf5ad3 	flds	s11, [pc, #844]
  4e3514:	ed9f5ad3 	flds	s10, [pc, #844]
  4e3518:	ed9f3ad3 	flds	s6, [pc, #844]
  4e351c:	eddf6ad3 	flds	s13, [pc, #844]
  4e3520:	e2842e47 	add	r2, r4, #1136	; 0x470
  4e3524:	e2843e47 	add	r3, r4, #1136	; 0x470
  4e3528:	e282200c 	add	r2, r2, #12	; 0xc
  4e352c:	e2833008 	add	r3, r3, #8	; 0x8
  4e3530:	ee277a87 	fmuls	s14, s15, s14
  4e3534:	ed929a00 	flds	s18, [r2]
  4e3538:	edd38a00 	flds	s17, [r3]
  4e353c:	e59432e0 	ldr	r3, [r4, #736]
  4e3540:	edd30a0e 	flds	s1, [r3, #56]
  4e3544:	ed931a22 	flds	s2, [r3, #136]
  4e3548:	edd31a36 	flds	s3, [r3, #216]
  4e354c:	ed932a4a 	flds	s4, [r3, #296]
  4e3550:	ed936a0f 	flds	s12, [r3, #60]
  4e3554:	e2842d12 	add	r2, r4, #1152	; 0x480
  4e3558:	edd22a00 	flds	s5, [r2]
  4e355c:	ee3b4ac4 	fsubs	s8, s23, s8
  4e3560:	ee047a0b 	fmacs	s14, s8, s22
  4e3564:	ee677aaa 	fmuls	s15, s15, s21
  4e3568:	ee7a4a64 	fsubs	s9, s20, s9
  4e356c:	ee447a29 	fmacs	s15, s8, s19
  4e3570:	ee047a80 	fmacs	s14, s9, s0
  4e3574:	ee447aa3 	fmacs	s15, s9, s7
  4e3578:	ee287a07 	fmuls	s14, s16, s14
  4e357c:	ee684a25 	fmuls	s9, s16, s11
  4e3580:	ee274a05 	fmuls	s8, s14, s10
  4e3584:	ed9f7aba 	flds	s14, [pc, #744]
  4e3588:	ee247a87 	fmuls	s14, s9, s14
  4e358c:	ee684a27 	fmuls	s9, s16, s15
  4e3590:	eec47a07 	fdivs	s15, s8, s14
  4e3594:	eeb17a04 	fconsts	s14, #20
  4e3598:	ee644a87 	fmuls	s9, s9, s14
  4e359c:	ed9f7ab5 	flds	s14, [pc, #724]
  4e35a0:	ee287a07 	fmuls	s14, s16, s14
  4e35a4:	ee644a85 	fmuls	s9, s9, s10
  4e35a8:	ee274a25 	fmuls	s8, s14, s11
  4e35ac:	eef65a00 	fconsts	s11, #96
  4e35b0:	ee347a64 	fsubs	s14, s8, s9
  4e35b4:	ee673a25 	fmuls	s7, s14, s11
  4e35b8:	ee375a83 	fadds	s10, s15, s6
  4e35bc:	ee257a23 	fmuls	s14, s10, s7
  4e35c0:	ee870a26 	fdivs	s0, s14, s13
  4e35c4:	ee737a67 	fsubs	s15, s6, s15
  4e35c8:	ee277aa3 	fmuls	s14, s15, s7
  4e35cc:	ee744a24 	fadds	s9, s8, s9
  4e35d0:	ee645aa5 	fmuls	s11, s9, s11
  4e35d4:	eec73a26 	fdivs	s7, s14, s13
  4e35d8:	ee654a85 	fmuls	s9, s11, s10
  4e35dc:	ee397a28 	fadds	s14, s18, s17
  4e35e0:	ee305a20 	fadds	s10, s0, s1
  4e35e4:	ee844aa6 	fdivs	s8, s9, s13
  4e35e8:	ee255a07 	fmuls	s10, s10, s14
  4e35ec:	ee655aa7 	fmuls	s11, s11, s15
  4e35f0:	eec54a08 	fdivs	s9, s10, s16
  4e35f4:	ee737a81 	fadds	s15, s7, s2
  4e35f8:	ee855aa6 	fdivs	s10, s11, s13
  4e35fc:	ee677a27 	fmuls	s15, s14, s15
  4e3600:	eec76a88 	fdivs	s13, s15, s16
  4e3604:	ee745a21 	fadds	s11, s8, s3
  4e3608:	eef07a08 	fconsts	s15, #8
  4e360c:	ee675a25 	fmuls	s11, s14, s11
  4e3610:	eec44aa7 	fdivs	s9, s9, s15
  4e3614:	eec55a88 	fdivs	s11, s11, s16
  4e3618:	ee355a02 	fadds	s10, s10, s4
  4e361c:	ee277a05 	fmuls	s14, s14, s10
  4e3620:	ee865aa7 	fdivs	s10, s13, s15
  4e3624:	eec76a08 	fdivs	s13, s14, s16
  4e3628:	ee046aa2 	fmacs	s12, s9, s5
  4e362c:	eec55aa7 	fdivs	s11, s11, s15
  4e3630:	ed836a0f 	fsts	s12, [r3, #60]
  4e3634:	e59432e0 	ldr	r3, [r4, #736]
  4e3638:	ed926a00 	flds	s12, [r2]
  4e363c:	e2833050 	add	r3, r3, #80	; 0x50
  4e3640:	ed937a0f 	flds	s14, [r3, #60]
  4e3644:	ee057a06 	fmacs	s14, s10, s12
  4e3648:	eec66aa7 	fdivs	s13, s13, s15
  4e364c:	ed837a0f 	fsts	s14, [r3, #60]
  4e3650:	e59432e0 	ldr	r3, [r4, #736]
  4e3654:	ed927a00 	flds	s14, [r2]
  4e3658:	e28330a0 	add	r3, r3, #160	; 0xa0
  4e365c:	edd37a0f 	flds	s15, [r3, #60]
  4e3660:	ee457a87 	fmacs	s15, s11, s14
  4e3664:	edc37a0f 	fsts	s15, [r3, #60]
  4e3668:	e59432e0 	ldr	r3, [r4, #736]
  4e366c:	ed927a00 	flds	s14, [r2]
  4e3670:	e2842e47 	add	r2, r4, #1136	; 0x470
  4e3674:	e28330f0 	add	r3, r3, #240	; 0xf0
  4e3678:	edd37a0f 	flds	s15, [r3, #60]
  4e367c:	ee467a87 	fmacs	s15, s13, s14
  4e3680:	e2822008 	add	r2, r2, #8	; 0x8
  4e3684:	edc37a0f 	fsts	s15, [r3, #60]
  4e3688:	edd27a00 	flds	s15, [r2]
  4e368c:	e59432e0 	ldr	r3, [r4, #736]
  4e3690:	ed937a0f 	flds	s14, [r3, #60]
  4e3694:	eeb47ae7 	fcmpes	s14, s15
  4e3698:	e2842e47 	add	r2, r4, #1136	; 0x470
  4e369c:	e282200c 	add	r2, r2, #12	; 0xc
  4e36a0:	edd26a00 	flds	s13, [r2]
  4e36a4:	eef1fa10 	fmstat
  4e36a8:	ca000003 	bgt	4e36bc <_ZN3Car4stepEv+0x30c>
  4e36ac:	eef17a66 	fnegs	s15, s13
  4e36b0:	eeb47ae7 	fcmpes	s14, s15
  4e36b4:	eef1fa10 	fmstat
  4e36b8:	5ef07a47 	fcpyspl	s15, s14
  4e36bc:	edc37a0f 	fsts	s15, [r3, #60]
  4e36c0:	e2843e47 	add	r3, r4, #1136	; 0x470
  4e36c4:	e2833008 	add	r3, r3, #8	; 0x8
  4e36c8:	edd37a00 	flds	s15, [r3]
  4e36cc:	e59432e0 	ldr	r3, [r4, #736]
  4e36d0:	e2842e47 	add	r2, r4, #1136	; 0x470
  4e36d4:	e282200c 	add	r2, r2, #12	; 0xc
  4e36d8:	edd26a00 	flds	s13, [r2]
  4e36dc:	e2833050 	add	r3, r3, #80	; 0x50
  4e36e0:	ed937a0f 	flds	s14, [r3, #60]
  4e36e4:	eeb47ae7 	fcmpes	s14, s15
  4e36e8:	eef1fa10 	fmstat
  4e36ec:	ca000003 	bgt	4e3700 <_ZN3Car4stepEv+0x350>
  4e36f0:	eef17a66 	fnegs	s15, s13
  4e36f4:	eeb47ae7 	fcmpes	s14, s15
  4e36f8:	eef1fa10 	fmstat
  4e36fc:	5ef07a47 	fcpyspl	s15, s14
  4e3700:	edc37a0f 	fsts	s15, [r3, #60]
  4e3704:	e2843e47 	add	r3, r4, #1136	; 0x470
  4e3708:	e2833008 	add	r3, r3, #8	; 0x8
  4e370c:	edd37a00 	flds	s15, [r3]
  4e3710:	e59432e0 	ldr	r3, [r4, #736]
  4e3714:	e2842e47 	add	r2, r4, #1136	; 0x470
  4e3718:	e282200c 	add	r2, r2, #12	; 0xc
  4e371c:	edd26a00 	flds	s13, [r2]
  4e3720:	e28330a0 	add	r3, r3, #160	; 0xa0
  4e3724:	ed937a0f 	flds	s14, [r3, #60]
  4e3728:	eeb47ae7 	fcmpes	s14, s15
  4e372c:	eef1fa10 	fmstat
  4e3730:	ca000003 	bgt	4e3744 <_ZN3Car4stepEv+0x394>
  4e3734:	eef17a66 	fnegs	s15, s13
  4e3738:	eeb47ae7 	fcmpes	s14, s15
  4e373c:	eef1fa10 	fmstat
  4e3740:	5ef07a47 	fcpyspl	s15, s14
  4e3744:	edc37a0f 	fsts	s15, [r3, #60]
  4e3748:	e2843e47 	add	r3, r4, #1136	; 0x470
  4e374c:	e2833008 	add	r3, r3, #8	; 0x8
  4e3750:	edd37a00 	flds	s15, [r3]
  4e3754:	e59432e0 	ldr	r3, [r4, #736]
  4e3758:	e2842e47 	add	r2, r4, #1136	; 0x470
  4e375c:	e282200c 	add	r2, r2, #12	; 0xc
  4e3760:	edd26a00 	flds	s13, [r2]
  4e3764:	e28330f0 	add	r3, r3, #240	; 0xf0
  4e3768:	ed937a0f 	flds	s14, [r3, #60]
  4e376c:	eeb47ae7 	fcmpes	s14, s15
  4e3770:	eef1fa10 	fmstat
  4e3774:	ca000003 	bgt	4e3788 <_ZN3Car4stepEv+0x3d8>
  4e3778:	eef17a66 	fnegs	s15, s13
  4e377c:	eeb47ae7 	fcmpes	s14, s15
  4e3780:	eef1fa10 	fmstat
  4e3784:	5ef07a47 	fcpyspl	s15, s14
  4e3788:	edc37a0f 	fsts	s15, [r3, #60]
  4e378c:	e5943024 	ldr	r3, [r4, #36]
  4e3790:	e59452e0 	ldr	r5, [r4, #736]
  4e3794:	e3530000 	cmp	r3, #0	; 0x0
  4e3798:	0a0002ba 	beq	4e4288 <_ZN3Car4stepEv+0xed8>
  4e379c:	e1a00003 	mov	r0, r3
  4e37a0:	e5933000 	ldr	r3, [r3]
  4e37a4:	e1a0e00f 	mov	lr, pc
  4e37a8:	e593f050 	ldr	pc, [r3, #80]
  4e37ac:	e59422e0 	ldr	r2, [r4, #736]
  4e37b0:	edd57a05 	flds	s15, [r5, #20]
  4e37b4:	ed926a0f 	flds	s12, [r2, #60]
  4e37b8:	edd56a03 	flds	s13, [r5, #12]
  4e37bc:	e5943024 	ldr	r3, [r4, #36]
  4e37c0:	e2822050 	add	r2, r2, #80	; 0x50
  4e37c4:	ed928a05 	flds	s16, [r2, #20]
  4e37c8:	e3530000 	cmp	r3, #0	; 0x0
  4e37cc:	edd28a03 	flds	s17, [r2, #12]
  4e37d0:	ed929a04 	flds	s18, [r2, #16]
  4e37d4:	ed907a0a 	flds	s14, [r0, #40]
  4e37d8:	ed905a08 	flds	s10, [r0, #32]
  4e37dc:	ee467a07 	fmacs	s15, s12, s14
  4e37e0:	edd05a09 	flds	s11, [r0, #36]
  4e37e4:	ed957a04 	flds	s14, [r5, #16]
  4e37e8:	ee466a05 	fmacs	s13, s12, s10
  4e37ec:	ee067a25 	fmacs	s14, s12, s11
  4e37f0:	ee768aa8 	fadds	s17, s13, s17
  4e37f4:	ee379a09 	fadds	s18, s14, s18
  4e37f8:	ee378a88 	fadds	s16, s15, s16
  4e37fc:	0a000297 	beq	4e4260 <_ZN3Car4stepEv+0xeb0>
  4e3800:	e1a00003 	mov	r0, r3
  4e3804:	e5933000 	ldr	r3, [r3]
  4e3808:	e1a0e00f 	mov	lr, pc
  4e380c:	e593f050 	ldr	pc, [r3, #80]
  4e3810:	e59452e0 	ldr	r5, [r4, #736]
  4e3814:	edd57a23 	flds	s15, [r5, #140]
  4e3818:	e5943024 	ldr	r3, [r4, #36]
  4e381c:	e28550a0 	add	r5, r5, #160	; 0xa0
  4e3820:	e3530000 	cmp	r3, #0	; 0x0
  4e3824:	ed907a0a 	flds	s14, [r0, #40]
  4e3828:	ee078a87 	fmacs	s16, s15, s14
  4e382c:	ed907a09 	flds	s14, [r0, #36]
  4e3830:	edd06a08 	flds	s13, [r0, #32]
  4e3834:	ee079a87 	fmacs	s18, s15, s14
  4e3838:	ee478aa6 	fmacs	s17, s15, s13
  4e383c:	eef67a00 	fconsts	s15, #96
  4e3840:	eeb07a49 	fcpys	s14, s18
  4e3844:	ee289a27 	fmuls	s18, s16, s15
  4e3848:	ee288aa7 	fmuls	s16, s17, s15
  4e384c:	ee678a27 	fmuls	s17, s14, s15
  4e3850:	0a000278 	beq	4e4238 <_ZN3Car4stepEv+0xe88>
  4e3854:	ea000009 	b	4e3880 <_ZN3Car4stepEv+0x4d0>
  4e3858:	00000000 	.word	0x00000000
  4e385c:	42652ee0 	.word	0x42652ee0
  4e3860:	3c8efa35 	.word	0x3c8efa35
  4e3864:	411ccccd 	.word	0x411ccccd
  4e3868:	459c4000 	.word	0x459c4000
  4e386c:	39a3d70a 	.word	0x39a3d70a
  4e3870:	c11ccccd 	.word	0xc11ccccd
  4e3874:	4a1c4000 	.word	0x4a1c4000
  4e3878:	44c80000 	.word	0x44c80000
  4e387c:	009a277c 	.word	0x009a277c
  4e3880:	e1a00003 	mov	r0, r3
  4e3884:	e5933000 	ldr	r3, [r3]
  4e3888:	e1a0e00f 	mov	lr, pc
  4e388c:	e593f050 	ldr	pc, [r3, #80]
  4e3890:	e59422e0 	ldr	r2, [r4, #736]
  4e3894:	edd57a05 	flds	s15, [r5, #20]
  4e3898:	ed926a37 	flds	s12, [r2, #220]
  4e389c:	edd56a03 	flds	s13, [r5, #12]
  4e38a0:	e5943024 	ldr	r3, [r4, #36]
  4e38a4:	e28220f0 	add	r2, r2, #240	; 0xf0
  4e38a8:	edd29a05 	flds	s19, [r2, #20]
  4e38ac:	e3530000 	cmp	r3, #0	; 0x0
  4e38b0:	ed92aa03 	flds	s20, [r2, #12]
  4e38b4:	edd2aa04 	flds	s21, [r2, #16]
  4e38b8:	ed907a0a 	flds	s14, [r0, #40]
  4e38bc:	ed905a08 	flds	s10, [r0, #32]
  4e38c0:	ee467a07 	fmacs	s15, s12, s14
  4e38c4:	edd05a09 	flds	s11, [r0, #36]
  4e38c8:	ed957a04 	flds	s14, [r5, #16]
  4e38cc:	ee466a05 	fmacs	s13, s12, s10
  4e38d0:	ee067a25 	fmacs	s14, s12, s11
  4e38d4:	ee36aa8a 	fadds	s20, s13, s20
  4e38d8:	ee77aa2a 	fadds	s21, s14, s21
  4e38dc:	ee779aa9 	fadds	s19, s15, s19
  4e38e0:	0a00022f 	beq	4e41a4 <_ZN3Car4stepEv+0xdf4>
  4e38e4:	e1a00003 	mov	r0, r3
  4e38e8:	e5933000 	ldr	r3, [r3]
  4e38ec:	e1a0e00f 	mov	lr, pc
  4e38f0:	e593f050 	ldr	pc, [r3, #80]
  4e38f4:	e59432e0 	ldr	r3, [r4, #736]
  4e38f8:	edd37a4b 	flds	s15, [r3, #300]
  4e38fc:	ed906a0a 	flds	s12, [r0, #40]
  4e3900:	edd06a08 	flds	s13, [r0, #32]
  4e3904:	ed907a09 	flds	s14, [r0, #36]
  4e3908:	ee479a86 	fmacs	s19, s15, s12
  4e390c:	e28d00bc 	add	r0, sp, #188	; 0xbc
  4e3910:	ee07aaa6 	fmacs	s20, s15, s13
  4e3914:	ee47aa87 	fmacs	s21, s15, s14
  4e3918:	eef67a00 	fconsts	s15, #96
  4e391c:	ee099ae7 	fnmacs	s18, s19, s15
  4e3920:	ee0a8a67 	fnmacs	s16, s20, s15
  4e3924:	ed8d9a31 	fsts	s18, [sp, #196]
  4e3928:	ee4a8ae7 	fnmacs	s17, s21, s15
  4e392c:	ed8d8a2f 	fsts	s16, [sp, #188]
  4e3930:	edcd8a30 	fsts	s17, [sp, #192]
  4e3934:	ebfc43a7 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e3938:	e5943024 	ldr	r3, [r4, #36]
  4e393c:	e59452e0 	ldr	r5, [r4, #736]
  4e3940:	e3530000 	cmp	r3, #0	; 0x0
  4e3944:	e2855050 	add	r5, r5, #80	; 0x50
  4e3948:	0a00020b 	beq	4e417c <_ZN3Car4stepEv+0xdcc>
  4e394c:	e1a00003 	mov	r0, r3
  4e3950:	e5933000 	ldr	r3, [r3]
  4e3954:	e1a0e00f 	mov	lr, pc
  4e3958:	e593f050 	ldr	pc, [r3, #80]
  4e395c:	e59422e0 	ldr	r2, [r4, #736]
  4e3960:	edd57a05 	flds	s15, [r5, #20]
  4e3964:	ed926a23 	flds	s12, [r2, #140]
  4e3968:	edd56a03 	flds	s13, [r5, #12]
  4e396c:	e5943024 	ldr	r3, [r4, #36]
  4e3970:	e28220f0 	add	r2, r2, #240	; 0xf0
  4e3974:	ed928a05 	flds	s16, [r2, #20]
  4e3978:	e3530000 	cmp	r3, #0	; 0x0
  4e397c:	edd28a03 	flds	s17, [r2, #12]
  4e3980:	ed929a04 	flds	s18, [r2, #16]
  4e3984:	ed907a0a 	flds	s14, [r0, #40]
  4e3988:	ed905a08 	flds	s10, [r0, #32]
  4e398c:	ee467a07 	fmacs	s15, s12, s14
  4e3990:	edd05a09 	flds	s11, [r0, #36]
  4e3994:	ed957a04 	flds	s14, [r5, #16]
  4e3998:	ee466a05 	fmacs	s13, s12, s10
  4e399c:	ee067a25 	fmacs	s14, s12, s11
  4e39a0:	ee768aa8 	fadds	s17, s13, s17
  4e39a4:	ee379a09 	fadds	s18, s14, s18
  4e39a8:	ee378a88 	fadds	s16, s15, s16
  4e39ac:	0a0001e8 	beq	4e4154 <_ZN3Car4stepEv+0xda4>
  4e39b0:	e1a00003 	mov	r0, r3
  4e39b4:	e5933000 	ldr	r3, [r3]
  4e39b8:	e1a0e00f 	mov	lr, pc
  4e39bc:	e593f050 	ldr	pc, [r3, #80]
  4e39c0:	e59452e0 	ldr	r5, [r4, #736]
  4e39c4:	edd57a4b 	flds	s15, [r5, #300]
  4e39c8:	e5943024 	ldr	r3, [r4, #36]
  4e39cc:	e3530000 	cmp	r3, #0	; 0x0
  4e39d0:	ed907a09 	flds	s14, [r0, #36]
  4e39d4:	ee079a87 	fmacs	s18, s15, s14
  4e39d8:	ed906a0a 	flds	s12, [r0, #40]
  4e39dc:	edd06a08 	flds	s13, [r0, #32]
  4e39e0:	ee078a86 	fmacs	s16, s15, s12
  4e39e4:	ee478aa6 	fmacs	s17, s15, s13
  4e39e8:	eef67a00 	fconsts	s15, #96
  4e39ec:	eeb07a49 	fcpys	s14, s18
  4e39f0:	ee289a27 	fmuls	s18, s16, s15
  4e39f4:	ee288aa7 	fmuls	s16, s17, s15
  4e39f8:	ee678a27 	fmuls	s17, s14, s15
  4e39fc:	0a0001ca 	beq	4e412c <_ZN3Car4stepEv+0xd7c>
  4e3a00:	e1a00003 	mov	r0, r3
  4e3a04:	e5933000 	ldr	r3, [r3]
  4e3a08:	e1a0e00f 	mov	lr, pc
  4e3a0c:	e593f050 	ldr	pc, [r3, #80]
  4e3a10:	e59422e0 	ldr	r2, [r4, #736]
  4e3a14:	edd57a05 	flds	s15, [r5, #20]
  4e3a18:	ed926a0f 	flds	s12, [r2, #60]
  4e3a1c:	edd56a03 	flds	s13, [r5, #12]
  4e3a20:	e5943024 	ldr	r3, [r4, #36]
  4e3a24:	e28220a0 	add	r2, r2, #160	; 0xa0
  4e3a28:	edd29a05 	flds	s19, [r2, #20]
  4e3a2c:	e3530000 	cmp	r3, #0	; 0x0
  4e3a30:	ed92aa03 	flds	s20, [r2, #12]
  4e3a34:	edd2aa04 	flds	s21, [r2, #16]
  4e3a38:	ed907a0a 	flds	s14, [r0, #40]
  4e3a3c:	ed905a08 	flds	s10, [r0, #32]
  4e3a40:	ee467a07 	fmacs	s15, s12, s14
  4e3a44:	edd05a09 	flds	s11, [r0, #36]
  4e3a48:	ed957a04 	flds	s14, [r5, #16]
  4e3a4c:	ee466a05 	fmacs	s13, s12, s10
  4e3a50:	ee067a25 	fmacs	s14, s12, s11
  4e3a54:	ee36aa8a 	fadds	s20, s13, s20
  4e3a58:	ee77aa2a 	fadds	s21, s14, s21
  4e3a5c:	ee779aa9 	fadds	s19, s15, s19
  4e3a60:	0a0001a7 	beq	4e4104 <_ZN3Car4stepEv+0xd54>
  4e3a64:	e1a00003 	mov	r0, r3
  4e3a68:	e5933000 	ldr	r3, [r3]
  4e3a6c:	e1a0e00f 	mov	lr, pc
  4e3a70:	e593f050 	ldr	pc, [r3, #80]
  4e3a74:	e59432e0 	ldr	r3, [r4, #736]
  4e3a78:	ed937a37 	flds	s14, [r3, #220]
  4e3a7c:	edd07a0a 	flds	s15, [r0, #40]
  4e3a80:	ed906a08 	flds	s12, [r0, #32]
  4e3a84:	edd06a09 	flds	s13, [r0, #36]
  4e3a88:	ee479a27 	fmacs	s19, s14, s15
  4e3a8c:	e28d00b0 	add	r0, sp, #176	; 0xb0
  4e3a90:	ee07aa06 	fmacs	s20, s14, s12
  4e3a94:	ee47aa26 	fmacs	s21, s14, s13
  4e3a98:	eef07a48 	fcpys	s15, s16
  4e3a9c:	eeb68a00 	fconsts	s16, #96
  4e3aa0:	ee4a7a48 	fnmacs	s15, s20, s16
  4e3aa4:	ee4a8ac8 	fnmacs	s17, s21, s16
  4e3aa8:	edcd7a2c 	fsts	s15, [sp, #176]
  4e3aac:	ee099ac8 	fnmacs	s18, s19, s16
  4e3ab0:	edcd8a2d 	fsts	s17, [sp, #180]
  4e3ab4:	ed8d9a2e 	fsts	s18, [sp, #184]
  4e3ab8:	ebfc4346 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e3abc:	e59432e0 	ldr	r3, [r4, #736]
  4e3ac0:	edd33a03 	flds	s7, [r3, #12]
  4e3ac4:	ed934a04 	flds	s8, [r3, #16]
  4e3ac8:	edd34a05 	flds	s9, [r3, #20]
  4e3acc:	e283c0a0 	add	ip, r3, #160	; 0xa0
  4e3ad0:	e28320f0 	add	r2, r3, #240	; 0xf0
  4e3ad4:	eddc2a04 	flds	s5, [ip, #16]
  4e3ad8:	ed9c3a05 	flds	s6, [ip, #20]
  4e3adc:	edd27a03 	flds	s15, [r2, #12]
  4e3ae0:	eddc6a03 	flds	s13, [ip, #12]
  4e3ae4:	ed927a04 	flds	s14, [r2, #16]
  4e3ae8:	ee766aa7 	fadds	s13, s13, s15
  4e3aec:	edd27a05 	flds	s15, [r2, #20]
  4e3af0:	e2831050 	add	r1, r3, #80	; 0x50
  4e3af4:	ed915a03 	flds	s10, [r1, #12]
  4e3af8:	edd15a04 	flds	s11, [r1, #16]
  4e3afc:	ed916a05 	flds	s12, [r1, #20]
  4e3b00:	e28d00a4 	add	r0, sp, #164	; 0xa4
  4e3b04:	ee327a87 	fadds	s14, s5, s14
  4e3b08:	ee737a27 	fadds	s15, s6, s15
  4e3b0c:	ee666a88 	fmuls	s13, s13, s16
  4e3b10:	ee277a08 	fmuls	s14, s14, s16
  4e3b14:	ee677a88 	fmuls	s15, s15, s16
  4e3b18:	ee335a85 	fadds	s10, s7, s10
  4e3b1c:	ee745a25 	fadds	s11, s8, s11
  4e3b20:	ee346a86 	fadds	s12, s9, s12
  4e3b24:	ee556a08 	fmscs	s13, s10, s16
  4e3b28:	ee157a88 	fmscs	s14, s11, s16
  4e3b2c:	edcd6a29 	fsts	s13, [sp, #164]
  4e3b30:	ee567a08 	fmscs	s15, s12, s16
  4e3b34:	ed8d7a2a 	fsts	s14, [sp, #168]
  4e3b38:	edcd7a2b 	fsts	s15, [sp, #172]
  4e3b3c:	eddc7a05 	flds	s15, [ip, #20]
  4e3b40:	edd36a05 	flds	s13, [r3, #20]
  4e3b44:	edd32a03 	flds	s5, [r3, #12]
  4e3b48:	ed933a04 	flds	s6, [r3, #16]
  4e3b4c:	ed9c7a03 	flds	s14, [ip, #12]
  4e3b50:	ee766aa7 	fadds	s13, s13, s15
  4e3b54:	eddc7a04 	flds	s15, [ip, #16]
  4e3b58:	edd14a05 	flds	s9, [r1, #20]
  4e3b5c:	edd13a03 	flds	s7, [r1, #12]
  4e3b60:	ed914a04 	flds	s8, [r1, #16]
  4e3b64:	ed925a05 	flds	s10, [r2, #20]
  4e3b68:	edd25a03 	flds	s11, [r2, #12]
  4e3b6c:	ed926a04 	flds	s12, [r2, #16]
  4e3b70:	ee327a87 	fadds	s14, s5, s14
  4e3b74:	ee737a27 	fadds	s15, s6, s15
  4e3b78:	ee277a08 	fmuls	s14, s14, s16
  4e3b7c:	ee677a88 	fmuls	s15, s15, s16
  4e3b80:	ee666a88 	fmuls	s13, s13, s16
  4e3b84:	ee735aa5 	fadds	s11, s7, s11
  4e3b88:	ee346a06 	fadds	s12, s8, s12
  4e3b8c:	ee345a85 	fadds	s10, s9, s10
  4e3b90:	ee157a88 	fmscs	s14, s11, s16
  4e3b94:	ee556a08 	fmscs	s13, s10, s16
  4e3b98:	ed8d7a26 	fsts	s14, [sp, #152]
  4e3b9c:	ee567a08 	fmscs	s15, s12, s16
  4e3ba0:	edcd6a28 	fsts	s13, [sp, #160]
  4e3ba4:	edcd7a27 	fsts	s15, [sp, #156]
  4e3ba8:	ebfc430a 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e3bac:	e28d0098 	add	r0, sp, #152	; 0x98
  4e3bb0:	ebfc4308 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e3bb4:	ed9d6a2b 	flds	s12, [sp, #172]
  4e3bb8:	eddd5a27 	flds	s11, [sp, #156]
  4e3bbc:	eddd4a28 	flds	s9, [sp, #160]
  4e3bc0:	eddd3a2a 	flds	s7, [sp, #168]
  4e3bc4:	ed9d5a29 	flds	s10, [sp, #164]
  4e3bc8:	ed9d4a26 	flds	s8, [sp, #152]
  4e3bcc:	ee647aa3 	fmuls	s15, s9, s7
  4e3bd0:	e28d008c 	add	r0, sp, #140	; 0x8c
  4e3bd4:	ee267a04 	fmuls	s14, s12, s8
  4e3bd8:	ee656a85 	fmuls	s13, s11, s10
  4e3bdc:	ee557a86 	fmscs	s15, s11, s12
  4e3be0:	ee536a84 	fmscs	s13, s7, s8
  4e3be4:	edcd7a23 	fsts	s15, [sp, #140]
  4e3be8:	ee147a85 	fmscs	s14, s9, s10
  4e3bec:	edcd6a25 	fsts	s13, [sp, #148]
  4e3bf0:	ed8d7a24 	fsts	s14, [sp, #144]
  4e3bf4:	ebfc42f7 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4e3bf8:	eddd6a30 	flds	s13, [sp, #192]
  4e3bfc:	eddd7a2a 	flds	s15, [sp, #168]
  4e3c00:	ee667aa7 	fmuls	s15, s13, s15
  4e3c04:	ed9d6a2f 	flds	s12, [sp, #188]
  4e3c08:	eddd6a29 	flds	s13, [sp, #164]
  4e3c0c:	ee467a26 	fmacs	s15, s12, s13
  4e3c10:	eddd6a2b 	flds	s13, [sp, #172]
  4e3c14:	ed9d6a31 	flds	s12, [sp, #196]
  4e3c18:	ee467a26 	fmacs	s15, s12, s13
  4e3c1c:	eeb77a00 	fconsts	s14, #112
  4e3c20:	eef47ac7 	fcmpes	s15, s14
  4e3c24:	eef1fa10 	fmstat
  4e3c28:	cef07a47 	fcpysgt	s15, s14
  4e3c2c:	ca000003 	bgt	4e3c40 <_ZN3Car4stepEv+0x890>
  4e3c30:	eebf7a00 	fconsts	s14, #240
  4e3c34:	eef47a47 	fcmps	s15, s14
  4e3c38:	eef1fa10 	fmstat
  4e3c3c:	4ef07a47 	fcpysmi	s15, s14
  4e3c40:	ee170a90 	fmrs	r0, s15
  4e3c44:	ebfa33a2 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  4e3c48:	eddd5a2d 	flds	s11, [sp, #180]
  4e3c4c:	eddd7a27 	flds	s15, [sp, #156]
  4e3c50:	ee657aa7 	fmuls	s15, s11, s15
  4e3c54:	ed9d5a2c 	flds	s10, [sp, #176]
  4e3c58:	eddd5a26 	flds	s11, [sp, #152]
  4e3c5c:	ed9d6a2e 	flds	s12, [sp, #184]
  4e3c60:	eddd6a28 	flds	s13, [sp, #160]
  4e3c64:	ee457a25 	fmacs	s15, s10, s11
  4e3c68:	e58402d4 	str	r0, [r4, #724]
  4e3c6c:	ee467a26 	fmacs	s15, s12, s13
  4e3c70:	eeb77a00 	fconsts	s14, #112
  4e3c74:	eef47ac7 	fcmpes	s15, s14
  4e3c78:	eef1fa10 	fmstat
  4e3c7c:	cef07a47 	fcpysgt	s15, s14
  4e3c80:	ca000003 	bgt	4e3c94 <_ZN3Car4stepEv+0x8e4>
  4e3c84:	eebf7a00 	fconsts	s14, #240
  4e3c88:	eef47a47 	fcmps	s15, s14
  4e3c8c:	eef1fa10 	fmstat
  4e3c90:	4ef07a47 	fcpysmi	s15, s14
  4e3c94:	ee170a90 	fmrs	r0, s15
  4e3c98:	ebfa338d 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  4e3c9c:	ed9d6a24 	flds	s12, [sp, #144]
  4e3ca0:	e5943000 	ldr	r3, [r4]
  4e3ca4:	e58402d8 	str	r0, [r4, #728]
  4e3ca8:	eddd7a30 	flds	s15, [sp, #192]
  4e3cac:	ee667a27 	fmuls	s15, s12, s15
  4e3cb0:	eddd6a23 	flds	s13, [sp, #140]
  4e3cb4:	eddd5a2f 	flds	s11, [sp, #188]
  4e3cb8:	ed9d7a25 	flds	s14, [sp, #148]
  4e3cbc:	ee467aa5 	fmacs	s15, s13, s11
  4e3cc0:	eddd5a31 	flds	s11, [sp, #196]
  4e3cc4:	ee477a25 	fmacs	s15, s14, s11
  4e3cc8:	eef57ac0 	fcmpezs	s15
  4e3ccc:	eef1fa10 	fmstat
  4e3cd0:	4dd47ab5 	fldsmi	s15, [r4, #724]
  4e3cd4:	4ef17a67 	fnegsmi	s15, s15
  4e3cd8:	4dc47ab5 	fstsmi	s15, [r4, #724]
  4e3cdc:	eddd7a2d 	flds	s15, [sp, #180]
  4e3ce0:	ee667a27 	fmuls	s15, s12, s15
  4e3ce4:	ed9d6a2c 	flds	s12, [sp, #176]
  4e3ce8:	ee467a86 	fmacs	s15, s13, s12
  4e3cec:	eddd6a2e 	flds	s13, [sp, #184]
  4e3cf0:	ee477a26 	fmacs	s15, s14, s13
  4e3cf4:	eef57ac0 	fcmpezs	s15
  4e3cf8:	eef1fa10 	fmstat
  4e3cfc:	4e060a90 	fmsrmi	s13, r0
  4e3d00:	4ef17a66 	fnegsmi	s15, s13
  4e3d04:	e1a00004 	mov	r0, r4
  4e3d08:	4dc47ab6 	fstsmi	s15, [r4, #728]
  4e3d0c:	e1a0e00f 	mov	lr, pc
  4e3d10:	e593f098 	ldr	pc, [r3, #152]
  4e3d14:	e3500000 	cmp	r0, #0	; 0x0
  4e3d18:	1a0000bc 	bne	4e4010 <_ZN3Car4stepEv+0xc60>
  4e3d1c:	e59432e0 	ldr	r3, [r4, #736]
  4e3d20:	edd37a23 	flds	s15, [r3, #140]
  4e3d24:	edd36a0f 	flds	s13, [r3, #60]
  4e3d28:	ee766aa7 	fadds	s13, s13, s15
  4e3d2c:	ed937a37 	flds	s14, [r3, #220]
  4e3d30:	edd37a4b 	flds	s15, [r3, #300]
  4e3d34:	e59430dc 	ldr	r3, [r4, #220]
  4e3d38:	e3a07000 	mov	r7, #0	; 0x0
  4e3d3c:	e28d1080 	add	r1, sp, #128	; 0x80
  4e3d40:	e28d5040 	add	r5, sp, #64	; 0x40
  4e3d44:	e1a00003 	mov	r0, r3
  4e3d48:	e5933000 	ldr	r3, [r3]
  4e3d4c:	e59330a8 	ldr	r3, [r3, #168]
  4e3d50:	e58d7080 	str	r7, [sp, #128]
  4e3d54:	ee367a87 	fadds	s14, s13, s14
  4e3d58:	e58d7084 	str	r7, [sp, #132]
  4e3d5c:	ee377a27 	fadds	s14, s14, s15
  4e3d60:	eef57a00 	fconsts	s15, #80
  4e3d64:	ee677a27 	fmuls	s15, s14, s15
  4e3d68:	edcd7a22 	fsts	s15, [sp, #136]
  4e3d6c:	e12fff33 	blx	r3
  4e3d70:	e59412d4 	ldr	r1, [r4, #724]
  4e3d74:	e59422d8 	ldr	r2, [r4, #728]
  4e3d78:	e1a03007 	mov	r3, r7
  4e3d7c:	e59460dc 	ldr	r6, [r4, #220]
  4e3d80:	e1a00005 	mov	r0, r5
  4e3d84:	e2211102 	eor	r1, r1, #-2147483648	; 0x80000000
  4e3d88:	e596c000 	ldr	ip, [r6]
  4e3d8c:	e2222102 	eor	r2, r2, #-2147483648	; 0x80000000
  4e3d90:	e59c70a0 	ldr	r7, [ip, #160]
  4e3d94:	ebfefbcd 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4e3d98:	e1a00006 	mov	r0, r6
  4e3d9c:	e1a01005 	mov	r1, r5
  4e3da0:	e12fff37 	blx	r7
  4e3da4:	e5946150 	ldr	r6, [r4, #336]
  4e3da8:	e3560000 	cmp	r6, #0	; 0x0
  4e3dac:	0a000014 	beq	4e3e04 <_ZN3Car4stepEv+0xa54>
  4e3db0:	e59430dc 	ldr	r3, [r4, #220]
  4e3db4:	e5962000 	ldr	r2, [r6]
  4e3db8:	e1a00003 	mov	r0, r3
  4e3dbc:	e5933000 	ldr	r3, [r3]
  4e3dc0:	e59250a8 	ldr	r5, [r2, #168]
  4e3dc4:	e1a0e00f 	mov	lr, pc
  4e3dc8:	e593f0a4 	ldr	pc, [r3, #164]
  4e3dcc:	e1a01000 	mov	r1, r0
  4e3dd0:	e1a00006 	mov	r0, r6
  4e3dd4:	e12fff35 	blx	r5
  4e3dd8:	e5946150 	ldr	r6, [r4, #336]
  4e3ddc:	e59430dc 	ldr	r3, [r4, #220]
  4e3de0:	e5962000 	ldr	r2, [r6]
  4e3de4:	e1a00003 	mov	r0, r3
  4e3de8:	e5933000 	ldr	r3, [r3]
  4e3dec:	e59250a0 	ldr	r5, [r2, #160]
  4e3df0:	e1a0e00f 	mov	lr, pc
  4e3df4:	e593f09c 	ldr	pc, [r3, #156]
  4e3df8:	e1a01000 	mov	r1, r0
  4e3dfc:	e1a00006 	mov	r0, r6
  4e3e00:	e12fff35 	blx	r5
  4e3e04:	e59432dc 	ldr	r3, [r4, #732]
  4e3e08:	e3530000 	cmp	r3, #0	; 0x0
  4e3e0c:	da000020 	ble	4e3e94 <_ZN3Car4stepEv+0xae4>
  4e3e10:	e3a05000 	mov	r5, #0	; 0x0
  4e3e14:	e28d7068 	add	r7, sp, #104	; 0x68
  4e3e18:	e1a06005 	mov	r6, r5
  4e3e1c:	ed9f8aea 	flds	s16, [pc, #936]
  4e3e20:	e5942488 	ldr	r2, [r4, #1160]
  4e3e24:	ee062a90 	fmsr	s13, r2
  4e3e28:	eef86a66 	fuitos	s13, s13
  4e3e2c:	e59432e0 	ldr	r3, [r4, #736]
  4e3e30:	e1a01007 	mov	r1, r7
  4e3e34:	e2866001 	add	r6, r6, #1	; 0x1
  4e3e38:	e0832005 	add	r2, r3, r5
  4e3e3c:	edd27a0a 	flds	s15, [r2, #40]
  4e3e40:	e7933005 	ldr	r3, [r3, r5]
  4e3e44:	ed927a06 	flds	s14, [r2, #24]
  4e3e48:	e2855050 	add	r5, r5, #80	; 0x50
  4e3e4c:	e1a00003 	mov	r0, r3
  4e3e50:	e5933000 	ldr	r3, [r3]
  4e3e54:	ee766aa7 	fadds	s13, s13, s15
  4e3e58:	e59330a8 	ldr	r3, [r3, #168]
  4e3e5c:	ed8d7a1a 	fsts	s14, [sp, #104]
  4e3e60:	edd27a07 	flds	s15, [r2, #28]
  4e3e64:	edcd7a1b 	fsts	s15, [sp, #108]
  4e3e68:	ed926a08 	flds	s12, [r2, #32]
  4e3e6c:	ee377a08 	fadds	s14, s14, s16
  4e3e70:	ee766a86 	fadds	s13, s13, s12
  4e3e74:	ed8d7a1a 	fsts	s14, [sp, #104]
  4e3e78:	ee777a88 	fadds	s15, s15, s16
  4e3e7c:	edcd6a1c 	fsts	s13, [sp, #112]
  4e3e80:	edcd7a1b 	fsts	s15, [sp, #108]
  4e3e84:	e12fff33 	blx	r3
  4e3e88:	e59432dc 	ldr	r3, [r4, #732]
  4e3e8c:	e1530006 	cmp	r3, r6
  4e3e90:	caffffe2 	bgt	4e3e20 <_ZN3Car4stepEv+0xa70>
  4e3e94:	e28d505c 	add	r5, sp, #92	; 0x5c
  4e3e98:	e1a01004 	mov	r1, r4
  4e3e9c:	e1a00005 	mov	r0, r5
  4e3ea0:	e5943000 	ldr	r3, [r4]
  4e3ea4:	e1a0e00f 	mov	lr, pc
  4e3ea8:	e593f06c 	ldr	pc, [r3, #108]
  4e3eac:	eef07a08 	fconsts	s15, #8
  4e3eb0:	ed947a67 	flds	s14, [r4, #412]
  4e3eb4:	e59430e0 	ldr	r3, [r4, #224]
  4e3eb8:	e1a01005 	mov	r1, r5
  4e3ebc:	eddf8ac2 	flds	s17, [pc, #776]
  4e3ec0:	e1a00003 	mov	r0, r3
  4e3ec4:	e28d7010 	add	r7, sp, #16	; 0x10
  4e3ec8:	e1a0500d 	mov	r5, sp
  4e3ecc:	ee777a27 	fadds	s15, s14, s15
  4e3ed0:	edcd7a19 	fsts	s15, [sp, #100]
  4e3ed4:	e5933000 	ldr	r3, [r3]
  4e3ed8:	e1a0e00f 	mov	lr, pc
  4e3edc:	e593f0a8 	ldr	pc, [r3, #168]
  4e3ee0:	eef77a00 	fconsts	s15, #112
  4e3ee4:	e594302c 	ldr	r3, [r4, #44]
  4e3ee8:	edcd8a08 	fsts	s17, [sp, #32]
  4e3eec:	edcd8a09 	fsts	s17, [sp, #36]
  4e3ef0:	edcd8a0a 	fsts	s17, [sp, #40]
  4e3ef4:	edcd8a04 	fsts	s17, [sp, #16]
  4e3ef8:	edcd8a05 	fsts	s17, [sp, #20]
  4e3efc:	edcd8a06 	fsts	s17, [sp, #24]
  4e3f00:	edcd8a14 	fsts	s17, [sp, #80]
  4e3f04:	edcd8a15 	fsts	s17, [sp, #84]
  4e3f08:	e28d1050 	add	r1, sp, #80	; 0x50
  4e3f0c:	e1a00007 	mov	r0, r7
  4e3f10:	edcd7a16 	fsts	s15, [sp, #88]
  4e3f14:	edcd7a0b 	fsts	s15, [sp, #44]
  4e3f18:	edcd7a07 	fsts	s15, [sp, #28]
  4e3f1c:	e5932094 	ldr	r2, [r3, #148]
  4e3f20:	e2822028 	add	r2, r2, #40	; 0x28
  4e3f24:	ebfa9508 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  4e3f28:	ed947ab4 	flds	s14, [r4, #720]
  4e3f2c:	eddf7aa7 	flds	s15, [pc, #668]
  4e3f30:	ee277a27 	fmuls	s14, s14, s15
  4e3f34:	eef67a00 	fconsts	s15, #96
  4e3f38:	ee278a27 	fmuls	s16, s14, s15
  4e3f3c:	ee180a10 	fmrs	r0, s16
  4e3f40:	ebfa34c0 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4e3f44:	ee090a10 	fmsr	s18, r0
  4e3f48:	ee180a10 	fmrs	r0, s16
  4e3f4c:	ebfa33d0 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4e3f50:	ee298a28 	fmuls	s16, s18, s17
  4e3f54:	e59460e0 	ldr	r6, [r4, #224]
  4e3f58:	ed8d9a0a 	fsts	s18, [sp, #40]
  4e3f5c:	e1a01007 	mov	r1, r7
  4e3f60:	e28d2020 	add	r2, sp, #32	; 0x20
  4e3f64:	ed8d8a09 	fsts	s16, [sp, #36]
  4e3f68:	ed8d8a08 	fsts	s16, [sp, #32]
  4e3f6c:	e58d002c 	str	r0, [sp, #44]
  4e3f70:	e1a0000d 	mov	r0, sp
  4e3f74:	e5963000 	ldr	r3, [r6]
  4e3f78:	e59370a0 	ldr	r7, [r3, #160]
  4e3f7c:	ebfefc64 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4e3f80:	e1a00006 	mov	r0, r6
  4e3f84:	e1a0100d 	mov	r1, sp
  4e3f88:	e12fff37 	blx	r7
  4e3f8c:	e59432dc 	ldr	r3, [r4, #732]
  4e3f90:	e3530000 	cmp	r3, #0	; 0x0
  4e3f94:	da000009 	ble	4e3fc0 <_ZN3Car4stepEv+0xc10>
  4e3f98:	e3a03000 	mov	r3, #0	; 0x0
  4e3f9c:	e1a02003 	mov	r2, r3
  4e3fa0:	e59412e0 	ldr	r1, [r4, #736]
  4e3fa4:	e2822001 	add	r2, r2, #1	; 0x1
  4e3fa8:	e0811003 	add	r1, r1, r3
  4e3fac:	edc18a09 	fsts	s17, [r1, #36]
  4e3fb0:	e59412dc 	ldr	r1, [r4, #732]
  4e3fb4:	e2833050 	add	r3, r3, #80	; 0x50
  4e3fb8:	e1510002 	cmp	r1, r2
  4e3fbc:	cafffff7 	bgt	4e3fa0 <_ZN3Car4stepEv+0xbf0>
  4e3fc0:	e5943024 	ldr	r3, [r4, #36]
  4e3fc4:	e3530000 	cmp	r3, #0	; 0x0
  4e3fc8:	0a00000a 	beq	4e3ff8 <_ZN3Car4stepEv+0xc48>
  4e3fcc:	e594309c 	ldr	r3, [r4, #156]
  4e3fd0:	e3530000 	cmp	r3, #0	; 0x0
  4e3fd4:	0a000007 	beq	4e3ff8 <_ZN3Car4stepEv+0xc48>
  4e3fd8:	e59430dc 	ldr	r3, [r4, #220]
  4e3fdc:	e1a00003 	mov	r0, r3
  4e3fe0:	e5933000 	ldr	r3, [r3]
  4e3fe4:	e1a0e00f 	mov	lr, pc
  4e3fe8:	e593f050 	ldr	pc, [r3, #80]
  4e3fec:	e1a01000 	mov	r1, r0
  4e3ff0:	e28400a0 	add	r0, r4, #160	; 0xa0
  4e3ff4:	ebfc0065 	bl	3e4190 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE>
  4e3ff8:	eddf7a73 	flds	s15, [pc, #460]
  4e3ffc:	ee173a90 	fmrs	r3, s15
  4e4000:	e5843524 	str	r3, [r4, #1316]
  4e4004:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  4e4008:	ecbd8b08 	vldmia	sp!, {d8-d11}
  4e400c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4e4010:	e59430dc 	ldr	r3, [r4, #220]
  4e4014:	e3a07000 	mov	r7, #0	; 0x0
  4e4018:	e28d1074 	add	r1, sp, #116	; 0x74
  4e401c:	e28d5030 	add	r5, sp, #48	; 0x30
  4e4020:	e1a00003 	mov	r0, r3
  4e4024:	e5933000 	ldr	r3, [r3]
  4e4028:	e59330a8 	ldr	r3, [r3, #168]
  4e402c:	e58d7074 	str	r7, [sp, #116]
  4e4030:	e58d7078 	str	r7, [sp, #120]
  4e4034:	e58d707c 	str	r7, [sp, #124]
  4e4038:	e12fff33 	blx	r3
  4e403c:	e59460dc 	ldr	r6, [r4, #220]
  4e4040:	e1a01007 	mov	r1, r7
  4e4044:	e1a00005 	mov	r0, r5
  4e4048:	e1a02007 	mov	r2, r7
  4e404c:	e1a03007 	mov	r3, r7
  4e4050:	e596c000 	ldr	ip, [r6]
  4e4054:	eaffff4d 	b	4e3d90 <_ZN3Car4stepEv+0x9e0>
  4e4058:	e5943000 	ldr	r3, [r4]
  4e405c:	e1a00004 	mov	r0, r4
  4e4060:	e1a0e00f 	mov	lr, pc
  4e4064:	e593f158 	ldr	pc, [r3, #344]
  4e4068:	e3500000 	cmp	r0, #0	; 0x0
  4e406c:	1afffcee 	bne	4e342c <_ZN3Car4stepEv+0x7c>
  4e4070:	e59437d0 	ldr	r3, [r4, #2000]
  4e4074:	e3530000 	cmp	r3, #0	; 0x0
  4e4078:	dafffcfb 	ble	4e346c <_ZN3Car4stepEv+0xbc>
  4e407c:	e59427dc 	ldr	r2, [r4, #2012]
  4e4080:	e5920000 	ldr	r0, [r2]
  4e4084:	e3500000 	cmp	r0, #0	; 0x0
  4e4088:	0afffce8 	beq	4e3430 <_ZN3Car4stepEv+0x80>
  4e408c:	e5902884 	ldr	r2, [r0, #2180]
  4e4090:	e3520000 	cmp	r2, #0	; 0x0
  4e4094:	0afffce5 	beq	4e3430 <_ZN3Car4stepEv+0x80>
  4e4098:	e30028b8 	movw	r2, #2232	; 0x8b8
  4e409c:	e3a08c01 	mov	r8, #256	; 0x100
  4e40a0:	e3a09000 	mov	r9, #0	; 0x0
  4e40a4:	e180a0d2 	ldrd	sl, [r0, r2]
  4e40a8:	e00a6008 	and	r6, sl, r8
  4e40ac:	e00b7009 	and	r7, fp, r9
  4e40b0:	e3560c01 	cmp	r6, #256	; 0x100
  4e40b4:	1afffcdd 	bne	4e3430 <_ZN3Car4stepEv+0x80>
  4e40b8:	e3570000 	cmp	r7, #0	; 0x0
  4e40bc:	1afffcdb 	bne	4e3430 <_ZN3Car4stepEv+0x80>
  4e40c0:	e59029c0 	ldr	r2, [r0, #2496]
  4e40c4:	e3520000 	cmp	r2, #0	; 0x0
  4e40c8:	1afffcd8 	bne	4e3430 <_ZN3Car4stepEv+0x80>
  4e40cc:	e5d4350c 	ldrb	r3, [r4, #1292]
  4e40d0:	e3530000 	cmp	r3, #0	; 0x0
  4e40d4:	02842e51 	addeq	r2, r4, #1296	; 0x510
  4e40d8:	0dd27a00 	fldseq	s15, [r2]
  4e40dc:	0ef17a67 	fnegseq	s15, s15
  4e40e0:	15941510 	ldrne	r1, [r4, #1296]
  4e40e4:	e59026ac 	ldr	r2, [r0, #1708]
  4e40e8:	0e171a90 	fmrseq	r1, s15
  4e40ec:	eb0250a5 	bl	578388 <_ZN9Character4leanEff>
  4e40f0:	eafffccd 	b	4e342c <_ZN3Car4stepEv+0x7c>
  4e40f4:	e59f30d8 	ldr	r3, [pc, #216]	; 4e41d4 <_ZN3Car4stepEv+0xe24>
  4e40f8:	e79f3003 	ldr	r3, [pc, r3]
  4e40fc:	ed938a00 	flds	s16, [r3]
  4e4100:	eafffcc3 	b	4e3414 <_ZN3Car4stepEv+0x64>
  4e4104:	e59f00cc 	ldr	r0, [pc, #204]	; 4e41d8 <_ZN3Car4stepEv+0xe28>
  4e4108:	e3a010a6 	mov	r1, #166	; 0xa6
  4e410c:	e59f20c8 	ldr	r2, [pc, #200]	; 4e41dc <_ZN3Car4stepEv+0xe2c>
  4e4110:	e59f30c8 	ldr	r3, [pc, #200]	; 4e41e0 <_ZN3Car4stepEv+0xe30>
  4e4114:	e08f0000 	add	r0, pc, r0
  4e4118:	e08f2002 	add	r2, pc, r2
  4e411c:	e08f3003 	add	r3, pc, r3
  4e4120:	ebfa3496 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e4124:	e5943024 	ldr	r3, [r4, #36]
  4e4128:	eafffe4d 	b	4e3a64 <_ZN3Car4stepEv+0x6b4>
  4e412c:	e59f00b0 	ldr	r0, [pc, #176]	; 4e41e4 <_ZN3Car4stepEv+0xe34>
  4e4130:	e3a010a6 	mov	r1, #166	; 0xa6
  4e4134:	e59f20ac 	ldr	r2, [pc, #172]	; 4e41e8 <_ZN3Car4stepEv+0xe38>
  4e4138:	e59f30ac 	ldr	r3, [pc, #172]	; 4e41ec <_ZN3Car4stepEv+0xe3c>
  4e413c:	e08f0000 	add	r0, pc, r0
  4e4140:	e08f2002 	add	r2, pc, r2
  4e4144:	e08f3003 	add	r3, pc, r3
  4e4148:	ebfa348c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e414c:	e5943024 	ldr	r3, [r4, #36]
  4e4150:	eafffe2a 	b	4e3a00 <_ZN3Car4stepEv+0x650>
  4e4154:	e59f0094 	ldr	r0, [pc, #148]	; 4e41f0 <_ZN3Car4stepEv+0xe40>
  4e4158:	e3a010a6 	mov	r1, #166	; 0xa6
  4e415c:	e59f2090 	ldr	r2, [pc, #144]	; 4e41f4 <_ZN3Car4stepEv+0xe44>
  4e4160:	e59f3090 	ldr	r3, [pc, #144]	; 4e41f8 <_ZN3Car4stepEv+0xe48>
  4e4164:	e08f0000 	add	r0, pc, r0
  4e4168:	e08f2002 	add	r2, pc, r2
  4e416c:	e08f3003 	add	r3, pc, r3
  4e4170:	ebfa3482 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e4174:	e5943024 	ldr	r3, [r4, #36]
  4e4178:	eafffe0c 	b	4e39b0 <_ZN3Car4stepEv+0x600>
  4e417c:	e59f0078 	ldr	r0, [pc, #120]	; 4e41fc <_ZN3Car4stepEv+0xe4c>
  4e4180:	e3a010a6 	mov	r1, #166	; 0xa6
  4e4184:	e59f2074 	ldr	r2, [pc, #116]	; 4e4200 <_ZN3Car4stepEv+0xe50>
  4e4188:	e59f3074 	ldr	r3, [pc, #116]	; 4e4204 <_ZN3Car4stepEv+0xe54>
  4e418c:	e08f0000 	add	r0, pc, r0
  4e4190:	e08f2002 	add	r2, pc, r2
  4e4194:	e08f3003 	add	r3, pc, r3
  4e4198:	ebfa3478 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e419c:	e5943024 	ldr	r3, [r4, #36]
  4e41a0:	eafffde9 	b	4e394c <_ZN3Car4stepEv+0x59c>
  4e41a4:	e59f005c 	ldr	r0, [pc, #92]	; 4e4208 <_ZN3Car4stepEv+0xe58>
  4e41a8:	e3a010a6 	mov	r1, #166	; 0xa6
  4e41ac:	e59f2058 	ldr	r2, [pc, #88]	; 4e420c <_ZN3Car4stepEv+0xe5c>
  4e41b0:	e59f3058 	ldr	r3, [pc, #88]	; 4e4210 <_ZN3Car4stepEv+0xe60>
  4e41b4:	e08f0000 	add	r0, pc, r0
  4e41b8:	e08f2002 	add	r2, pc, r2
  4e41bc:	e08f3003 	add	r3, pc, r3
  4e41c0:	ebfa346e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e41c4:	e5943024 	ldr	r3, [r4, #36]
  4e41c8:	eafffdc5 	b	4e38e4 <_ZN3Car4stepEv+0x534>
  4e41cc:	00000000 	.word	0x00000000
  4e41d0:	3c8efa35 	.word	0x3c8efa35
  4e41d4:	009a4348 	.word	0x009a4348
  4e41d8:	00845c80 	.word	0x00845c80
  4e41dc:	00860968 	.word	0x00860968
  4e41e0:	00845cb4 	.word	0x00845cb4
  4e41e4:	00845c58 	.word	0x00845c58
  4e41e8:	00860940 	.word	0x00860940
  4e41ec:	00845c8c 	.word	0x00845c8c
  4e41f0:	00845c30 	.word	0x00845c30
  4e41f4:	00860918 	.word	0x00860918
  4e41f8:	00845c64 	.word	0x00845c64
  4e41fc:	00845c08 	.word	0x00845c08
  4e4200:	008608f0 	.word	0x008608f0
  4e4204:	00845c3c 	.word	0x00845c3c
  4e4208:	00845be0 	.word	0x00845be0
  4e420c:	008608c8 	.word	0x008608c8
  4e4210:	00845c14 	.word	0x00845c14
  4e4214:	00845b4c 	.word	0x00845b4c
  4e4218:	00860834 	.word	0x00860834
  4e421c:	00845b80 	.word	0x00845b80
  4e4220:	00845b24 	.word	0x00845b24
  4e4224:	0086080c 	.word	0x0086080c
  4e4228:	00845b58 	.word	0x00845b58
  4e422c:	00845afc 	.word	0x00845afc
  4e4230:	008607e4 	.word	0x008607e4
  4e4234:	00845b30 	.word	0x00845b30
  4e4238:	e51f002c 	ldr	r0, [pc, #-44]	; 4e4214 <_ZN3Car4stepEv+0xe64>
  4e423c:	e3a010a6 	mov	r1, #166	; 0xa6
  4e4240:	e51f2030 	ldr	r2, [pc, #-48]	; 4e4218 <_ZN3Car4stepEv+0xe68>
  4e4244:	e51f3030 	ldr	r3, [pc, #-48]	; 4e421c <_ZN3Car4stepEv+0xe6c>
  4e4248:	e08f0000 	add	r0, pc, r0
  4e424c:	e08f2002 	add	r2, pc, r2
  4e4250:	e08f3003 	add	r3, pc, r3
  4e4254:	ebfa3449 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e4258:	e5943024 	ldr	r3, [r4, #36]
  4e425c:	eafffd87 	b	4e3880 <_ZN3Car4stepEv+0x4d0>
  4e4260:	e51f0048 	ldr	r0, [pc, #-72]	; 4e4220 <_ZN3Car4stepEv+0xe70>
  4e4264:	e3a010a6 	mov	r1, #166	; 0xa6
  4e4268:	e51f204c 	ldr	r2, [pc, #-76]	; 4e4224 <_ZN3Car4stepEv+0xe74>
  4e426c:	e51f304c 	ldr	r3, [pc, #-76]	; 4e4228 <_ZN3Car4stepEv+0xe78>
  4e4270:	e08f0000 	add	r0, pc, r0
  4e4274:	e08f2002 	add	r2, pc, r2
  4e4278:	e08f3003 	add	r3, pc, r3
  4e427c:	ebfa343f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e4280:	e5943024 	ldr	r3, [r4, #36]
  4e4284:	eafffd5d 	b	4e3800 <_ZN3Car4stepEv+0x450>
  4e4288:	e51f0064 	ldr	r0, [pc, #-100]	; 4e422c <_ZN3Car4stepEv+0xe7c>
  4e428c:	e3a010a6 	mov	r1, #166	; 0xa6
  4e4290:	e51f2068 	ldr	r2, [pc, #-104]	; 4e4230 <_ZN3Car4stepEv+0xe80>
  4e4294:	e51f3068 	ldr	r3, [pc, #-104]	; 4e4234 <_ZN3Car4stepEv+0xe84>
  4e4298:	e08f0000 	add	r0, pc, r0
  4e429c:	e08f2002 	add	r2, pc, r2
  4e42a0:	e08f3003 	add	r3, pc, r3
  4e42a4:	ebfa3435 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e42a8:	e5943024 	ldr	r3, [r4, #36]
  4e42ac:	eafffd3a 	b	4e379c <_ZN3Car4stepEv+0x3ec>
