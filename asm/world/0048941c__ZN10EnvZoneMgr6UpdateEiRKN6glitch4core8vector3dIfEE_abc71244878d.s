/* _ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE
 * EnvZoneMgr::Update(int, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15189
 * Address: 0x0048941c  Size: 0x538
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15189
 * Status: analysis listing
 */

0048941c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE>:
  48941c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  489420:	ed2d8b02 	vstmdb	sp!, {d8}
  489424:	edd07a0c 	flds	s15, [r0, #48]
  489428:	edd26a01 	flds	s13, [r2, #4]
  48942c:	ee766ae7 	fsubs	s13, s13, s15
  489430:	edd05a0b 	flds	s11, [r0, #44]
  489434:	edd07a0d 	flds	s15, [r0, #52]
  489438:	e1a04000 	mov	r4, r0
  48943c:	ed927a00 	flds	s14, [r2]
  489440:	ed926a02 	flds	s12, [r2, #8]
  489444:	e5900004 	ldr	r0, [r0, #4]
  489448:	ed847a0b 	fsts	s14, [r4, #44]
  48944c:	e59f74e4 	ldr	r7, [pc, #1252]	; 489938 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x51c>
  489450:	ed925a01 	flds	s10, [r2, #4]
  489454:	e3500000 	cmp	r0, #0	; 0x0
  489458:	ed845a0c 	fsts	s10, [r4, #48]
  48945c:	e08f7007 	add	r7, pc, r7
  489460:	ed925a02 	flds	s10, [r2, #8]
  489464:	e24dd024 	sub	sp, sp, #36	; 0x24
  489468:	e1a06002 	mov	r6, r2
  48946c:	ed845a0d 	fsts	s10, [r4, #52]
  489470:	ee268aa6 	fmuls	s16, s13, s13
  489474:	ee377a65 	fsubs	s14, s14, s11
  489478:	ee078a07 	fmacs	s16, s14, s14
  48947c:	ee767a67 	fsubs	s15, s12, s15
  489480:	ee078aa7 	fmacs	s16, s15, s15
  489484:	eeb18ac8 	fsqrts	s16, s16
  489488:	0a000003 	beq	48949c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x80>
  48948c:	e1a01002 	mov	r1, r2
  489490:	ebfffdfa 	bl	488c80 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE>
  489494:	e3500000 	cmp	r0, #0	; 0x0
  489498:	1a00000a 	bne	4894c8 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xac>
  48949c:	e5945020 	ldr	r5, [r4, #32]
  4894a0:	ea000004 	b	4894b8 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x9c>
  4894a4:	e4958004 	ldr	r8, [r5], #4
  4894a8:	e1a00008 	mov	r0, r8
  4894ac:	ebfffdf3 	bl	488c80 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE>
  4894b0:	e3500000 	cmp	r0, #0	; 0x0
  4894b4:	1a000011 	bne	489500 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xe4>
  4894b8:	e5943024 	ldr	r3, [r4, #36]
  4894bc:	e1a01006 	mov	r1, r6
  4894c0:	e1530005 	cmp	r3, r5
  4894c4:	1afffff6 	bne	4894a4 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x88>
  4894c8:	e5940004 	ldr	r0, [r4, #4]
  4894cc:	e3500000 	cmp	r0, #0	; 0x0
  4894d0:	0a000004 	beq	4894e8 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xcc>
  4894d4:	e1a01006 	mov	r1, r6
  4894d8:	ebfffde8 	bl	488c80 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE>
  4894dc:	e3500000 	cmp	r0, #0	; 0x0
  4894e0:	13a0a000 	movne	sl, #0	; 0x0
  4894e4:	1a000008 	bne	48950c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xf0>
  4894e8:	e59f144c 	ldr	r1, [pc, #1100]	; 48993c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x520>
  4894ec:	e1a00004 	mov	r0, r4
  4894f0:	e08f1001 	add	r1, pc, r1
  4894f4:	eb000129 	bl	4899a0 <_ZN10EnvZoneMgr7GetZoneEPKc>
  4894f8:	e1a0a000 	mov	sl, r0
  4894fc:	ea000002 	b	48950c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xf0>
  489500:	e3580000 	cmp	r8, #0	; 0x0
  489504:	11a0a008 	movne	sl, r8
  489508:	0affffee 	beq	4894c8 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0xac>
  48950c:	ebfc7496 	bl	3a676c <_ZN7DayTime3GetEv>
  489510:	e1a08000 	mov	r8, r0
  489514:	eb05242f 	bl	5d25d8 <_ZNK7DayTime7getTimeEv>
  489518:	e59f3420 	ldr	r3, [pc, #1056]	; 489940 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x524>
  48951c:	e7973003 	ldr	r3, [r7, r3]
  489520:	ed937a00 	flds	s14, [r3]
  489524:	ee070a90 	fmsr	s15, r0
  489528:	eef47ac7 	fcmpes	s15, s14
  48952c:	eef1fa10 	fmstat
  489530:	a3a05001 	movge	r5, #1	; 0x1
  489534:	aa000006 	bge	489554 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x138>
  489538:	e59f3404 	ldr	r3, [pc, #1028]	; 489944 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x528>
  48953c:	e7973003 	ldr	r3, [r7, r3]
  489540:	ed937a00 	flds	s14, [r3]
  489544:	eef47ac7 	fcmpes	s15, s14
  489548:	eef1fa10 	fmstat
  48954c:	53a05000 	movpl	r5, #0	; 0x0
  489550:	43a05001 	movmi	r5, #1	; 0x1
  489554:	e35a0000 	cmp	sl, #0	; 0x0
  489558:	0a00004d 	beq	489694 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x278>
  48955c:	e5941004 	ldr	r1, [r4, #4]
  489560:	e151000a 	cmp	r1, sl
  489564:	0a00004b 	beq	489698 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x27c>
  489568:	e59f33d8 	ldr	r3, [pc, #984]	; 489948 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x52c>
  48956c:	eddf7aed 	flds	s15, [pc, #948]
  489570:	eeb48ae7 	fcmpes	s16, s15
  489574:	e7973003 	ldr	r3, [r7, r3]
  489578:	eef1fa10 	fmstat
  48957c:	e5933000 	ldr	r3, [r3]
  489580:	e584300c 	str	r3, [r4, #12]
  489584:	c3a03001 	movgt	r3, #1	; 0x1
  489588:	c584300c 	strgt	r3, [r4, #12]
  48958c:	e3510000 	cmp	r1, #0	; 0x0
  489590:	0a0000ce 	beq	4898d0 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x4b4>
  489594:	ebfc1de5 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  489598:	e5941004 	ldr	r1, [r4, #4]
  48959c:	e28110b8 	add	r1, r1, #184	; 0xb8
  4895a0:	eb02e3a3 	bl	542434 <_ZN12SoundManager9getVolumeERN3vox13EmitterHandleE>
  4895a4:	e5941004 	ldr	r1, [r4, #4]
  4895a8:	e5840014 	str	r0, [r4, #20]
  4895ac:	e5940000 	ldr	r0, [r4]
  4895b0:	e3500000 	cmp	r0, #0	; 0x0
  4895b4:	0a000008 	beq	4895dc <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x1c0>
  4895b8:	e28000b4 	add	r0, r0, #180	; 0xb4
  4895bc:	e28110b4 	add	r1, r1, #180	; 0xb4
  4895c0:	eb000cba 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  4895c4:	e3500000 	cmp	r0, #0	; 0x0
  4895c8:	0a000002 	beq	4895d8 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x1bc>
  4895cc:	e5940000 	ldr	r0, [r4]
  4895d0:	e3a01000 	mov	r1, #0	; 0x0
  4895d4:	ebfffe8a 	bl	489004 <_ZN7EnvZone10DeactivateEi>
  4895d8:	e5941004 	ldr	r1, [r4, #4]
  4895dc:	e3510000 	cmp	r1, #0	; 0x0
  4895e0:	e8840402 	stm	r4, {r1, sl}
  4895e4:	0a000013 	beq	489638 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x21c>
  4895e8:	e3550000 	cmp	r5, #0	; 0x0
  4895ec:	0a0000be 	beq	4898ec <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x4d0>
  4895f0:	e28100b0 	add	r0, r1, #176	; 0xb0
  4895f4:	e28a10b0 	add	r1, sl, #176	; 0xb0
  4895f8:	eb000cac 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  4895fc:	e3500000 	cmp	r0, #0	; 0x0
  489600:	1a000009 	bne	48962c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x210>
  489604:	e5940004 	ldr	r0, [r4, #4]
  489608:	e5941000 	ldr	r1, [r4]
  48960c:	e28000b8 	add	r0, r0, #184	; 0xb8
  489610:	e28110b8 	add	r1, r1, #184	; 0xb8
  489614:	eb123cda 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  489618:	e5940004 	ldr	r0, [r4, #4]
  48961c:	e5941000 	ldr	r1, [r4]
  489620:	e28000b4 	add	r0, r0, #180	; 0xb4
  489624:	e28110b4 	add	r1, r1, #180	; 0xb4
  489628:	eb000c8b 	bl	48c85c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSERKS3_>
  48962c:	e5941004 	ldr	r1, [r4, #4]
  489630:	e3510000 	cmp	r1, #0	; 0x0
  489634:	0a000017 	beq	489698 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x27c>
  489638:	ebfc1dbc 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  48963c:	e5941004 	ldr	r1, [r4, #4]
  489640:	e28110b8 	add	r1, r1, #184	; 0xb8
  489644:	eb02e365 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  489648:	e3500000 	cmp	r0, #0	; 0x0
  48964c:	1a0000af 	bne	489910 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x4f4>
  489650:	eddf7ab5 	flds	s15, [pc, #724]
  489654:	edc47a06 	fsts	s15, [r4, #24]
  489658:	e3a02001 	mov	r2, #1	; 0x1
  48965c:	e5940004 	ldr	r0, [r4, #4]
  489660:	e594100c 	ldr	r1, [r4, #12]
  489664:	ebfffdf0 	bl	488e2c <_ZN7EnvZone8ActivateEib>
  489668:	e59f32dc 	ldr	r3, [pc, #732]	; 48994c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x530>
  48966c:	e5940004 	ldr	r0, [r4, #4]
  489670:	e594a01c 	ldr	sl, [r4, #28]
  489674:	e7973003 	ldr	r3, [r7, r3]
  489678:	e5933000 	ldr	r3, [r3]
  48967c:	e5d3110d 	ldrb	r1, [r3, #269]
  489680:	ebfffe9e 	bl	489100 <_ZNK7EnvZone12getLightZoneEb>
  489684:	e1a0100a 	mov	r1, sl
  489688:	e1a02000 	mov	r2, r0
  48968c:	e1a00008 	mov	r0, r8
  489690:	eb05386e 	bl	5d7850 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo>
  489694:	e5941004 	ldr	r1, [r4, #4]
  489698:	e5940000 	ldr	r0, [r4]
  48969c:	e3500000 	cmp	r0, #0	; 0x0
  4896a0:	0a000097 	beq	489904 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x4e8>
  4896a4:	edd66a00 	flds	s13, [r6]
  4896a8:	edd07a22 	flds	s15, [r0, #136]
  4896ac:	eef46ae7 	fcmpes	s13, s15
  4896b0:	ed907a25 	flds	s14, [r0, #148]
  4896b4:	ed906a26 	flds	s12, [r0, #152]
  4896b8:	edd04a27 	flds	s9, [r0, #156]
  4896bc:	eef1fa10 	fmstat
  4896c0:	5ef07a66 	fcpyspl	s15, s13
  4896c4:	51a03006 	movpl	r3, r6
  4896c8:	42803088 	addmi	r3, r0, #136	; 0x88
  4896cc:	eef47ac7 	fcmpes	s15, s14
  4896d0:	edd67a01 	flds	s15, [r6, #4]
  4896d4:	ed907a23 	flds	s14, [r0, #140]
  4896d8:	eef1fa10 	fmstat
  4896dc:	eef47ac7 	fcmpes	s15, s14
  4896e0:	52803094 	addpl	r3, r0, #148	; 0x94
  4896e4:	ed935a00 	flds	s10, [r3]
  4896e8:	eef1fa10 	fmstat
  4896ec:	5eb07a67 	fcpyspl	s14, s15
  4896f0:	52863004 	addpl	r3, r6, #4	; 0x4
  4896f4:	4280308c 	addmi	r3, r0, #140	; 0x8c
  4896f8:	eeb47ac6 	fcmpes	s14, s12
  4896fc:	ed967a02 	flds	s14, [r6, #8]
  489700:	ed906a24 	flds	s12, [r0, #144]
  489704:	eef1fa10 	fmstat
  489708:	52803098 	addpl	r3, r0, #152	; 0x98
  48970c:	edd35a00 	flds	s11, [r3]
  489710:	ee757ae7 	fsubs	s15, s11, s15
  489714:	ee677aa7 	fmuls	s15, s15, s15
  489718:	ee756a66 	fsubs	s13, s10, s13
  48971c:	eeb47ac6 	fcmpes	s14, s12
  489720:	ee467aa6 	fmacs	s15, s13, s13
  489724:	eef1fa10 	fmstat
  489728:	42806090 	addmi	r6, r0, #144	; 0x90
  48972c:	52866008 	addpl	r6, r6, #8	; 0x8
  489730:	5eb06a47 	fcpyspl	s12, s14
  489734:	eeb46ae4 	fcmpes	s12, s9
  489738:	ed9f6a7c 	flds	s12, [pc, #496]
  48973c:	eef1fa10 	fmstat
  489740:	5280609c 	addpl	r6, r0, #156	; 0x9c
  489744:	edd65a00 	flds	s11, [r6]
  489748:	ee357ac7 	fsubs	s14, s11, s14
  48974c:	ee477a07 	fmacs	s15, s14, s14
  489750:	eef17ae7 	fsqrts	s15, s15
  489754:	eef47ac6 	fcmpes	s15, s12
  489758:	eef1fa10 	fmstat
  48975c:	5a000050 	bpl	4898a4 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x488>
  489760:	ee877a86 	fdivs	s14, s15, s12
  489764:	eddf6a72 	flds	s13, [pc, #456]
  489768:	edd48a06 	flds	s17, [r4, #24]
  48976c:	ed948a05 	flds	s16, [r4, #20]
  489770:	eec77aa6 	fdivs	s15, s15, s13
  489774:	eef76a00 	fconsts	s13, #112
  489778:	ee766ae8 	fsubs	s13, s13, s17
  48977c:	ee088a27 	fmacs	s16, s16, s15
  489780:	ee468a87 	fmacs	s17, s13, s14
  489784:	e3510000 	cmp	r1, #0	; 0x0
  489788:	0a000017 	beq	4897ec <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x3d0>
  48978c:	ebfcb8d0 	bl	3b7ad4 <_ZN9GS3DStuff11isStreamingEv>
  489790:	e3500000 	cmp	r0, #0	; 0x0
  489794:	0a000017 	beq	4897f8 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x3dc>
  489798:	e5940004 	ldr	r0, [r4, #4]
  48979c:	e3a01000 	mov	r1, #0	; 0x0
  4897a0:	ebfffe17 	bl	489004 <_ZN7EnvZone10DeactivateEi>
  4897a4:	e5940004 	ldr	r0, [r4, #4]
  4897a8:	ee183a90 	fmrs	r3, s17
  4897ac:	e5941000 	ldr	r1, [r4]
  4897b0:	ee182a10 	fmrs	r2, s16
  4897b4:	e28dc01c 	add	ip, sp, #28	; 0x1c
  4897b8:	e58dc000 	str	ip, [sp]
  4897bc:	e28dc018 	add	ip, sp, #24	; 0x18
  4897c0:	e58dc004 	str	ip, [sp, #4]
  4897c4:	e28dc014 	add	ip, sp, #20	; 0x14
  4897c8:	e58dc008 	str	ip, [sp, #8]
  4897cc:	ebfffd4e 	bl	488d0c <_ZN7EnvZone3MixEPS_ffRN6glitch5video6SColorES4_S4_>
  4897d0:	e5d43010 	ldrb	r3, [r4, #16]
  4897d4:	e1530005 	cmp	r3, r5
  4897d8:	0a000003 	beq	4897ec <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x3d0>
  4897dc:	e5c45010 	strb	r5, [r4, #16]
  4897e0:	e1a01005 	mov	r1, r5
  4897e4:	e5940004 	ldr	r0, [r4, #4]
  4897e8:	ebfffd74 	bl	488dc0 <_ZN7EnvZone18SwitchAmbientSoundEb>
  4897ec:	e28dd024 	add	sp, sp, #36	; 0x24
  4897f0:	ecbd8b02 	vldmia	sp!, {d8}
  4897f4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4897f8:	ebfc1d4c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4897fc:	e5941004 	ldr	r1, [r4, #4]
  489800:	e28110b8 	add	r1, r1, #184	; 0xb8
  489804:	eb02e2f5 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  489808:	e3500000 	cmp	r0, #0	; 0x0
  48980c:	1affffe4 	bne	4897a4 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x388>
  489810:	ebfc1d46 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  489814:	e5941004 	ldr	r1, [r4, #4]
  489818:	e28110b8 	add	r1, r1, #184	; 0xb8
  48981c:	eb02e83c 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  489820:	e3500000 	cmp	r0, #0	; 0x0
  489824:	1affffde 	bne	4897a4 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x388>
  489828:	e59f3120 	ldr	r3, [pc, #288]	; 489950 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x534>
  48982c:	e7976003 	ldr	r6, [r7, r3]
  489830:	e5963000 	ldr	r3, [r6]
  489834:	e3530000 	cmp	r3, #0	; 0x0
  489838:	0affffd9 	beq	4897a4 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x388>
  48983c:	e1a00003 	mov	r0, r3
  489840:	e5933000 	ldr	r3, [r3]
  489844:	e1a0e00f 	mov	lr, pc
  489848:	e593f140 	ldr	pc, [r3, #320]
  48984c:	e3500000 	cmp	r0, #0	; 0x0
  489850:	0a00000e 	beq	489890 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x474>
  489854:	e5963000 	ldr	r3, [r6]
  489858:	e1a00003 	mov	r0, r3
  48985c:	e5933000 	ldr	r3, [r3]
  489860:	e1a0e00f 	mov	lr, pc
  489864:	e593f140 	ldr	pc, [r3, #320]
  489868:	e3500000 	cmp	r0, #0	; 0x0
  48986c:	0affffcc 	beq	4897a4 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x388>
  489870:	e5963000 	ldr	r3, [r6]
  489874:	e1a00003 	mov	r0, r3
  489878:	e5933000 	ldr	r3, [r3]
  48987c:	e1a0e00f 	mov	lr, pc
  489880:	e593f140 	ldr	pc, [r3, #320]
  489884:	e5d031a8 	ldrb	r3, [r0, #424]
  489888:	e3530000 	cmp	r3, #0	; 0x0
  48988c:	0affffc4 	beq	4897a4 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x388>
  489890:	e3a01000 	mov	r1, #0	; 0x0
  489894:	e5940004 	ldr	r0, [r4, #4]
  489898:	e1a02001 	mov	r2, r1
  48989c:	ebfffd62 	bl	488e2c <_ZN7EnvZone8ActivateEib>
  4898a0:	eaffffbf 	b	4897a4 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x388>
  4898a4:	e28000b4 	add	r0, r0, #180	; 0xb4
  4898a8:	e28110b4 	add	r1, r1, #180	; 0xb4
  4898ac:	eb000bff 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  4898b0:	e3500000 	cmp	r0, #0	; 0x0
  4898b4:	1a000008 	bne	4898dc <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x4c0>
  4898b8:	e3a03000 	mov	r3, #0	; 0x0
  4898bc:	eef78a00 	fconsts	s17, #112
  4898c0:	e5941004 	ldr	r1, [r4, #4]
  4898c4:	ed9f8a18 	flds	s16, [pc, #96]
  4898c8:	e5843000 	str	r3, [r4]
  4898cc:	eaffffac 	b	489784 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x368>
  4898d0:	eddf7a15 	flds	s15, [pc, #84]
  4898d4:	edc47a05 	fsts	s15, [r4, #20]
  4898d8:	eaffff33 	b	4895ac <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x190>
  4898dc:	e5940000 	ldr	r0, [r4]
  4898e0:	e3a01000 	mov	r1, #0	; 0x0
  4898e4:	ebfffdc6 	bl	489004 <_ZN7EnvZone10DeactivateEi>
  4898e8:	eafffff2 	b	4898b8 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x49c>
  4898ec:	e28100ac 	add	r0, r1, #172	; 0xac
  4898f0:	e28a10ac 	add	r1, sl, #172	; 0xac
  4898f4:	eb000bed 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  4898f8:	e3500000 	cmp	r0, #0	; 0x0
  4898fc:	0affff40 	beq	489604 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x1e8>
  489900:	eaffff49 	b	48962c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x210>
  489904:	eef78a00 	fconsts	s17, #112
  489908:	ed9f8a07 	flds	s16, [pc, #28]
  48990c:	eaffff9c 	b	489784 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x368>
  489910:	ebfc1d06 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  489914:	e5941004 	ldr	r1, [r4, #4]
  489918:	e28110b8 	add	r1, r1, #184	; 0xb8
  48991c:	eb02e2c4 	bl	542434 <_ZN12SoundManager9getVolumeERN3vox13EmitterHandleE>
  489920:	e5840018 	str	r0, [r4, #24]
  489924:	eaffff4b 	b	489658 <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE+0x23c>
  489928:	43fa0000 	.word	0x43fa0000
  48992c:	00000000 	.word	0x00000000
  489930:	453b8000 	.word	0x453b8000
  489934:	c53b8000 	.word	0xc53b8000
  489938:	009fc048 	.word	0x009fc048
  48993c:	008afac8 	.word	0x008afac8
  489940:	00003158 	.word	0x00003158
  489944:	00003b98 	.word	0x00003b98
  489948:	00001200 	.word	0x00001200
  48994c:	000019f8 	.word	0x000019f8
  489950:	00003748 	.word	0x00003748
