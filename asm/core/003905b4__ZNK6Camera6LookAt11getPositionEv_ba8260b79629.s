/* _ZNK6Camera6LookAt11getPositionEv
 * Camera::LookAt::getPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8297
 * Address: 0x003905b4  Size: 0x3f8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera; source candidate from embedded path
 * Source file candidate: Camera.cpp
 * Section: .text
 * Alias symbol indices: 8297
 * Status: analysis listing
 */

003905b4 <_ZNK6Camera6LookAt11getPositionEv>:
  3905b4:	e92d4070 	push	{r4, r5, r6, lr}
  3905b8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  3905bc:	e1a06001 	mov	r6, r1
  3905c0:	e5911000 	ldr	r1, [r1]
  3905c4:	e24dd050 	sub	sp, sp, #80	; 0x50
  3905c8:	e1a05000 	mov	r5, r0
  3905cc:	e3510000 	cmp	r1, #0	; 0x0
  3905d0:	0a0000ea 	beq	390980 <_ZNK6Camera6LookAt11getPositionEv+0x3cc>
  3905d4:	e59130d8 	ldr	r3, [r1, #216]
  3905d8:	e3530000 	cmp	r3, #0	; 0x0
  3905dc:	0a000054 	beq	390734 <_ZNK6Camera6LookAt11getPositionEv+0x180>
  3905e0:	e59f33c0 	ldr	r3, [pc, #960]	; 3909a8 <_ZNK6Camera6LookAt11getPositionEv+0x3f4>
  3905e4:	e79f3003 	ldr	r3, [pc, r3]
  3905e8:	e5933000 	ldr	r3, [r3]
  3905ec:	e1a00003 	mov	r0, r3
  3905f0:	e5933000 	ldr	r3, [r3]
  3905f4:	e1a0e00f 	mov	lr, pc
  3905f8:	e593f140 	ldr	pc, [r3, #320]
  3905fc:	e3500000 	cmp	r0, #0	; 0x0
  390600:	05961000 	ldreq	r1, [r6]
  390604:	0a00004a 	beq	390734 <_ZNK6Camera6LookAt11getPositionEv+0x180>
  390608:	e5963000 	ldr	r3, [r6]
  39060c:	e59330d8 	ldr	r3, [r3, #216]
  390610:	e1a00003 	mov	r0, r3
  390614:	e5933000 	ldr	r3, [r3]
  390618:	e1a0e00f 	mov	lr, pc
  39061c:	e593f050 	ldr	pc, [r3, #80]
  390620:	ed907a00 	flds	s14, [r0]
  390624:	edd07a05 	flds	s15, [r0, #20]
  390628:	ee376a27 	fadds	s12, s14, s15
  39062c:	edd06a0a 	flds	s13, [r0, #40]
  390630:	e1a04000 	mov	r4, r0
  390634:	ee366a26 	fadds	s12, s12, s13
  390638:	eeb56ac0 	fcmpezs	s12
  39063c:	eef1fa10 	fmstat
  390640:	ca000041 	bgt	39074c <_ZNK6Camera6LookAt11getPositionEv+0x198>
  390644:	eeb47ae7 	fcmpes	s14, s15
  390648:	eef1fa10 	fmstat
  39064c:	da00001a 	ble	3906bc <_ZNK6Camera6LookAt11getPositionEv+0x108>
  390650:	eeb47ae6 	fcmpes	s14, s13
  390654:	eef1fa10 	fmstat
  390658:	da000017 	ble	3906bc <_ZNK6Camera6LookAt11getPositionEv+0x108>
  39065c:	eeb76a00 	fconsts	s12, #112
  390660:	ee377a06 	fadds	s14, s14, s12
  390664:	ee777a67 	fsubs	s15, s14, s15
  390668:	ee776ae6 	fsubs	s13, s15, s13
  39066c:	eeb16ae6 	fsqrts	s12, s13
  390670:	eeb46a46 	fcmps	s12, s12
  390674:	eef1fa10 	fmstat
  390678:	1a0000c5 	bne	390994 <_ZNK6Camera6LookAt11getPositionEv+0x3e0>
  39067c:	eeb67a00 	fconsts	s14, #96
  390680:	edd43a01 	flds	s7, [r4, #4]
  390684:	edd45a04 	flds	s11, [r4, #16]
  390688:	ed944a08 	flds	s8, [r4, #32]
  39068c:	edd46a02 	flds	s13, [r4, #8]
  390690:	edd44a09 	flds	s9, [r4, #36]
  390694:	ed945a06 	flds	s10, [r4, #24]
  390698:	eec77a06 	fdivs	s15, s14, s12
  39069c:	ee735aa5 	fadds	s11, s7, s11
  3906a0:	ee746a26 	fadds	s13, s8, s13
  3906a4:	ee345ac5 	fsubs	s10, s9, s10
  3906a8:	ee669a07 	fmuls	s19, s12, s14
  3906ac:	ee278a85 	fmuls	s16, s15, s10
  3906b0:	ee678aa5 	fmuls	s17, s15, s11
  3906b4:	ee279aa6 	fmuls	s18, s15, s13
  3906b8:	ea00003b 	b	3907ac <_ZNK6Camera6LookAt11getPositionEv+0x1f8>
  3906bc:	eef47ae6 	fcmpes	s15, s13
  3906c0:	eef1fa10 	fmstat
  3906c4:	da000092 	ble	390914 <_ZNK6Camera6LookAt11getPositionEv+0x360>
  3906c8:	eeb76a00 	fconsts	s12, #112
  3906cc:	ee777a86 	fadds	s15, s15, s12
  3906d0:	ee377ac7 	fsubs	s14, s15, s14
  3906d4:	ee776a66 	fsubs	s13, s14, s13
  3906d8:	eeb16ae6 	fsqrts	s12, s13
  3906dc:	eeb46a46 	fcmps	s12, s12
  3906e0:	eef1fa10 	fmstat
  3906e4:	0a000002 	beq	3906f4 <_ZNK6Camera6LookAt11getPositionEv+0x140>
  3906e8:	ee160a90 	fmrs	r0, s13
  3906ec:	ebff804d 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  3906f0:	ee060a10 	fmsr	s12, r0
  3906f4:	eeb67a00 	fconsts	s14, #96
  3906f8:	edd43a01 	flds	s7, [r4, #4]
  3906fc:	edd45a04 	flds	s11, [r4, #16]
  390700:	ed944a06 	flds	s8, [r4, #24]
  390704:	edd46a09 	flds	s13, [r4, #36]
  390708:	edd44a02 	flds	s9, [r4, #8]
  39070c:	ed945a08 	flds	s10, [r4, #32]
  390710:	eec77a06 	fdivs	s15, s14, s12
  390714:	ee735aa5 	fadds	s11, s7, s11
  390718:	ee746a26 	fadds	s13, s8, s13
  39071c:	ee345ac5 	fsubs	s10, s9, s10
  390720:	ee668a07 	fmuls	s17, s12, s14
  390724:	ee278a85 	fmuls	s16, s15, s10
  390728:	ee679aa5 	fmuls	s19, s15, s11
  39072c:	ee279aa6 	fmuls	s18, s15, s13
  390730:	ea00001d 	b	3907ac <_ZNK6Camera6LookAt11getPositionEv+0x1f8>
  390734:	e1a00005 	mov	r0, r5
  390738:	eb0c2068 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  39073c:	e1a00005 	mov	r0, r5
  390740:	e28dd050 	add	sp, sp, #80	; 0x50
  390744:	ecbd8b04 	vldmia	sp!, {d8-d9}
  390748:	e8bd8070 	pop	{r4, r5, r6, pc}
  39074c:	eef77a00 	fconsts	s15, #112
  390750:	ee366a27 	fadds	s12, s12, s15
  390754:	eef17ac6 	fsqrts	s15, s12
  390758:	eef47a67 	fcmps	s15, s15
  39075c:	eef1fa10 	fmstat
  390760:	0a000002 	beq	390770 <_ZNK6Camera6LookAt11getPositionEv+0x1bc>
  390764:	ee160a10 	fmrs	r0, s12
  390768:	ebff802e 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  39076c:	ee070a90 	fmsr	s15, r0
  390770:	eef66a00 	fconsts	s13, #96
  390774:	edd43a09 	flds	s7, [r4, #36]
  390778:	edd45a06 	flds	s11, [r4, #24]
  39077c:	ed944a02 	flds	s8, [r4, #8]
  390780:	ed946a08 	flds	s12, [r4, #32]
  390784:	edd44a04 	flds	s9, [r4, #16]
  390788:	ed945a01 	flds	s10, [r4, #4]
  39078c:	ee867aa7 	fdivs	s14, s13, s15
  390790:	ee735ae5 	fsubs	s11, s7, s11
  390794:	ee346a46 	fsubs	s12, s8, s12
  390798:	ee345ac5 	fsubs	s10, s9, s10
  39079c:	ee278aa6 	fmuls	s16, s15, s13
  3907a0:	ee279a05 	fmuls	s18, s14, s10
  3907a4:	ee679a25 	fmuls	s19, s14, s11
  3907a8:	ee678a06 	fmuls	s17, s14, s12
  3907ac:	eef18a68 	fnegs	s17, s17
  3907b0:	ee687aa8 	fmuls	s15, s17, s17
  3907b4:	eef19a69 	fnegs	s19, s19
  3907b8:	ee497aa9 	fmacs	s15, s19, s19
  3907bc:	eeb19a49 	fnegs	s18, s18
  3907c0:	ee497a09 	fmacs	s15, s18, s18
  3907c4:	ee487a08 	fmacs	s15, s16, s16
  3907c8:	eef57a40 	fcmpzs	s15
  3907cc:	eef1fa10 	fmstat
  3907d0:	0a000006 	beq	3907f0 <_ZNK6Camera6LookAt11getPositionEv+0x23c>
  3907d4:	ee170a90 	fmrs	r0, s15
  3907d8:	ebffe261 	bl	389164 <_ZN6glitch4core21reciprocal_squarerootEf>
  3907dc:	ee070a90 	fmsr	s15, r0
  3907e0:	ee288a27 	fmuls	s16, s16, s15
  3907e4:	ee699aa7 	fmuls	s19, s19, s15
  3907e8:	ee688aa7 	fmuls	s17, s17, s15
  3907ec:	ee299a27 	fmuls	s18, s18, s15
  3907f0:	eeb77a00 	fconsts	s14, #112
  3907f4:	e28d2038 	add	r2, sp, #56	; 0x38
  3907f8:	e28d1044 	add	r1, sp, #68	; 0x44
  3907fc:	e28d0010 	add	r0, sp, #16	; 0x10
  390800:	eddf7a67 	flds	s15, [pc, #412]
  390804:	edcd7a04 	fsts	s15, [sp, #16]
  390808:	edcd7a05 	fsts	s15, [sp, #20]
  39080c:	edcd7a06 	fsts	s15, [sp, #24]
  390810:	ed8d7a07 	fsts	s14, [sp, #28]
  390814:	ed946a01 	flds	s12, [r4, #4]
  390818:	ed947a02 	flds	s14, [r4, #8]
  39081c:	edd46a00 	flds	s13, [r4]
  390820:	ed8d6a12 	fsts	s12, [sp, #72]
  390824:	edcd6a11 	fsts	s13, [sp, #68]
  390828:	ed8d7a13 	fsts	s14, [sp, #76]
  39082c:	edd46a00 	flds	s13, [r4]
  390830:	ed947a01 	flds	s14, [r4, #4]
  390834:	edcd6a0e 	fsts	s13, [sp, #56]
  390838:	ed8d7a0f 	fsts	s14, [sp, #60]
  39083c:	edcd7a10 	fsts	s15, [sp, #64]
  390840:	ebffe2c1 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  390844:	e5963000 	ldr	r3, [r6]
  390848:	e28d002c 	add	r0, sp, #44	; 0x2c
  39084c:	e59310d8 	ldr	r1, [r3, #216]
  390850:	eb0c2022 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  390854:	eddd5a05 	flds	s11, [sp, #20]
  390858:	ed9d5a04 	flds	s10, [sp, #16]
  39085c:	eddd4a06 	flds	s9, [sp, #24]
  390860:	ee257a88 	fmuls	s14, s11, s16
  390864:	ed9d4a07 	flds	s8, [sp, #28]
  390868:	e5963000 	ldr	r3, [r6]
  39086c:	e1a00003 	mov	r0, r3
  390870:	ee256a29 	fmuls	s12, s10, s19
  390874:	ee656a08 	fmuls	s13, s10, s16
  390878:	ee647a88 	fmuls	s15, s9, s16
  39087c:	ee146a08 	fmscs	s12, s8, s16
  390880:	ee446a29 	fmacs	s13, s8, s19
  390884:	ee047a28 	fmacs	s14, s8, s17
  390888:	ee497a04 	fmacs	s15, s18, s8
  39088c:	ee056ae8 	fnmacs	s12, s11, s17
  390890:	ee496a25 	fmacs	s13, s18, s11
  390894:	ee047aa9 	fmacs	s14, s9, s19
  390898:	ee457a28 	fmacs	s15, s10, s17
  39089c:	ee096a64 	fnmacs	s12, s18, s9
  3908a0:	ee457ae9 	fnmacs	s15, s11, s19
  3908a4:	ed8d6a03 	fsts	s12, [sp, #12]
  3908a8:	ee446ae8 	fnmacs	s13, s9, s17
  3908ac:	edcd7a02 	fsts	s15, [sp, #8]
  3908b0:	ee097a45 	fnmacs	s14, s18, s10
  3908b4:	edcd6a00 	fsts	s13, [sp]
  3908b8:	ed8d7a01 	fsts	s14, [sp, #4]
  3908bc:	e5933000 	ldr	r3, [r3]
  3908c0:	e1a0e00f 	mov	lr, pc
  3908c4:	e593f0a4 	ldr	pc, [r3, #164]
  3908c8:	e1a0100d 	mov	r1, sp
  3908cc:	e1a02000 	mov	r2, r0
  3908d0:	e28d0020 	add	r0, sp, #32	; 0x20
  3908d4:	ebffe27b 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  3908d8:	ed9d7a0c 	flds	s14, [sp, #48]
  3908dc:	eddd7a0d 	flds	s15, [sp, #52]
  3908e0:	ed857a01 	fsts	s14, [r5, #4]
  3908e4:	eddd5a0b 	flds	s11, [sp, #44]
  3908e8:	edc57a02 	fsts	s15, [r5, #8]
  3908ec:	eddd6a0a 	flds	s13, [sp, #40]
  3908f0:	ed9d6a08 	flds	s12, [sp, #32]
  3908f4:	ee777aa6 	fadds	s15, s15, s13
  3908f8:	ee356a86 	fadds	s12, s11, s12
  3908fc:	eddd5a09 	flds	s11, [sp, #36]
  390900:	edc57a02 	fsts	s15, [r5, #8]
  390904:	ee377a25 	fadds	s14, s14, s11
  390908:	ed856a00 	fsts	s12, [r5]
  39090c:	ed857a01 	fsts	s14, [r5, #4]
  390910:	eaffff89 	b	39073c <_ZNK6Camera6LookAt11getPositionEv+0x188>
  390914:	eeb76a00 	fconsts	s12, #112
  390918:	ee766a86 	fadds	s13, s13, s12
  39091c:	ee367ac7 	fsubs	s14, s13, s14
  390920:	ee777a67 	fsubs	s15, s14, s15
  390924:	eeb16ae7 	fsqrts	s12, s15
  390928:	eeb46a46 	fcmps	s12, s12
  39092c:	eef1fa10 	fmstat
  390930:	0a000002 	beq	390940 <_ZNK6Camera6LookAt11getPositionEv+0x38c>
  390934:	ee170a90 	fmrs	r0, s15
  390938:	ebff7fba 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  39093c:	ee060a10 	fmsr	s12, r0
  390940:	eeb67a00 	fconsts	s14, #96
  390944:	edd43a02 	flds	s7, [r4, #8]
  390948:	edd45a08 	flds	s11, [r4, #32]
  39094c:	ed944a06 	flds	s8, [r4, #24]
  390950:	edd46a09 	flds	s13, [r4, #36]
  390954:	edd44a04 	flds	s9, [r4, #16]
  390958:	ed945a01 	flds	s10, [r4, #4]
  39095c:	eec77a06 	fdivs	s15, s14, s12
  390960:	ee735aa5 	fadds	s11, s7, s11
  390964:	ee746a26 	fadds	s13, s8, s13
  390968:	ee345ac5 	fsubs	s10, s9, s10
  39096c:	ee269a07 	fmuls	s18, s12, s14
  390970:	ee278a85 	fmuls	s16, s15, s10
  390974:	ee679aa5 	fmuls	s19, s15, s11
  390978:	ee678aa6 	fmuls	s17, s15, s13
  39097c:	eaffff8a 	b	3907ac <_ZNK6Camera6LookAt11getPositionEv+0x1f8>
  390980:	eddf7a07 	flds	s15, [pc, #28]
  390984:	edc07a02 	fsts	s15, [r0, #8]
  390988:	edc07a00 	fsts	s15, [r0]
  39098c:	edc07a01 	fsts	s15, [r0, #4]
  390990:	eaffff69 	b	39073c <_ZNK6Camera6LookAt11getPositionEv+0x188>
  390994:	ee160a90 	fmrs	r0, s13
  390998:	ebff7fa2 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  39099c:	ee060a10 	fmsr	s12, r0
  3909a0:	eaffff35 	b	39067c <_ZNK6Camera6LookAt11getPositionEv+0xc8>
  3909a4:	00000000 	.word	0x00000000
  3909a8:	00af8608 	.word	0x00af8608
