/* _ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f
 * Projectile::launch(glitch::core::vector3d<float>, glitch::core::vector3d<float>, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6464
 * Address: 0x00444590  Size: 0x87c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 6464
 * Status: analysis listing
 */

00444590 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f>:
  444590:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  444594:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  444598:	e1a06001 	mov	r6, r1
  44459c:	ee093a10 	fmsr	s18, r3
  4445a0:	e5901074 	ldr	r1, [r0, #116]
  4445a4:	e1a04000 	mov	r4, r0
  4445a8:	e1a07002 	mov	r7, r2
  4445ac:	e3a02000 	mov	r2, #0	; 0x0
  4445b0:	edd67a00 	flds	s15, [r6]
  4445b4:	e1a03002 	mov	r3, r2
  4445b8:	edc07a2a 	fsts	s15, [r0, #168]
  4445bc:	e24ddf53 	sub	sp, sp, #332	; 0x14c
  4445c0:	edd67a01 	flds	s15, [r6, #4]
  4445c4:	e590002c 	ldr	r0, [r0, #44]
  4445c8:	edc47a2b 	fsts	s15, [r4, #172]
  4445cc:	edd67a02 	flds	s15, [r6, #8]
  4445d0:	edc47a2c 	fsts	s15, [r4, #176]
  4445d4:	e591102c 	ldr	r1, [r1, #44]
  4445d8:	ebfe7271 	bl	3e0fa4 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  4445dc:	e594302c 	ldr	r3, [r4, #44]
  4445e0:	eddf7af5 	flds	s15, [pc, #980]
  4445e4:	ed9f7af5 	flds	s14, [pc, #980]
  4445e8:	e59f53e0 	ldr	r5, [pc, #992]	; 4449d0 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x440>
  4445ec:	e3a02001 	mov	r2, #1	; 0x1
  4445f0:	e5933094 	ldr	r3, [r3, #148]
  4445f4:	edc37a0f 	fsts	s15, [r3, #60]
  4445f8:	edc37a0e 	fsts	s15, [r3, #56]
  4445fc:	ed837a10 	fsts	s14, [r3, #64]
  444600:	e5943074 	ldr	r3, [r4, #116]
  444604:	edd76a00 	flds	s13, [r7]
  444608:	e08f5005 	add	r5, pc, r5
  44460c:	e5d33554 	ldrb	r3, [r3, #1364]
  444610:	e3530000 	cmp	r3, #0	; 0x0
  444614:	1d977a02 	fldsne	s14, [r7, #8]
  444618:	1ef37a0e 	fconstsne	s15, #62
  44461c:	1e777a27 	faddsne	s15, s14, s15
  444620:	1dc77a02 	fstsne	s15, [r7, #8]
  444624:	e5943024 	ldr	r3, [r4, #36]
  444628:	edc46a30 	fsts	s13, [r4, #192]
  44462c:	ed977a01 	flds	s14, [r7, #4]
  444630:	e3530000 	cmp	r3, #0	; 0x0
  444634:	ed847a31 	fsts	s14, [r4, #196]
  444638:	edd77a02 	flds	s15, [r7, #8]
  44463c:	edc46a2d 	fsts	s13, [r4, #180]
  444640:	ed847a2e 	fsts	s14, [r4, #184]
  444644:	edc47a2f 	fsts	s15, [r4, #188]
  444648:	e5c420a1 	strb	r2, [r4, #161]
  44464c:	edc47a32 	fsts	s15, [r4, #200]
  444650:	0a0001d9 	beq	444dbc <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x82c>
  444654:	e1a00003 	mov	r0, r3
  444658:	e5933000 	ldr	r3, [r3]
  44465c:	e1a0e00f 	mov	lr, pc
  444660:	e593f050 	ldr	pc, [r3, #80]
  444664:	e28d8004 	add	r8, sp, #4	; 0x4
  444668:	e3a02041 	mov	r2, #65	; 0x41
  44466c:	e3a03000 	mov	r3, #0	; 0x0
  444670:	e5cd3044 	strb	r3, [sp, #68]
  444674:	e1a01000 	mov	r1, r0
  444678:	e1a00008 	mov	r0, r8
  44467c:	ebfcb24c 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  444680:	e59f334c 	ldr	r3, [pc, #844]	; 4449d4 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x444>
  444684:	e7950003 	ldr	r0, [r5, r3]
  444688:	ebfea6da 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  44468c:	e2841024 	add	r1, r4, #36	; 0x24
  444690:	e5903000 	ldr	r3, [r0]
  444694:	e1a0e00f 	mov	lr, pc
  444698:	e593f070 	ldr	pc, [r3, #112]
  44469c:	e5940024 	ldr	r0, [r4, #36]
  4446a0:	e3500000 	cmp	r0, #0	; 0x0
  4446a4:	0a0001ce 	beq	444de4 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x854>
  4446a8:	e1a01008 	mov	r1, r8
  4446ac:	e28d80c0 	add	r8, sp, #192	; 0xc0
  4446b0:	eb094de3 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  4446b4:	eddf7ac0 	flds	s15, [pc, #768]
  4446b8:	edcd7a51 	fsts	s15, [sp, #324]
  4446bc:	edcd7a30 	fsts	s15, [sp, #192]
  4446c0:	edcd7a31 	fsts	s15, [sp, #196]
  4446c4:	edcd7a32 	fsts	s15, [sp, #200]
  4446c8:	edcd7a4f 	fsts	s15, [sp, #316]
  4446cc:	eef77a00 	fconsts	s15, #112
  4446d0:	e28d1f4f 	add	r1, sp, #316	; 0x13c
  4446d4:	e1a00008 	mov	r0, r8
  4446d8:	e1a02006 	mov	r2, r6
  4446dc:	edcd7a33 	fsts	s15, [sp, #204]
  4446e0:	eeff7a00 	fconsts	s15, #240
  4446e4:	edcd7a50 	fsts	s15, [sp, #320]
  4446e8:	ebfd1317 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  4446ec:	eddd6a31 	flds	s13, [sp, #196]
  4446f0:	ee667aa6 	fmuls	s15, s13, s13
  4446f4:	ed9d6a30 	flds	s12, [sp, #192]
  4446f8:	ed9d7a32 	flds	s14, [sp, #200]
  4446fc:	eddd5a33 	flds	s11, [sp, #204]
  444700:	ee467a06 	fmacs	s15, s12, s12
  444704:	ee477a07 	fmacs	s15, s14, s14
  444708:	ee457aa5 	fmacs	s15, s11, s11
  44470c:	eef57a40 	fcmpzs	s15
  444710:	eef1fa10 	fmstat
  444714:	1a00012e 	bne	444bd4 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x644>
  444718:	e5943024 	ldr	r3, [r4, #36]
  44471c:	e1a01008 	mov	r1, r8
  444720:	e1a00003 	mov	r0, r3
  444724:	e5933000 	ldr	r3, [r3]
  444728:	e1a0e00f 	mov	lr, pc
  44472c:	e593f0a0 	ldr	pc, [r3, #160]
  444730:	e5940024 	ldr	r0, [r4, #36]
  444734:	e3500000 	cmp	r0, #0	; 0x0
  444738:	0a00017d 	beq	444d34 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x7a4>
  44473c:	e3a01000 	mov	r1, #0	; 0x0
  444740:	eb09516e 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  444744:	e5943024 	ldr	r3, [r4, #36]
  444748:	e3530000 	cmp	r3, #0	; 0x0
  44474c:	0a000186 	beq	444d6c <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x7dc>
  444750:	e1a00003 	mov	r0, r3
  444754:	e3a01001 	mov	r1, #1	; 0x1
  444758:	e5933000 	ldr	r3, [r3]
  44475c:	e1a08001 	mov	r8, r1
  444760:	e1a0e00f 	mov	lr, pc
  444764:	e593f054 	ldr	pc, [r3, #84]
  444768:	eeb77a00 	fconsts	s14, #112
  44476c:	eddf7a92 	flds	s15, [pc, #584]
  444770:	e3a03000 	mov	r3, #0	; 0x0
  444774:	e5cd806c 	strb	r8, [sp, #108]
  444778:	edcd7a20 	fsts	s15, [sp, #128]
  44477c:	edcd7a13 	fsts	s15, [sp, #76]
  444780:	edcd7a14 	fsts	s15, [sp, #80]
  444784:	edcd7a15 	fsts	s15, [sp, #84]
  444788:	edcd7a16 	fsts	s15, [sp, #88]
  44478c:	edcd7a17 	fsts	s15, [sp, #92]
  444790:	edcd7a18 	fsts	s15, [sp, #96]
  444794:	edcd7a19 	fsts	s15, [sp, #100]
  444798:	edcd7a1a 	fsts	s15, [sp, #104]
  44479c:	e5cd806d 	strb	r8, [sp, #109]
  4447a0:	edcd7a1f 	fsts	s15, [sp, #124]
  4447a4:	e5cd8070 	strb	r8, [sp, #112]
  4447a8:	e28d0e13 	add	r0, sp, #304	; 0x130
  4447ac:	e58d3048 	str	r3, [sp, #72]
  4447b0:	e1a01004 	mov	r1, r4
  4447b4:	ed8d7a1e 	fsts	s14, [sp, #120]
  4447b8:	e58d3074 	str	r3, [sp, #116]
  4447bc:	e5cd306e 	strb	r3, [sp, #110]
  4447c0:	ed9f8a7f 	flds	s16, [pc, #508]
  4447c4:	e5cd306f 	strb	r3, [sp, #111]
  4447c8:	e5943000 	ldr	r3, [r4]
  4447cc:	e1a0e00f 	mov	lr, pc
  4447d0:	e593f06c 	ldr	pc, [r3, #108]
  4447d4:	e28d0f49 	add	r0, sp, #292	; 0x124
  4447d8:	e1a01004 	mov	r1, r4
  4447dc:	e5943000 	ldr	r3, [r4]
  4447e0:	eddd7a4c 	flds	s15, [sp, #304]
  4447e4:	eec78a88 	fdivs	s17, s15, s16
  4447e8:	e1a0e00f 	mov	lr, pc
  4447ec:	e593f06c 	ldr	pc, [r3, #108]
  4447f0:	e5943088 	ldr	r3, [r4, #136]
  4447f4:	ee063a10 	fmsr	s12, r3
  4447f8:	eddd6a4a 	flds	s13, [sp, #296]
  4447fc:	e2632000 	rsb	r2, r3, #0	; 0x0
  444800:	ee072a10 	fmsr	s14, r2
  444804:	e3a02002 	mov	r2, #2	; 0x2
  444808:	e58d2048 	str	r2, [sp, #72]
  44480c:	e59f21c4 	ldr	r2, [pc, #452]	; 4449d8 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x448>
  444810:	e28d1048 	add	r1, sp, #72	; 0x48
  444814:	e5cd806c 	strb	r8, [sp, #108]
  444818:	e7952002 	ldr	r2, [r5, r2]
  44481c:	e5920000 	ldr	r0, [r2]
  444820:	eef87ac6 	fsitos	s15, s12
  444824:	edcd8a13 	fsts	s17, [sp, #76]
  444828:	eeb87ac7 	fsitos	s14, s14
  44482c:	eec77a88 	fdivs	s15, s15, s16
  444830:	eec66a88 	fdivs	s13, s13, s16
  444834:	edcd7a20 	fsts	s15, [sp, #128]
  444838:	ee877a08 	fdivs	s14, s14, s16
  44483c:	edcd6a14 	fsts	s13, [sp, #80]
  444840:	ed8d7a1f 	fsts	s14, [sp, #124]
  444844:	eb149d2c 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  444848:	e5943000 	ldr	r3, [r4]
  44484c:	e1a01004 	mov	r1, r4
  444850:	e5840070 	str	r0, [r4, #112]
  444854:	e1a08000 	mov	r8, r0
  444858:	e28d0f46 	add	r0, sp, #280	; 0x118
  44485c:	e1a0e00f 	mov	lr, pc
  444860:	e593f06c 	ldr	pc, [r3, #108]
  444864:	e5943024 	ldr	r3, [r4, #36]
  444868:	eddd7a48 	flds	s15, [sp, #288]
  44486c:	ee878a88 	fdivs	s16, s15, s16
  444870:	e3530000 	cmp	r3, #0	; 0x0
  444874:	0a000146 	beq	444d94 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x804>
  444878:	e1a00003 	mov	r0, r3
  44487c:	e5933000 	ldr	r3, [r3]
  444880:	e1a0e00f 	mov	lr, pc
  444884:	e593f050 	ldr	pc, [r3, #80]
  444888:	ee181a10 	fmrs	r1, s16
  44488c:	e28d2f43 	add	r2, sp, #268	; 0x10c
  444890:	ed9f8a49 	flds	s16, [pc, #292]
  444894:	e1a03000 	mov	r3, r0
  444898:	e1a00008 	mov	r0, r8
  44489c:	edd36a08 	flds	s13, [r3, #32]
  4448a0:	ed937a09 	flds	s14, [r3, #36]
  4448a4:	edd37a0a 	flds	s15, [r3, #40]
  4448a8:	edcd6a43 	fsts	s13, [sp, #268]
  4448ac:	ed8d7a44 	fsts	s14, [sp, #272]
  4448b0:	edcd7a45 	fsts	s15, [sp, #276]
  4448b4:	eb14958b 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4448b8:	e594c088 	ldr	ip, [r4, #136]
  4448bc:	eddf6a41 	flds	s13, [pc, #260]
  4448c0:	edcd6a24 	fsts	s13, [sp, #144]
  4448c4:	eef76a00 	fconsts	s13, #112
  4448c8:	e26c2000 	rsb	r2, ip, #0	; 0x0
  4448cc:	ee06ca10 	fmsr	s12, ip
  4448d0:	ee072a10 	fmsr	s14, r2
  4448d4:	eddf7a3a 	flds	s15, [pc, #232]
  4448d8:	e59f10fc 	ldr	r1, [pc, #252]	; 4449dc <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x44c>
  4448dc:	e59f20fc 	ldr	r2, [pc, #252]	; 4449e0 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x450>
  4448e0:	e1a00004 	mov	r0, r4
  4448e4:	e3a03000 	mov	r3, #0	; 0x0
  4448e8:	e3a0e001 	mov	lr, #1	; 0x1
  4448ec:	e7951001 	ldr	r1, [r5, r1]
  4448f0:	ed8d8a25 	fsts	s16, [sp, #148]
  4448f4:	e7952002 	ldr	r2, [r5, r2]
  4448f8:	ed8d8a2c 	fsts	s16, [sp, #176]
  4448fc:	e2811008 	add	r1, r1, #8	; 0x8
  444900:	e1cde9be 	strh	lr, [sp, #158]
  444904:	e2822008 	add	r2, r2, #8	; 0x8
  444908:	e3e0e000 	mvn	lr, #0	; 0x0
  44490c:	e58d30a8 	str	r3, [sp, #168]
  444910:	ed8d8a2d 	fsts	s16, [sp, #180]
  444914:	edcd6a26 	fsts	s13, [sp, #152]
  444918:	eeb87ac7 	fsitos	s14, s14
  44491c:	e1cdeab0 	strh	lr, [sp, #160]
  444920:	e3a08000 	mov	r8, #0	; 0x0
  444924:	e58d1084 	str	r1, [sp, #132]
  444928:	e58d20a4 	str	r2, [sp, #164]
  44492c:	e5cd309c 	strb	r3, [sp, #156]
  444930:	e58d3088 	str	r3, [sp, #136]
  444934:	e58d308c 	str	r3, [sp, #140]
  444938:	eef86ac6 	fsitos	s13, s12
  44493c:	e1cd3ab2 	strh	r3, [sp, #162]
  444940:	ee877a27 	fdivs	s14, s14, s15
  444944:	eec67aa7 	fdivs	s15, s13, s15
  444948:	ed8d7a2e 	fsts	s14, [sp, #184]
  44494c:	edcd7a2f 	fsts	s15, [sp, #188]
  444950:	edcd7a2b 	fsts	s15, [sp, #172]
  444954:	eb0001e3 	bl	4450e8 <_ZNK10Projectile9canBounceEv>
  444958:	e3e02000 	mvn	r2, #0	; 0x0
  44495c:	e3a01002 	mov	r1, #2	; 0x2
  444960:	e3500000 	cmp	r0, #0	; 0x0
  444964:	1ddf7a18 	fldsne	s15, [pc, #96]
  444968:	0d8d8a25 	fstseq	s16, [sp, #148]
  44496c:	1dcd7a25 	fstsne	s15, [sp, #148]
  444970:	e594302c 	ldr	r3, [r4, #44]
  444974:	e1a00004 	mov	r0, r4
  444978:	e1cd2ab0 	strh	r2, [sp, #160]
  44497c:	ed9f8a0e 	flds	s16, [pc, #56]
  444980:	e1cd19be 	strh	r1, [sp, #158]
  444984:	e5933000 	ldr	r3, [r3]
  444988:	e2833001 	add	r3, r3, #1	; 0x1
  44498c:	e1cd3ab2 	strh	r3, [sp, #162]
  444990:	eb0001d1 	bl	4450dc <_ZNK10Projectile11isProximityEv>
  444994:	e28d1084 	add	r1, sp, #132	; 0x84
  444998:	e3500000 	cmp	r0, #0	; 0x0
  44499c:	05cd009c 	strbeq	r0, [sp, #156]
  4449a0:	13a03001 	movne	r3, #1	; 0x1
  4449a4:	15cd309c 	strbne	r3, [sp, #156]
  4449a8:	e5940070 	ldr	r0, [r4, #112]
  4449ac:	e28d30a4 	add	r3, sp, #164	; 0xa4
  4449b0:	e58d3088 	str	r3, [sp, #136]
  4449b4:	eb1493ca 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4449b8:	ea00001b 	b	444a2c <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x49c>
  4449bc:	00000000 	.word	0x00000000
  4449c0:	497423f0 	.word	0x497423f0
  4449c4:	42c80000 	.word	0x42c80000
  4449c8:	3e99999a 	.word	0x3e99999a
  4449cc:	3f0a3d71 	.word	0x3f0a3d71
  4449d0:	00a40e9c 	.word	0x00a40e9c
  4449d4:	000025b4 	.word	0x000025b4
  4449d8:	0000192c 	.word	0x0000192c
  4449dc:	000026a0 	.word	0x000026a0
  4449e0:	0000084c 	.word	0x0000084c
  4449e4:	008f1e74 	.word	0x008f1e74
  4449e8:	00003600 	.word	0x00003600
  4449ec:	008e5050 	.word	0x008e5050
  4449f0:	008f2228 	.word	0x008f2228
  4449f4:	008e5084 	.word	0x008e5084
  4449f8:	008e5018 	.word	0x008e5018
  4449fc:	008f21f0 	.word	0x008f21f0
  444a00:	008e504c 	.word	0x008e504c
  444a04:	008e4ff0 	.word	0x008e4ff0
  444a08:	008f21c8 	.word	0x008f21c8
  444a0c:	008e5024 	.word	0x008e5024
  444a10:	008e4fc8 	.word	0x008e4fc8
  444a14:	008f21a0 	.word	0x008f21a0
  444a18:	008e4ffc 	.word	0x008e4ffc
  444a1c:	008e4fa0 	.word	0x008e4fa0
  444a20:	008f2178 	.word	0x008f2178
  444a24:	008e4fd4 	.word	0x008e4fd4
  444a28:	00000000 	.word	0x00000000
  444a2c:	e51f1050 	ldr	r1, [pc, #-80]	; 4449e4 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x454>
  444a30:	e300214d 	movw	r2, #333	; 0x14d
  444a34:	e3a03001 	mov	r3, #1	; 0x1
  444a38:	e3a00014 	mov	r0, #20	; 0x14
  444a3c:	e08f1001 	add	r1, pc, r1
  444a40:	e594a070 	ldr	sl, [r4, #112]
  444a44:	ebfd1e18 	bl	38c2ac <_Z11CustomAllocjPKcii>
  444a48:	ed808a01 	fsts	s16, [r0, #4]
  444a4c:	e5804000 	str	r4, [r0]
  444a50:	ed808a02 	fsts	s16, [r0, #8]
  444a54:	e580800c 	str	r8, [r0, #12]
  444a58:	e5808010 	str	r8, [r0, #16]
  444a5c:	e58a00a4 	str	r0, [sl, #164]
  444a60:	e5940070 	ldr	r0, [r4, #112]
  444a64:	eb149437 	bl	969b48 <_ZN6b2Body13ResetMassDataEv>
  444a68:	e51f3088 	ldr	r3, [pc, #-136]	; 4449e8 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x458>
  444a6c:	e1a02008 	mov	r2, r8
  444a70:	e1a01004 	mov	r1, r4
  444a74:	e7950003 	ldr	r0, [r5, r3]
  444a78:	eb066476 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  444a7c:	e5943070 	ldr	r3, [r4, #112]
  444a80:	edd67a01 	flds	s15, [r6, #4]
  444a84:	edd66a00 	flds	s13, [r6]
  444a88:	e5941084 	ldr	r1, [r4, #132]
  444a8c:	e5932000 	ldr	r2, [r3]
  444a90:	e1520008 	cmp	r2, r8
  444a94:	0a00000b 	beq	444ac8 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x538>
  444a98:	ee061a10 	fmsr	s12, r1
  444a9c:	eeb87ac6 	fsitos	s14, s12
  444aa0:	ee677a27 	fmuls	s15, s14, s15
  444aa4:	ee267a87 	fmuls	s14, s13, s14
  444aa8:	ee676aa7 	fmuls	s13, s15, s15
  444aac:	ee476a07 	fmacs	s13, s14, s14
  444ab0:	eef46ac8 	fcmpes	s13, s16
  444ab4:	eef1fa10 	fmstat
  444ab8:	ca000097 	bgt	444d1c <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x78c>
  444abc:	ed837a15 	fsts	s14, [r3, #84]
  444ac0:	edc37a16 	fsts	s15, [r3, #88]
  444ac4:	e5943070 	ldr	r3, [r4, #112]
  444ac8:	e1d320b4 	ldrh	r2, [r3, #4]
  444acc:	e3a01000 	mov	r1, #0	; 0x0
  444ad0:	e3120b01 	tst	r2, #1024	; 0x400
  444ad4:	0d5f7a2d 	fldseq	s15, [pc, #-180]
  444ad8:	03822b01 	orreq	r2, r2, #1024	; 0x400
  444adc:	0dc37a28 	fstseq	s15, [r3, #160]
  444ae0:	01c320b4 	strheq	r2, [r3, #4]
  444ae4:	e1a02001 	mov	r2, r1
  444ae8:	e594002c 	ldr	r0, [r4, #44]
  444aec:	ebfe7171 	bl	3e10b8 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  444af0:	e1a00004 	mov	r0, r4
  444af4:	eb000172 	bl	4450c4 <_ZNK10Projectile9isMissileEv>
  444af8:	e3500000 	cmp	r0, #0	; 0x0
  444afc:	1a000043 	bne	444c10 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x680>
  444b00:	e5943074 	ldr	r3, [r4, #116]
  444b04:	e2831e8e 	add	r1, r3, #2272	; 0x8e0
  444b08:	e2811008 	add	r1, r1, #8	; 0x8
  444b0c:	edd17a00 	flds	s15, [r1]
  444b10:	eeb49ae7 	fcmpes	s18, s15
  444b14:	eef1fa10 	fmstat
  444b18:	4e192a10 	fmrsmi	r2, s18
  444b1c:	458328e8 	strmi	r2, [r3, #2280]
  444b20:	e594206c 	ldr	r2, [r4, #108]
  444b24:	45943074 	ldrmi	r3, [r4, #116]
  444b28:	e3520000 	cmp	r2, #0	; 0x0
  444b2c:	0a000023 	beq	444bc0 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x630>
  444b30:	e1a01003 	mov	r1, r3
  444b34:	e28d0c01 	add	r0, sp, #256	; 0x100
  444b38:	e5933000 	ldr	r3, [r3]
  444b3c:	e1a0e00f 	mov	lr, pc
  444b40:	e593f06c 	ldr	pc, [r3, #108]
  444b44:	e594306c 	ldr	r3, [r4, #108]
  444b48:	e28d00f4 	add	r0, sp, #244	; 0xf4
  444b4c:	e1a01003 	mov	r1, r3
  444b50:	e5933000 	ldr	r3, [r3]
  444b54:	e1a0e00f 	mov	lr, pc
  444b58:	e593f06c 	ldr	pc, [r3, #108]
  444b5c:	eddd7a3e 	flds	s15, [sp, #248]
  444b60:	ed9d7a41 	flds	s14, [sp, #260]
  444b64:	ee377a67 	fsubs	s14, s14, s15
  444b68:	ed9d6a40 	flds	s12, [sp, #256]
  444b6c:	eddd6a3d 	flds	s13, [sp, #244]
  444b70:	e5943074 	ldr	r3, [r4, #116]
  444b74:	e2831e8e 	add	r1, r3, #2272	; 0x8e0
  444b78:	e2811008 	add	r1, r1, #8	; 0x8
  444b7c:	edd17a00 	flds	s15, [r1]
  444b80:	ee277a07 	fmuls	s14, s14, s14
  444b84:	ee766a66 	fsubs	s13, s12, s13
  444b88:	ed9d6a42 	flds	s12, [sp, #264]
  444b8c:	ee067aa6 	fmacs	s14, s13, s13
  444b90:	eddd6a3f 	flds	s13, [sp, #252]
  444b94:	ee766a66 	fsubs	s13, s12, s13
  444b98:	ee067aa6 	fmacs	s14, s13, s13
  444b9c:	eeb17ac7 	fsqrts	s14, s14
  444ba0:	eef47ac7 	fcmpes	s15, s14
  444ba4:	eef1fa10 	fmstat
  444ba8:	5a00001d 	bpl	444c24 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x694>
  444bac:	e3a02000 	mov	r2, #0	; 0x0
  444bb0:	e584206c 	str	r2, [r4, #108]
  444bb4:	edd17a00 	flds	s15, [r1]
  444bb8:	eeb07a67 	fcpys	s14, s15
  444bbc:	ea00001b 	b	444c30 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x6a0>
  444bc0:	e283ee8e 	add	lr, r3, #2272	; 0x8e0
  444bc4:	e28ee008 	add	lr, lr, #8	; 0x8
  444bc8:	edde7a00 	flds	s15, [lr]
  444bcc:	eeb07a67 	fcpys	s14, s15
  444bd0:	ea000016 	b	444c30 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x6a0>
  444bd4:	eeb15ae7 	fsqrts	s10, s15
  444bd8:	eeb45a45 	fcmps	s10, s10
  444bdc:	eef1fa10 	fmstat
  444be0:	1a000045 	bne	444cfc <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x76c>
  444be4:	eef77a00 	fconsts	s15, #112
  444be8:	eec77a85 	fdivs	s15, s15, s10
  444bec:	ee655aa7 	fmuls	s11, s11, s15
  444bf0:	ee266a27 	fmuls	s12, s12, s15
  444bf4:	edcd5a33 	fsts	s11, [sp, #204]
  444bf8:	ee666aa7 	fmuls	s13, s13, s15
  444bfc:	ed8d6a30 	fsts	s12, [sp, #192]
  444c00:	ee677a27 	fmuls	s15, s14, s15
  444c04:	edcd6a31 	fsts	s13, [sp, #196]
  444c08:	edcd7a32 	fsts	s15, [sp, #200]
  444c0c:	eafffec1 	b	444718 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x188>
  444c10:	e1a00004 	mov	r0, r4
  444c14:	eb00010d 	bl	445050 <_ZN10Projectile14startFuseTimerEv>
  444c18:	e28ddf53 	add	sp, sp, #332	; 0x14c
  444c1c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  444c20:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  444c24:	e594206c 	ldr	r2, [r4, #108]
  444c28:	e3520000 	cmp	r2, #0	; 0x0
  444c2c:	0affffe1 	beq	444bb8 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x628>
  444c30:	e5941084 	ldr	r1, [r4, #132]
  444c34:	edd46a39 	flds	s13, [r4, #228]
  444c38:	e3520000 	cmp	r2, #0	; 0x0
  444c3c:	e1a01081 	lsl	r1, r1, #1
  444c40:	ee071a90 	fmsr	s15, r1
  444c44:	eef87ae7 	fsitos	s15, s15
  444c48:	ee877a27 	fdivs	s14, s14, s15
  444c4c:	eef27a04 	fconsts	s15, #36
  444c50:	ee677a27 	fmuls	s15, s14, s15
  444c54:	ee877aa6 	fdivs	s14, s15, s13
  444c58:	edc47a35 	fsts	s15, [r4, #212]
  444c5c:	ed847a37 	fsts	s14, [r4, #220]
  444c60:	0a000017 	beq	444cc4 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x734>
  444c64:	e1a01003 	mov	r1, r3
  444c68:	e28d00e8 	add	r0, sp, #232	; 0xe8
  444c6c:	e5933000 	ldr	r3, [r3]
  444c70:	e1a0e00f 	mov	lr, pc
  444c74:	e593f06c 	ldr	pc, [r3, #108]
  444c78:	e594306c 	ldr	r3, [r4, #108]
  444c7c:	e28d00dc 	add	r0, sp, #220	; 0xdc
  444c80:	e1a01003 	mov	r1, r3
  444c84:	e5933000 	ldr	r3, [r3]
  444c88:	e1a0e00f 	mov	lr, pc
  444c8c:	e593f06c 	ldr	pc, [r3, #108]
  444c90:	eef86a00 	fconsts	s13, #128
  444c94:	ed946a35 	flds	s12, [r4, #212]
  444c98:	eddd5a3c 	flds	s11, [sp, #240]
  444c9c:	edd47a39 	flds	s15, [r4, #228]
  444ca0:	ed947a37 	flds	s14, [r4, #220]
  444ca4:	ee666a26 	fmuls	s13, s12, s13
  444ca8:	ed9d6a39 	flds	s12, [sp, #228]
  444cac:	ee356ac6 	fsubs	s12, s11, s12
  444cb0:	eec66aa7 	fdivs	s13, s13, s15
  444cb4:	eec67a27 	fdivs	s15, s12, s15
  444cb8:	eec77aa6 	fdivs	s15, s15, s13
  444cbc:	ee777a27 	fadds	s15, s14, s15
  444cc0:	edc47a37 	fsts	s15, [r4, #220]
  444cc4:	eef77a00 	fconsts	s15, #112
  444cc8:	e5940024 	ldr	r0, [r4, #36]
  444ccc:	ed977a02 	flds	s14, [r7, #8]
  444cd0:	ed847a38 	fsts	s14, [r4, #224]
  444cd4:	ed1f7aad 	flds	s14, [pc, #-692]
  444cd8:	ed847a2c 	fsts	s14, [r4, #176]
  444cdc:	e5903000 	ldr	r3, [r0]
  444ce0:	e28d10d0 	add	r1, sp, #208	; 0xd0
  444ce4:	e5933098 	ldr	r3, [r3, #152]
  444ce8:	edcd7a36 	fsts	s15, [sp, #216]
  444cec:	edcd7a34 	fsts	s15, [sp, #208]
  444cf0:	edcd7a35 	fsts	s15, [sp, #212]
  444cf4:	e12fff33 	blx	r3
  444cf8:	eaffffc6 	b	444c18 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x688>
  444cfc:	ee170a90 	fmrs	r0, s15
  444d00:	ebfcaec8 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  444d04:	ed9d6a30 	flds	s12, [sp, #192]
  444d08:	eddd6a31 	flds	s13, [sp, #196]
  444d0c:	ed9d7a32 	flds	s14, [sp, #200]
  444d10:	eddd5a33 	flds	s11, [sp, #204]
  444d14:	ee050a10 	fmsr	s10, r0
  444d18:	eaffffb1 	b	444be4 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x654>
  444d1c:	e1d320b4 	ldrh	r2, [r3, #4]
  444d20:	e3120b01 	tst	r2, #1024	; 0x400
  444d24:	0d838a28 	fstseq	s16, [r3, #160]
  444d28:	03822b01 	orreq	r2, r2, #1024	; 0x400
  444d2c:	01c320b4 	strheq	r2, [r3, #4]
  444d30:	eaffff61 	b	444abc <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x52c>
  444d34:	e51f0350 	ldr	r0, [pc, #-848]	; 4449ec <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x45c>
  444d38:	e3a010a6 	mov	r1, #166	; 0xa6
  444d3c:	e51f2354 	ldr	r2, [pc, #-852]	; 4449f0 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x460>
  444d40:	e51f3354 	ldr	r3, [pc, #-852]	; 4449f4 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x464>
  444d44:	e08f0000 	add	r0, pc, r0
  444d48:	e08f2002 	add	r2, pc, r2
  444d4c:	e08f3003 	add	r3, pc, r3
  444d50:	ebfcb18a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  444d54:	e5940024 	ldr	r0, [r4, #36]
  444d58:	e3a01000 	mov	r1, #0	; 0x0
  444d5c:	eb094fe7 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  444d60:	e5943024 	ldr	r3, [r4, #36]
  444d64:	e3530000 	cmp	r3, #0	; 0x0
  444d68:	1afffe78 	bne	444750 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x1c0>
  444d6c:	e51f037c 	ldr	r0, [pc, #-892]	; 4449f8 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x468>
  444d70:	e3a010a6 	mov	r1, #166	; 0xa6
  444d74:	e51f2380 	ldr	r2, [pc, #-896]	; 4449fc <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x46c>
  444d78:	e51f3380 	ldr	r3, [pc, #-896]	; 444a00 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x470>
  444d7c:	e08f0000 	add	r0, pc, r0
  444d80:	e08f2002 	add	r2, pc, r2
  444d84:	e08f3003 	add	r3, pc, r3
  444d88:	ebfcb17c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  444d8c:	e5943024 	ldr	r3, [r4, #36]
  444d90:	eafffe6e 	b	444750 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x1c0>
  444d94:	e51f0398 	ldr	r0, [pc, #-920]	; 444a04 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x474>
  444d98:	e3a010a6 	mov	r1, #166	; 0xa6
  444d9c:	e51f239c 	ldr	r2, [pc, #-924]	; 444a08 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x478>
  444da0:	e51f339c 	ldr	r3, [pc, #-924]	; 444a0c <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x47c>
  444da4:	e08f0000 	add	r0, pc, r0
  444da8:	e08f2002 	add	r2, pc, r2
  444dac:	e08f3003 	add	r3, pc, r3
  444db0:	ebfcb172 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  444db4:	e5943024 	ldr	r3, [r4, #36]
  444db8:	eafffeae 	b	444878 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x2e8>
  444dbc:	e51f03b4 	ldr	r0, [pc, #-948]	; 444a10 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x480>
  444dc0:	e3a010a6 	mov	r1, #166	; 0xa6
  444dc4:	e51f23b8 	ldr	r2, [pc, #-952]	; 444a14 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x484>
  444dc8:	e51f33b8 	ldr	r3, [pc, #-952]	; 444a18 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x488>
  444dcc:	e08f0000 	add	r0, pc, r0
  444dd0:	e08f2002 	add	r2, pc, r2
  444dd4:	e08f3003 	add	r3, pc, r3
  444dd8:	ebfcb168 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  444ddc:	e5943024 	ldr	r3, [r4, #36]
  444de0:	eafffe1b 	b	444654 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0xc4>
  444de4:	e51f03d0 	ldr	r0, [pc, #-976]	; 444a1c <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x48c>
  444de8:	e3a010a6 	mov	r1, #166	; 0xa6
  444dec:	e51f23d4 	ldr	r2, [pc, #-980]	; 444a20 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x490>
  444df0:	e51f33d4 	ldr	r3, [pc, #-980]	; 444a24 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x494>
  444df4:	e08f0000 	add	r0, pc, r0
  444df8:	e08f2002 	add	r2, pc, r2
  444dfc:	e08f3003 	add	r3, pc, r3
  444e00:	ebfcb15e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  444e04:	e5940024 	ldr	r0, [r4, #36]
  444e08:	eafffe26 	b	4446a8 <_ZN10Projectile6launchEN6glitch4core8vector3dIfEES3_f+0x118>
