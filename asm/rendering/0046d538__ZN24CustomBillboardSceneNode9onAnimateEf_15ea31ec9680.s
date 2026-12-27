/* _ZN24CustomBillboardSceneNode9onAnimateEf
 * CustomBillboardSceneNode::onAnimate(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31655
 * Address: 0x0046d538  Size: 0x4f8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31655
 * Status: analysis listing
 */

0046d538 <_ZN24CustomBillboardSceneNode9onAnimateEf>:
  46d538:	e92d4030 	push	{r4, r5, lr}
  46d53c:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  46d540:	e1a04000 	mov	r4, r0
  46d544:	ee0c1a90 	fmsr	s25, r1
  46d548:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  46d54c:	e1a01004 	mov	r1, r4
  46d550:	e28d006c 	add	r0, sp, #108	; 0x6c
  46d554:	ed9fcaea 	flds	s24, [pc, #936]
  46d558:	eb08ace0 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  46d55c:	eb025010 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  46d560:	eb025a94 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  46d564:	e1a01000 	mov	r1, r0
  46d568:	e28d0060 	add	r0, sp, #96	; 0x60
  46d56c:	eb08acdb 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  46d570:	eb02500b 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  46d574:	eb025a8f 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  46d578:	e5903000 	ldr	r3, [r0]
  46d57c:	e1a0e00f 	mov	lr, pc
  46d580:	e593f104 	ldr	pc, [r3, #260]
  46d584:	ed9d9a19 	flds	s18, [sp, #100]
  46d588:	ed9dba18 	flds	s22, [sp, #96]
  46d58c:	edd07a01 	flds	s15, [r0, #4]
  46d590:	ee399a67 	fsubs	s18, s18, s15
  46d594:	ed907a00 	flds	s14, [r0]
  46d598:	ed8dca1a 	fsts	s24, [sp, #104]
  46d59c:	ee697a09 	fmuls	s15, s18, s18
  46d5a0:	ee3bba47 	fsubs	s22, s22, s14
  46d5a4:	ee4b7a0b 	fmacs	s15, s22, s22
  46d5a8:	ee777a8c 	fadds	s15, s15, s24
  46d5ac:	eef47a4c 	fcmps	s15, s24
  46d5b0:	eef1fa10 	fmstat
  46d5b4:	0a000005 	beq	46d5d0 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x98>
  46d5b8:	ee170a90 	fmrs	r0, s15
  46d5bc:	ebfc6ee8 	bl	389164 <_ZN6glitch4core21reciprocal_squarerootEf>
  46d5c0:	ee070a90 	fmsr	s15, r0
  46d5c4:	ee27ca8c 	fmuls	s24, s15, s24
  46d5c8:	ee2bba27 	fmuls	s22, s22, s15
  46d5cc:	ee299a27 	fmuls	s18, s18, s15
  46d5d0:	ed9f7acb 	flds	s14, [pc, #812]
  46d5d4:	ee6caa07 	fmuls	s21, s24, s14
  46d5d8:	ee7bba6a 	fsubs	s23, s22, s21
  46d5dc:	ee6b8a07 	fmuls	s17, s22, s14
  46d5e0:	ee6b7aab 	fmuls	s15, s23, s23
  46d5e4:	ee7aaac9 	fsubs	s21, s21, s18
  46d5e8:	ee598a07 	fmscs	s17, s18, s14
  46d5ec:	ee4a7aaa 	fmacs	s15, s21, s21
  46d5f0:	ee487aa8 	fmacs	s15, s17, s17
  46d5f4:	eef47a47 	fcmps	s15, s14
  46d5f8:	eef1fa10 	fmstat
  46d5fc:	0a000005 	beq	46d618 <_ZN24CustomBillboardSceneNode9onAnimateEf+0xe0>
  46d600:	ee170a90 	fmrs	r0, s15
  46d604:	ebfc6ed6 	bl	389164 <_ZN6glitch4core21reciprocal_squarerootEf>
  46d608:	ee070a90 	fmsr	s15, r0
  46d60c:	ee688aa7 	fmuls	s17, s17, s15
  46d610:	ee6aaaa7 	fmuls	s21, s21, s15
  46d614:	ee6bbaa7 	fmuls	s23, s23, s15
  46d618:	ee2baa28 	fmuls	s20, s22, s17
  46d61c:	ee6b9a8c 	fmuls	s19, s23, s24
  46d620:	ee1aaa8c 	fmscs	s20, s21, s24
  46d624:	ee589a89 	fmscs	s19, s17, s18
  46d628:	ee2a8a89 	fmuls	s16, s21, s18
  46d62c:	ee6a7a0a 	fmuls	s15, s20, s20
  46d630:	ee1b8a2b 	fmscs	s16, s22, s23
  46d634:	ee497aa9 	fmacs	s15, s19, s19
  46d638:	ee487a08 	fmacs	s15, s16, s16
  46d63c:	eef57a40 	fcmpzs	s15
  46d640:	eef1fa10 	fmstat
  46d644:	0a000005 	beq	46d660 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x128>
  46d648:	ee170a90 	fmrs	r0, s15
  46d64c:	ebfc6ec4 	bl	389164 <_ZN6glitch4core21reciprocal_squarerootEf>
  46d650:	ee070a90 	fmsr	s15, r0
  46d654:	ee288a27 	fmuls	s16, s16, s15
  46d658:	ee699aa7 	fmuls	s19, s19, s15
  46d65c:	ee2aaa27 	fmuls	s20, s20, s15
  46d660:	e1a0000d 	mov	r0, sp
  46d664:	e3a05000 	mov	r5, #0	; 0x0
  46d668:	e5cd5040 	strb	r5, [sp, #64]
  46d66c:	ebfe1dc7 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  46d670:	ee3a7a89 	fadds	s14, s21, s18
  46d674:	e5943000 	ldr	r3, [r4]
  46d678:	eddf7aa1 	flds	s15, [pc, #644]
  46d67c:	edcd7a0e 	fsts	s15, [sp, #56]
  46d680:	edcd7a03 	fsts	s15, [sp, #12]
  46d684:	edcd7a07 	fsts	s15, [sp, #28]
  46d688:	edcd7a0b 	fsts	s15, [sp, #44]
  46d68c:	edcd7a0c 	fsts	s15, [sp, #48]
  46d690:	edcd7a0d 	fsts	s15, [sp, #52]
  46d694:	e5cd5040 	strb	r5, [sp, #64]
  46d698:	edcdba01 	fsts	s23, [sp, #4]
  46d69c:	edcd8a02 	fsts	s17, [sp, #8]
  46d6a0:	ed8dba04 	fsts	s22, [sp, #16]
  46d6a4:	ed8dca06 	fsts	s24, [sp, #24]
  46d6a8:	edcd9a08 	fsts	s19, [sp, #32]
  46d6ac:	ed8daa09 	fsts	s20, [sp, #36]
  46d6b0:	edcdaa00 	fsts	s21, [sp]
  46d6b4:	ed8d9a05 	fsts	s18, [sp, #20]
  46d6b8:	ed8d8a0a 	fsts	s16, [sp, #40]
  46d6bc:	ee377a08 	fadds	s14, s14, s16
  46d6c0:	eef77a00 	fconsts	s15, #112
  46d6c4:	eeb57ac0 	fcmpezs	s14
  46d6c8:	edcd7a0f 	fsts	s15, [sp, #60]
  46d6cc:	e59350a0 	ldr	r5, [r3, #160]
  46d6d0:	eef1fa10 	fmstat
  46d6d4:	ca0000ac 	bgt	46d98c <_ZN24CustomBillboardSceneNode9onAnimateEf+0x454>
  46d6d8:	eef4aac9 	fcmpes	s21, s18
  46d6dc:	eef1fa10 	fmstat
  46d6e0:	da000021 	ble	46d76c <_ZN24CustomBillboardSceneNode9onAnimateEf+0x234>
  46d6e4:	eef4aac8 	fcmpes	s21, s16
  46d6e8:	eef1fa10 	fmstat
  46d6ec:	da00001e 	ble	46d76c <_ZN24CustomBillboardSceneNode9onAnimateEf+0x234>
  46d6f0:	ee7aaaa7 	fadds	s21, s21, s15
  46d6f4:	ee3a9ac9 	fsubs	s18, s21, s18
  46d6f8:	ee398a48 	fsubs	s16, s18, s16
  46d6fc:	eeb17ac8 	fsqrts	s14, s16
  46d700:	eeb47a47 	fcmps	s14, s14
  46d704:	eef1fa10 	fmstat
  46d708:	0a000002 	beq	46d718 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x1e0>
  46d70c:	ee180a10 	fmrs	r0, s16
  46d710:	ebfc0c44 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  46d714:	ee070a10 	fmsr	s14, r0
  46d718:	eef66a00 	fconsts	s13, #96
  46d71c:	eddd5a01 	flds	s11, [sp, #4]
  46d720:	ed9d6a04 	flds	s12, [sp, #16]
  46d724:	ed9d5a08 	flds	s10, [sp, #32]
  46d728:	eddd4a09 	flds	s9, [sp, #36]
  46d72c:	eec67a87 	fdivs	s15, s13, s14
  46d730:	ee356a86 	fadds	s12, s11, s12
  46d734:	eddd5a02 	flds	s11, [sp, #8]
  46d738:	ee755a25 	fadds	s11, s10, s11
  46d73c:	ed9d5a06 	flds	s10, [sp, #24]
  46d740:	ee345ac5 	fsubs	s10, s9, s10
  46d744:	ee276a86 	fmuls	s12, s15, s12
  46d748:	ee275a85 	fmuls	s10, s15, s10
  46d74c:	ed8d6a12 	fsts	s12, [sp, #72]
  46d750:	ee677aa5 	fmuls	s15, s15, s11
  46d754:	ed8d5a14 	fsts	s10, [sp, #80]
  46d758:	ee277a26 	fmuls	s14, s14, s13
  46d75c:	edcd7a13 	fsts	s15, [sp, #76]
  46d760:	eddd6a12 	flds	s13, [sp, #72]
  46d764:	eeb06a45 	fcpys	s12, s10
  46d768:	ea00001e 	b	46d7e8 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x2b0>
  46d76c:	eeb49ac8 	fcmpes	s18, s16
  46d770:	eef1fa10 	fmstat
  46d774:	da000063 	ble	46d908 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x3d0>
  46d778:	eef77a00 	fconsts	s15, #112
  46d77c:	ee399a27 	fadds	s18, s18, s15
  46d780:	ee79aa6a 	fsubs	s21, s18, s21
  46d784:	ee3a8ac8 	fsubs	s16, s21, s16
  46d788:	eef17ac8 	fsqrts	s15, s16
  46d78c:	eef47a67 	fcmps	s15, s15
  46d790:	eef1fa10 	fmstat
  46d794:	1a000099 	bne	46da00 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x4c8>
  46d798:	eef66a00 	fconsts	s13, #96
  46d79c:	eddd5a06 	flds	s11, [sp, #24]
  46d7a0:	ed9d6a09 	flds	s12, [sp, #36]
  46d7a4:	ed9d5a02 	flds	s10, [sp, #8]
  46d7a8:	ee867aa7 	fdivs	s14, s13, s15
  46d7ac:	ee356a86 	fadds	s12, s11, s12
  46d7b0:	eddd5a08 	flds	s11, [sp, #32]
  46d7b4:	ee755a65 	fsubs	s11, s10, s11
  46d7b8:	ee676aa6 	fmuls	s13, s15, s13
  46d7bc:	ee677a25 	fmuls	s15, s14, s11
  46d7c0:	edcd6a12 	fsts	s13, [sp, #72]
  46d7c4:	edcd7a14 	fsts	s15, [sp, #80]
  46d7c8:	ee676a06 	fmuls	s13, s14, s12
  46d7cc:	eddd7a04 	flds	s15, [sp, #16]
  46d7d0:	ed9d6a01 	flds	s12, [sp, #4]
  46d7d4:	ee767a27 	fadds	s15, s12, s15
  46d7d8:	edcd6a13 	fsts	s13, [sp, #76]
  46d7dc:	ed9d6a14 	flds	s12, [sp, #80]
  46d7e0:	eddd6a12 	flds	s13, [sp, #72]
  46d7e4:	ee277a27 	fmuls	s14, s14, s15
  46d7e8:	eef16a66 	fnegs	s13, s13
  46d7ec:	ee667aa6 	fmuls	s15, s13, s13
  46d7f0:	edcd6a12 	fsts	s13, [sp, #72]
  46d7f4:	eeb17a47 	fnegs	s14, s14
  46d7f8:	ee477a07 	fmacs	s15, s14, s14
  46d7fc:	ed8d7a11 	fsts	s14, [sp, #68]
  46d800:	ed9d7a13 	flds	s14, [sp, #76]
  46d804:	eeb17a47 	fnegs	s14, s14
  46d808:	ee477a07 	fmacs	s15, s14, s14
  46d80c:	ed8d7a13 	fsts	s14, [sp, #76]
  46d810:	ee467a06 	fmacs	s15, s12, s12
  46d814:	eef57a40 	fcmpzs	s15
  46d818:	eef1fa10 	fmstat
  46d81c:	0a00000e 	beq	46d85c <_ZN24CustomBillboardSceneNode9onAnimateEf+0x324>
  46d820:	ee170a90 	fmrs	r0, s15
  46d824:	ebfc6e4e 	bl	389164 <_ZN6glitch4core21reciprocal_squarerootEf>
  46d828:	ed9d7a11 	flds	s14, [sp, #68]
  46d82c:	eddd6a14 	flds	s13, [sp, #80]
  46d830:	ee070a90 	fmsr	s15, r0
  46d834:	ee277a27 	fmuls	s14, s14, s15
  46d838:	ee666aa7 	fmuls	s13, s13, s15
  46d83c:	ed8d7a11 	fsts	s14, [sp, #68]
  46d840:	ed9d7a12 	flds	s14, [sp, #72]
  46d844:	edcd6a14 	fsts	s13, [sp, #80]
  46d848:	ee277a27 	fmuls	s14, s14, s15
  46d84c:	eddd6a13 	flds	s13, [sp, #76]
  46d850:	ee667aa7 	fmuls	s15, s13, s15
  46d854:	ed8d7a12 	fsts	s14, [sp, #72]
  46d858:	edcd7a13 	fsts	s15, [sp, #76]
  46d85c:	e28d1044 	add	r1, sp, #68	; 0x44
  46d860:	e1a00004 	mov	r0, r4
  46d864:	e12fff35 	blx	r5
  46d868:	e59411ac 	ldr	r1, [r4, #428]
  46d86c:	e3510000 	cmp	r1, #0	; 0x0
  46d870:	0a00006a 	beq	46da20 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x4e8>
  46d874:	e28d5054 	add	r5, sp, #84	; 0x54
  46d878:	e1a00005 	mov	r0, r5
  46d87c:	eb08ac17 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  46d880:	edd47a70 	flds	s15, [r4, #448]
  46d884:	eef87ae7 	fsitos	s15, s15
  46d888:	ed9d7a17 	flds	s14, [sp, #92]
  46d88c:	e5943000 	ldr	r3, [r4]
  46d890:	e1a01005 	mov	r1, r5
  46d894:	e1a00004 	mov	r0, r4
  46d898:	ee777a27 	fadds	s15, s14, s15
  46d89c:	edcd7a17 	fsts	s15, [sp, #92]
  46d8a0:	e1a0e00f 	mov	lr, pc
  46d8a4:	e593f0a8 	ldr	pc, [r3, #168]
  46d8a8:	e5d431b0 	ldrb	r3, [r4, #432]
  46d8ac:	e3530000 	cmp	r3, #0	; 0x0
  46d8b0:	0a000031 	beq	46d97c <_ZN24CustomBillboardSceneNode9onAnimateEf+0x444>
  46d8b4:	ee1c1a90 	fmrs	r1, s25
  46d8b8:	e1a00004 	mov	r0, r4
  46d8bc:	eb0d82e0 	bl	7ce444 <_ZN6glitch7collada14CRootSceneNode9onAnimateEf>
  46d8c0:	edd47a6d 	flds	s15, [r4, #436]
  46d8c4:	eef87a67 	fuitos	s15, s15
  46d8c8:	e59421b8 	ldr	r2, [r4, #440]
  46d8cc:	ee77caac 	fadds	s25, s15, s25
  46d8d0:	eefccaec 	ftouizs	s25, s25
  46d8d4:	ee1c3a90 	fmrs	r3, s25
  46d8d8:	e1530002 	cmp	r3, r2
  46d8dc:	edc4ca6d 	fsts	s25, [r4, #436]
  46d8e0:	9a000004 	bls	46d8f8 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x3c0>
  46d8e4:	e5d431b1 	ldrb	r3, [r4, #433]
  46d8e8:	e3a02000 	mov	r2, #0	; 0x0
  46d8ec:	e58421b4 	str	r2, [r4, #436]
  46d8f0:	e1530002 	cmp	r3, r2
  46d8f4:	05c431b0 	strbeq	r3, [r4, #432]
  46d8f8:	e28dd07c 	add	sp, sp, #124	; 0x7c
  46d8fc:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  46d900:	e8bd8030 	pop	{r4, r5, pc}
  46d904:	00000000 	.word	0x00000000
  46d908:	eef77a00 	fconsts	s15, #112
  46d90c:	ee388a27 	fadds	s16, s16, s15
  46d910:	ee78aa6a 	fsubs	s21, s16, s21
  46d914:	ee3a9ac9 	fsubs	s18, s21, s18
  46d918:	eef17ac9 	fsqrts	s15, s18
  46d91c:	eef47a67 	fcmps	s15, s15
  46d920:	eef1fa10 	fmstat
  46d924:	1a000039 	bne	46da10 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x4d8>
  46d928:	eef66a00 	fconsts	s13, #96
  46d92c:	eddd5a02 	flds	s11, [sp, #8]
  46d930:	ed9d5a06 	flds	s10, [sp, #24]
  46d934:	ed9d6a08 	flds	s12, [sp, #32]
  46d938:	eddd4a04 	flds	s9, [sp, #16]
  46d93c:	ee867aa7 	fdivs	s14, s13, s15
  46d940:	ee677aa6 	fmuls	s15, s15, s13
  46d944:	ee356a86 	fadds	s12, s11, s12
  46d948:	eddd5a09 	flds	s11, [sp, #36]
  46d94c:	edcd7a13 	fsts	s15, [sp, #76]
  46d950:	ee755a25 	fadds	s11, s10, s11
  46d954:	ed9d5a01 	flds	s10, [sp, #4]
  46d958:	ee345ac5 	fsubs	s10, s9, s10
  46d95c:	ee677a25 	fmuls	s15, s14, s11
  46d960:	ee676a05 	fmuls	s13, s14, s10
  46d964:	edcd7a12 	fsts	s15, [sp, #72]
  46d968:	edcd6a14 	fsts	s13, [sp, #80]
  46d96c:	ee277a06 	fmuls	s14, s14, s12
  46d970:	eeb06a66 	fcpys	s12, s13
  46d974:	eddd6a12 	flds	s13, [sp, #72]
  46d978:	eaffff9a 	b	46d7e8 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x2b0>
  46d97c:	e1a00004 	mov	r0, r4
  46d980:	e3a01000 	mov	r1, #0	; 0x0
  46d984:	eb0d82ae 	bl	7ce444 <_ZN6glitch7collada14CRootSceneNode9onAnimateEf>
  46d988:	eaffffda 	b	46d8f8 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x3c0>
  46d98c:	ee777a27 	fadds	s15, s14, s15
  46d990:	eef16ae7 	fsqrts	s13, s15
  46d994:	eef46a66 	fcmps	s13, s13
  46d998:	eef1fa10 	fmstat
  46d99c:	1a000013 	bne	46d9f0 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x4b8>
  46d9a0:	eeb67a00 	fconsts	s14, #96
  46d9a4:	eddd5a02 	flds	s11, [sp, #8]
  46d9a8:	ed9d6a08 	flds	s12, [sp, #32]
  46d9ac:	ed9d5a04 	flds	s10, [sp, #16]
  46d9b0:	eec77a26 	fdivs	s15, s14, s13
  46d9b4:	ee356ac6 	fsubs	s12, s11, s12
  46d9b8:	eddd5a01 	flds	s11, [sp, #4]
  46d9bc:	ee755a65 	fsubs	s11, s10, s11
  46d9c0:	ee666a87 	fmuls	s13, s13, s14
  46d9c4:	ee277aa5 	fmuls	s14, s15, s11
  46d9c8:	edcd6a14 	fsts	s13, [sp, #80]
  46d9cc:	ee676a86 	fmuls	s13, s15, s12
  46d9d0:	ed8d7a13 	fsts	s14, [sp, #76]
  46d9d4:	ed9d6a09 	flds	s12, [sp, #36]
  46d9d8:	ed9d7a06 	flds	s14, [sp, #24]
  46d9dc:	ee367a47 	fsubs	s14, s12, s14
  46d9e0:	edcd6a12 	fsts	s13, [sp, #72]
  46d9e4:	ed9d6a14 	flds	s12, [sp, #80]
  46d9e8:	ee277a87 	fmuls	s14, s15, s14
  46d9ec:	eaffff7d 	b	46d7e8 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x2b0>
  46d9f0:	ee170a90 	fmrs	r0, s15
  46d9f4:	ebfc0b8b 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  46d9f8:	ee060a90 	fmsr	s13, r0
  46d9fc:	eaffffe7 	b	46d9a0 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x468>
  46da00:	ee180a10 	fmrs	r0, s16
  46da04:	ebfc0b87 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  46da08:	ee070a90 	fmsr	s15, r0
  46da0c:	eaffff61 	b	46d798 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x260>
  46da10:	ee190a10 	fmrs	r0, s18
  46da14:	ebfc0b83 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  46da18:	ee070a90 	fmsr	s15, r0
  46da1c:	eaffffc1 	b	46d928 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x3f0>
  46da20:	e1a00004 	mov	r0, r4
  46da24:	ee1c1a90 	fmrs	r1, s25
  46da28:	eb0d8285 	bl	7ce444 <_ZN6glitch7collada14CRootSceneNode9onAnimateEf>
  46da2c:	eaffffb1 	b	46d8f8 <_ZN24CustomBillboardSceneNode9onAnimateEf+0x3c0>
