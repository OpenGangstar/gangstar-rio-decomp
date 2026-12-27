/* _ZN12FollowCamera6updateEf
 * FollowCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20191
 * Address: 0x00506370  Size: 0x5ec
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 20191
 * Status: analysis listing
 */

00506370 <_ZN12FollowCamera6updateEf>:
  506370:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  506374:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  506378:	e5903004 	ldr	r3, [r0, #4]
  50637c:	e1a04000 	mov	r4, r0
  506380:	e24dd0fc 	sub	sp, sp, #252	; 0xfc
  506384:	e1a00003 	mov	r0, r3
  506388:	e59f5300 	ldr	r5, [pc, #768]	; 506690 <_ZN12FollowCamera6updateEf+0x320>
  50638c:	e5933000 	ldr	r3, [r3]
  506390:	e1a0e00f 	mov	lr, pc
  506394:	e593f068 	ldr	pc, [r3, #104]
  506398:	e08f5005 	add	r5, pc, r5
  50639c:	e3500000 	cmp	r0, #0	; 0x0
  5063a0:	03a03001 	moveq	r3, #1	; 0x1
  5063a4:	05c43050 	strbeq	r3, [r4, #80]
  5063a8:	0a0000b2 	beq	506678 <_ZN12FollowCamera6updateEf+0x308>
  5063ac:	e5d43050 	ldrb	r3, [r4, #80]
  5063b0:	e3530000 	cmp	r3, #0	; 0x0
  5063b4:	1a00013e 	bne	5068b4 <_ZN12FollowCamera6updateEf+0x544>
  5063b8:	e5d43020 	ldrb	r3, [r4, #32]
  5063bc:	e3530000 	cmp	r3, #0	; 0x0
  5063c0:	0a000127 	beq	506864 <_ZN12FollowCamera6updateEf+0x4f4>
  5063c4:	e5943004 	ldr	r3, [r4, #4]
  5063c8:	e3530000 	cmp	r3, #0	; 0x0
  5063cc:	0a0000a9 	beq	506678 <_ZN12FollowCamera6updateEf+0x308>
  5063d0:	e28d700c 	add	r7, sp, #12	; 0xc
  5063d4:	e3a06000 	mov	r6, #0	; 0x0
  5063d8:	e1a00007 	mov	r0, r7
  5063dc:	e5cd604c 	strb	r6, [sp, #76]
  5063e0:	ebfbba6a 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  5063e4:	e59f22a8 	ldr	r2, [pc, #680]	; 506694 <_ZN12FollowCamera6updateEf+0x324>
  5063e8:	e5943040 	ldr	r3, [r4, #64]
  5063ec:	e1a01007 	mov	r1, r7
  5063f0:	e5cd604c 	strb	r6, [sp, #76]
  5063f4:	e7952002 	ldr	r2, [r5, r2]
  5063f8:	edd27a00 	flds	s15, [r2]
  5063fc:	eef17a67 	fnegs	s15, s15
  506400:	e59f2290 	ldr	r2, [pc, #656]	; 506698 <_ZN12FollowCamera6updateEf+0x328>
  506404:	e7952002 	ldr	r2, [r5, r2]
  506408:	ed927a00 	flds	s14, [r2]
  50640c:	edcd7a10 	fsts	s15, [sp, #64]
  506410:	ed8d7a11 	fsts	s14, [sp, #68]
  506414:	e5930000 	ldr	r0, [r3]
  506418:	eb064689 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  50641c:	e5943004 	ldr	r3, [r4, #4]
  506420:	e3a01001 	mov	r1, #1	; 0x1
  506424:	e5930024 	ldr	r0, [r3, #36]
  506428:	eb064a34 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  50642c:	ebfa11b1 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  506430:	e59030bc 	ldr	r3, [r0, #188]
  506434:	e5d3606a 	ldrb	r6, [r3, #106]
  506438:	e3560000 	cmp	r6, #0	; 0x0
  50643c:	0a00009b 	beq	5066b0 <_ZN12FollowCamera6updateEf+0x340>
  506440:	e28d00ec 	add	r0, sp, #236	; 0xec
  506444:	e5941040 	ldr	r1, [r4, #64]
  506448:	ebfa2859 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50644c:	eddd7a3d 	flds	s15, [sp, #244]
  506450:	e28d0074 	add	r0, sp, #116	; 0x74
  506454:	edc47a13 	fsts	s15, [r4, #76]
  506458:	edd47a16 	flds	s15, [r4, #88]
  50645c:	edcd7a1e 	fsts	s15, [sp, #120]
  506460:	edd47a15 	flds	s15, [r4, #84]
  506464:	edcd7a1d 	fsts	s15, [sp, #116]
  506468:	eddf7a8f 	flds	s15, [pc, #572]
  50646c:	edcd7a1f 	fsts	s15, [sp, #124]
  506470:	ebfbb8d8 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  506474:	ed947a16 	flds	s14, [r4, #88]
  506478:	eddd7a1e 	flds	s15, [sp, #120]
  50647c:	ee677a27 	fmuls	s15, s14, s15
  506480:	ed946a15 	flds	s12, [r4, #84]
  506484:	ed9d7a1d 	flds	s14, [sp, #116]
  506488:	edd46a17 	flds	s13, [r4, #92]
  50648c:	ee467a07 	fmacs	s15, s12, s14
  506490:	ed9d7a1f 	flds	s14, [sp, #124]
  506494:	ee467a87 	fmacs	s15, s13, s14
  506498:	eeb77a00 	fconsts	s14, #112
  50649c:	eef47ac7 	fcmpes	s15, s14
  5064a0:	eef1fa10 	fmstat
  5064a4:	cef07a47 	fcpysgt	s15, s14
  5064a8:	ca000003 	bgt	5064bc <_ZN12FollowCamera6updateEf+0x14c>
  5064ac:	eebf7a00 	fconsts	s14, #240
  5064b0:	eef47a47 	fcmps	s15, s14
  5064b4:	eef1fa10 	fmstat
  5064b8:	4ef07a47 	fcpysmi	s15, s14
  5064bc:	eeb75ae7 	fcvtds	d5, s15
  5064c0:	ec510b15 	vmov	r0, r1, d5
  5064c4:	ebf9aaa2 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  5064c8:	edd47a17 	flds	s15, [r4, #92]
  5064cc:	eef57ac0 	fcmpezs	s15
  5064d0:	ed9f7b6c 	vldr	d7, [pc, #432]	; 506688 <_ZN12FollowCamera6updateEf+0x318>
  5064d4:	e59f31c0 	ldr	r3, [pc, #448]	; 50669c <_ZN12FollowCamera6updateEf+0x32c>
  5064d8:	eef1fa10 	fmstat
  5064dc:	e7953003 	ldr	r3, [r5, r3]
  5064e0:	ec410b16 	vmov	d6, r0, r1
  5064e4:	ee267b07 	fmuld	d7, d6, d7
  5064e8:	eef78bc7 	fcvtsd	s17, d7
  5064ec:	edd47a0c 	flds	s15, [r4, #48]
  5064f0:	4ef18a68 	fnegsmi	s17, s17
  5064f4:	ee788ae7 	fsubs	s17, s17, s15
  5064f8:	edd37a00 	flds	s15, [r3]
  5064fc:	eef48ae7 	fcmpes	s17, s15
  506500:	eef1fa10 	fmstat
  506504:	cef08a67 	fcpysgt	s17, s15
  506508:	ca000005 	bgt	506524 <_ZN12FollowCamera6updateEf+0x1b4>
  50650c:	e59f318c 	ldr	r3, [pc, #396]	; 5066a0 <_ZN12FollowCamera6updateEf+0x330>
  506510:	e7953003 	ldr	r3, [r5, r3]
  506514:	edd37a00 	flds	s15, [r3]
  506518:	eef48a67 	fcmps	s17, s15
  50651c:	eef1fa10 	fmstat
  506520:	4ef08a67 	fcpysmi	s17, s15
  506524:	ed9f7a60 	flds	s14, [pc, #384]
  506528:	ed9d6a1d 	flds	s12, [sp, #116]
  50652c:	eddd7a1e 	flds	s15, [sp, #120]
  506530:	ee467a07 	fmacs	s15, s12, s14
  506534:	ed9d6a1f 	flds	s12, [sp, #124]
  506538:	ee467a07 	fmacs	s15, s12, s14
  50653c:	eef76a00 	fconsts	s13, #112
  506540:	eef47ae6 	fcmpes	s15, s13
  506544:	eef1fa10 	fmstat
  506548:	cef07a66 	fcpysgt	s15, s13
  50654c:	ca000003 	bgt	506560 <_ZN12FollowCamera6updateEf+0x1f0>
  506550:	eebf7a00 	fconsts	s14, #240
  506554:	eef47a47 	fcmps	s15, s14
  506558:	eef1fa10 	fmstat
  50655c:	4ef07a47 	fcpysmi	s15, s14
  506560:	eeb75ae7 	fcvtds	d5, s15
  506564:	e28d60bc 	add	r6, sp, #188	; 0xbc
  506568:	ed9f8a4f 	flds	s16, [pc, #316]
  50656c:	ec510b15 	vmov	r0, r1, d5
  506570:	ebf9aa77 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  506574:	ed9f7a4c 	flds	s14, [pc, #304]
  506578:	eddd6a1e 	flds	s13, [sp, #120]
  50657c:	eddd7a1d 	flds	s15, [sp, #116]
  506580:	ee567a87 	fmscs	s15, s13, s14
  506584:	ed9f6b3f 	vldr	d6, [pc, #252]	; 506688 <_ZN12FollowCamera6updateEf+0x318>
  506588:	e28d30e0 	add	r3, sp, #224	; 0xe0
  50658c:	e58d3000 	str	r3, [sp]
  506590:	ed8d8a2f 	fsts	s16, [sp, #188]
  506594:	ed8d8a31 	fsts	s16, [sp, #196]
  506598:	ed8d8a38 	fsts	s16, [sp, #224]
  50659c:	ed8d8a39 	fsts	s16, [sp, #228]
  5065a0:	ed8d8a3a 	fsts	s16, [sp, #232]
  5065a4:	ee777a87 	fadds	s15, s15, s14
  5065a8:	ec410b15 	vmov	d5, r0, r1
  5065ac:	e1a00006 	mov	r0, r6
  5065b0:	ee259b06 	fmuld	d9, d5, d6
  5065b4:	eeb79bc9 	fcvtsd	s18, d9
  5065b8:	eef47ac7 	fcmpes	s15, s14
  5065bc:	eef77a00 	fconsts	s15, #112
  5065c0:	eef1fa10 	fmstat
  5065c4:	eeb76ae8 	fcvtds	d6, s17
  5065c8:	edcd7a30 	fsts	s15, [sp, #192]
  5065cc:	4eb19a49 	fnegsmi	s18, s18
  5065d0:	ec532b16 	vmov	r2, r3, d6
  5065d4:	eb003979 	bl	514bc0 <_ZN6glitch4core8vector3dIfE10rotateYZByEdRKS2_>
  5065d8:	edd47a0b 	flds	s15, [r4, #44]
  5065dc:	e28d30d4 	add	r3, sp, #212	; 0xd4
  5065e0:	e1a00006 	mov	r0, r6
  5065e4:	e58d3000 	str	r3, [sp]
  5065e8:	ed8d8a35 	fsts	s16, [sp, #212]
  5065ec:	ee399a67 	fsubs	s18, s18, s15
  5065f0:	ed8d8a36 	fsts	s16, [sp, #216]
  5065f4:	ed8d8a37 	fsts	s16, [sp, #220]
  5065f8:	eeb77ac9 	fcvtds	d7, s18
  5065fc:	ec532b17 	vmov	r2, r3, d7
  506600:	eb003996 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  506604:	e1a00006 	mov	r0, r6
  506608:	ebfbb872 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  50660c:	ed9d7a30 	flds	s14, [sp, #192]
  506610:	ed9d6a31 	flds	s12, [sp, #196]
  506614:	eddd6a2f 	flds	s13, [sp, #188]
  506618:	edd47a18 	flds	s15, [r4, #96]
  50661c:	ed848a0c 	fsts	s16, [r4, #48]
  506620:	ed848a0b 	fsts	s16, [r4, #44]
  506624:	ee278a86 	fmuls	s16, s15, s12
  506628:	e59f3074 	ldr	r3, [pc, #116]	; 5066a4 <_ZN12FollowCamera6updateEf+0x334>
  50662c:	ed847a16 	fsts	s14, [r4, #88]
  506630:	edc46a15 	fsts	s13, [r4, #84]
  506634:	ed846a17 	fsts	s12, [r4, #92]
  506638:	e28d00c8 	add	r0, sp, #200	; 0xc8
  50663c:	e7953003 	ldr	r3, [r5, r3]
  506640:	ee279a87 	fmuls	s18, s15, s14
  506644:	ed838a00 	fsts	s16, [r3]
  506648:	e5941040 	ldr	r1, [r4, #64]
  50664c:	ee678aa6 	fmuls	s17, s15, s13
  506650:	ebfa27d7 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  506654:	ed9d7a32 	flds	s14, [sp, #200]
  506658:	eddd7a34 	flds	s15, [sp, #208]
  50665c:	ee788a87 	fadds	s17, s17, s14
  506660:	ed9d7a33 	flds	s14, [sp, #204]
  506664:	ee388a27 	fadds	s16, s16, s15
  506668:	edc48a02 	fsts	s17, [r4, #8]
  50666c:	ee399a07 	fadds	s18, s18, s14
  506670:	ed848a04 	fsts	s16, [r4, #16]
  506674:	ed849a03 	fsts	s18, [r4, #12]
  506678:	e28dd0fc 	add	sp, sp, #252	; 0xfc
  50667c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  506680:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  506684:	e320f000 	nop	{0}
  506688:	00000000 	.word	0x00000000
  50668c:	404ca5dc 	.word	0x404ca5dc
  506690:	0097f10c 	.word	0x0097f10c
  506694:	0000359c 	.word	0x0000359c
  506698:	000019bc 	.word	0x000019bc
  50669c:	00002660 	.word	0x00002660
  5066a0:	00000fc0 	.word	0x00000fc0
  5066a4:	00002b4c 	.word	0x00002b4c
  5066a8:	00000bb0 	.word	0x00000bb0
  5066ac:	00000000 	.word	0x00000000
  5066b0:	e1a00004 	mov	r0, r4
  5066b4:	ebffea54 	bl	50100c <_ZNK6Camera13getPhysicAttrEv>
  5066b8:	e5903094 	ldr	r3, [r0, #148]
  5066bc:	e5933000 	ldr	r3, [r3]
  5066c0:	e3730001 	cmn	r3, #1	; 0x1
  5066c4:	0a00009f 	beq	506948 <_ZN12FollowCamera6updateEf+0x5d8>
  5066c8:	e5941004 	ldr	r1, [r4, #4]
  5066cc:	ed5f7a0a 	flds	s15, [pc, #-40]
  5066d0:	edcd7a31 	fsts	s15, [sp, #196]
  5066d4:	edcd7a2f 	fsts	s15, [sp, #188]
  5066d8:	edcd7a30 	fsts	s15, [sp, #192]
  5066dc:	e3a06002 	mov	r6, #2	; 0x2
  5066e0:	e591304c 	ldr	r3, [r1, #76]
  5066e4:	e3a07000 	mov	r7, #0	; 0x0
  5066e8:	e1c381d8 	ldrd	r8, [r3, #24]
  5066ec:	e0082006 	and	r2, r8, r6
  5066f0:	e0093007 	and	r3, r9, r7
  5066f4:	e1920003 	orrs	r0, r2, r3
  5066f8:	1a000077 	bne	5068dc <_ZN12FollowCamera6updateEf+0x56c>
  5066fc:	e5943000 	ldr	r3, [r4]
  506700:	e1a00004 	mov	r0, r4
  506704:	e1a0e00f 	mov	lr, pc
  506708:	e593f008 	ldr	pc, [r3, #8]
  50670c:	e28d608c 	add	r6, sp, #140	; 0x8c
  506710:	e5941040 	ldr	r1, [r4, #64]
  506714:	e1a07000 	mov	r7, r0
  506718:	e1a00006 	mov	r0, r6
  50671c:	ebfa27a4 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  506720:	e1a01007 	mov	r1, r7
  506724:	e1a02006 	mov	r2, r6
  506728:	e28d0080 	add	r0, sp, #128	; 0x80
  50672c:	ebfbb84f 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  506730:	eddd7a20 	flds	s15, [sp, #128]
  506734:	edcd7a2f 	fsts	s15, [sp, #188]
  506738:	eddd7a21 	flds	s15, [sp, #132]
  50673c:	edcd7a30 	fsts	s15, [sp, #192]
  506740:	e28d00bc 	add	r0, sp, #188	; 0xbc
  506744:	ed5f7a28 	flds	s15, [pc, #-160]
  506748:	edcd7a31 	fsts	s15, [sp, #196]
  50674c:	ebfbb821 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  506750:	e51f30b4 	ldr	r3, [pc, #-180]	; 5066a4 <_ZN12FollowCamera6updateEf+0x334>
  506754:	e7953003 	ldr	r3, [r5, r3]
  506758:	edd38a00 	flds	s17, [r3]
  50675c:	eeb76ae8 	fcvtds	d6, s17
  506760:	e51f30c0 	ldr	r3, [pc, #-192]	; 5066a8 <_ZN12FollowCamera6updateEf+0x338>
  506764:	e7953003 	ldr	r3, [r5, r3]
  506768:	ed937a00 	flds	s14, [r3]
  50676c:	ee266b06 	fmuld	d6, d6, d6
  506770:	eeb77ac7 	fcvtds	d7, s14
  506774:	ee176b07 	fmscd	d6, d7, d7
  506778:	eeb17bc6 	fsqrtd	d7, d6
  50677c:	eeb47b47 	fcmpd	d7, d7
  506780:	eef1fa10 	fmstat
  506784:	0a000002 	beq	506794 <_ZN12FollowCamera6updateEf+0x424>
  506788:	ec510b16 	vmov	r0, r1, d6
  50678c:	ebf9a855 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  506790:	ec410b17 	vmov	d7, r0, r1
  506794:	eeb78bc7 	fcvtsd	s16, d7
  506798:	e28d0068 	add	r0, sp, #104	; 0x68
  50679c:	e5941040 	ldr	r1, [r4, #64]
  5067a0:	e2846054 	add	r6, r4, #84	; 0x54
  5067a4:	ebfa2782 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  5067a8:	eddd7a31 	flds	s15, [sp, #196]
  5067ac:	ed9d7a1c 	flds	s14, [sp, #112]
  5067b0:	ed9d6a2f 	flds	s12, [sp, #188]
  5067b4:	eddd6a1a 	flds	s13, [sp, #104]
  5067b8:	e1a00004 	mov	r0, r4
  5067bc:	e28d1074 	add	r1, sp, #116	; 0x74
  5067c0:	ee087a27 	fmacs	s14, s16, s15
  5067c4:	eddd7a1b 	flds	s15, [sp, #108]
  5067c8:	ee486a06 	fmacs	s13, s16, s12
  5067cc:	ed9d6a30 	flds	s12, [sp, #192]
  5067d0:	ee487a06 	fmacs	s15, s16, s12
  5067d4:	edcd6a1d 	fsts	s13, [sp, #116]
  5067d8:	ee788a87 	fadds	s17, s17, s14
  5067dc:	edcd7a1e 	fsts	s15, [sp, #120]
  5067e0:	edcd8a1f 	fsts	s17, [sp, #124]
  5067e4:	ebffea30 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  5067e8:	e5941040 	ldr	r1, [r4, #64]
  5067ec:	e28d005c 	add	r0, sp, #92	; 0x5c
  5067f0:	ebfa276f 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  5067f4:	eddd7a19 	flds	s15, [sp, #100]
  5067f8:	e5943000 	ldr	r3, [r4]
  5067fc:	edc47a13 	fsts	s15, [r4, #76]
  506800:	e1a00004 	mov	r0, r4
  506804:	e1a0e00f 	mov	lr, pc
  506808:	e593f008 	ldr	pc, [r3, #8]
  50680c:	e5941040 	ldr	r1, [r4, #64]
  506810:	e1a05000 	mov	r5, r0
  506814:	e28d0050 	add	r0, sp, #80	; 0x50
  506818:	ebfa2765 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50681c:	ed9d7a15 	flds	s14, [sp, #84]
  506820:	edd55a02 	flds	s11, [r5, #8]
  506824:	eddd7a14 	flds	s15, [sp, #80]
  506828:	edd56a00 	flds	s13, [r5]
  50682c:	ed956a01 	flds	s12, [r5, #4]
  506830:	ee767ae7 	fsubs	s15, s13, s15
  506834:	e1a00006 	mov	r0, r6
  506838:	ee366a47 	fsubs	s12, s12, s14
  50683c:	ed9d7a16 	flds	s14, [sp, #88]
  506840:	edc47a15 	fsts	s15, [r4, #84]
  506844:	ee357ac7 	fsubs	s14, s11, s14
  506848:	ed846a16 	fsts	s12, [r4, #88]
  50684c:	ed847a17 	fsts	s14, [r4, #92]
  506850:	ebfbc063 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  506854:	e5840060 	str	r0, [r4, #96]
  506858:	e1a00006 	mov	r0, r6
  50685c:	ebfbb7dd 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  506860:	eaffff84 	b	506678 <_ZN12FollowCamera6updateEf+0x308>
  506864:	e5943004 	ldr	r3, [r4, #4]
  506868:	e1a00003 	mov	r0, r3
  50686c:	e5933000 	ldr	r3, [r3]
  506870:	e1a0e00f 	mov	lr, pc
  506874:	e593f068 	ldr	pc, [r3, #104]
  506878:	e2506000 	subs	r6, r0, #0	; 0x0
  50687c:	1afffed0 	bne	5063c4 <_ZN12FollowCamera6updateEf+0x54>
  506880:	ebffeb47 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  506884:	eef57a00 	fconsts	s15, #80
  506888:	ed907a17 	flds	s14, [r0, #92]
  50688c:	eeb47ae7 	fcmpes	s14, s15
  506890:	eef1fa10 	fmstat
  506894:	bafffeca 	blt	5063c4 <_ZN12FollowCamera6updateEf+0x54>
  506898:	e5943004 	ldr	r3, [r4, #4]
  50689c:	e1a01006 	mov	r1, r6
  5068a0:	e1a00003 	mov	r0, r3
  5068a4:	e5933000 	ldr	r3, [r3]
  5068a8:	e1a0e00f 	mov	lr, pc
  5068ac:	e593f0e0 	ldr	pc, [r3, #224]
  5068b0:	eafffec3 	b	5063c4 <_ZN12FollowCamera6updateEf+0x54>
  5068b4:	e1a00004 	mov	r0, r4
  5068b8:	e5941004 	ldr	r1, [r4, #4]
  5068bc:	e3a02000 	mov	r2, #0	; 0x0
  5068c0:	ebfffd2a 	bl	505d70 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE>
  5068c4:	e3a03000 	mov	r3, #0	; 0x0
  5068c8:	e5c43050 	strb	r3, [r4, #80]
  5068cc:	e5d43020 	ldrb	r3, [r4, #32]
  5068d0:	e3530000 	cmp	r3, #0	; 0x0
  5068d4:	1afffeba 	bne	5063c4 <_ZN12FollowCamera6updateEf+0x54>
  5068d8:	eaffffe1 	b	506864 <_ZN12FollowCamera6updateEf+0x4f4>
  5068dc:	e5d139b4 	ldrb	r3, [r1, #2484]
  5068e0:	e3530000 	cmp	r3, #0	; 0x0
  5068e4:	0affff84 	beq	5066fc <_ZN12FollowCamera6updateEf+0x38c>
  5068e8:	e5913960 	ldr	r3, [r1, #2400]
  5068ec:	e3530000 	cmp	r3, #0	; 0x0
  5068f0:	0affff81 	beq	5066fc <_ZN12FollowCamera6updateEf+0x38c>
  5068f4:	e28d70b0 	add	r7, sp, #176	; 0xb0
  5068f8:	e5941040 	ldr	r1, [r4, #64]
  5068fc:	e1a00007 	mov	r0, r7
  506900:	e28d60a4 	add	r6, sp, #164	; 0xa4
  506904:	ebfa272a 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  506908:	e5943004 	ldr	r3, [r4, #4]
  50690c:	e1a00006 	mov	r0, r6
  506910:	e5933960 	ldr	r3, [r3, #2400]
  506914:	e1a01003 	mov	r1, r3
  506918:	e5933000 	ldr	r3, [r3]
  50691c:	e1a0e00f 	mov	lr, pc
  506920:	e593f06c 	ldr	pc, [r3, #108]
  506924:	e1a01007 	mov	r1, r7
  506928:	e1a02006 	mov	r2, r6
  50692c:	e28d0098 	add	r0, sp, #152	; 0x98
  506930:	ebfbb7ce 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  506934:	eddd7a26 	flds	s15, [sp, #152]
  506938:	edcd7a2f 	fsts	s15, [sp, #188]
  50693c:	eddd7a27 	flds	s15, [sp, #156]
  506940:	edcd7a30 	fsts	s15, [sp, #192]
  506944:	eaffff7d 	b	506740 <_ZN12FollowCamera6updateEf+0x3d0>
  506948:	e1a02006 	mov	r2, r6
  50694c:	e1a00004 	mov	r0, r4
  506950:	e5941004 	ldr	r1, [r4, #4]
  506954:	ebfffd05 	bl	505d70 <_ZN12FollowCamera5_initEP11LevelObjectNS_13eCamDirectionE>
  506958:	eaffff5a 	b	5066c8 <_ZN12FollowCamera6updateEf+0x358>
