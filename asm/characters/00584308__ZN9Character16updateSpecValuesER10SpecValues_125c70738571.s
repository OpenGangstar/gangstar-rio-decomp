/* _ZN9Character16updateSpecValuesER10SpecValues
 * Character::updateSpecValues(SpecValues&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10291
 * Address: 0x00584308  Size: 0x4b0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10291
 * Status: analysis listing
 */

00584308 <_ZN9Character16updateSpecValuesER10SpecValues>:
  584308:	e92d4070 	push	{r4, r5, r6, lr}
  58430c:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  584310:	e24dd030 	sub	sp, sp, #48	; 0x30
  584314:	e1a04000 	mov	r4, r0
  584318:	ebf834aa 	bl	3915c8 <_Z14GetVideoDriverv>
  58431c:	e59050d0 	ldr	r5, [r0, #208]
  584320:	ebf834a8 	bl	3915c8 <_Z14GetVideoDriverv>
  584324:	e59f1470 	ldr	r1, [pc, #1136]	; 58479c <_ZN9Character16updateSpecValuesER10SpecValues+0x494>
  584328:	e08f1001 	add	r1, pc, r1
  58432c:	e59000d0 	ldr	r0, [r0, #208]
  584330:	eb02cb97 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  584334:	e3a02000 	mov	r2, #0	; 0x0
  584338:	e1a03004 	mov	r3, r4
  58433c:	e1a01000 	mov	r1, r0
  584340:	e1a00005 	mov	r0, r5
  584344:	eb02dd07 	bl	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  584348:	ebf8349e 	bl	3915c8 <_Z14GetVideoDriverv>
  58434c:	e59060d0 	ldr	r6, [r0, #208]
  584350:	ebf8349c 	bl	3915c8 <_Z14GetVideoDriverv>
  584354:	e59f1444 	ldr	r1, [pc, #1092]	; 5847a0 <_ZN9Character16updateSpecValuesER10SpecValues+0x498>
  584358:	e08f1001 	add	r1, pc, r1
  58435c:	e59000d0 	ldr	r0, [r0, #208]
  584360:	eb02cb8b 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  584364:	e59f2438 	ldr	r2, [pc, #1080]	; 5847a4 <_ZN9Character16updateSpecValuesER10SpecValues+0x49c>
  584368:	ed947a01 	flds	s14, [r4, #4]
  58436c:	e28d3030 	add	r3, sp, #48	; 0x30
  584370:	e79f5002 	ldr	r5, [pc, r2]
  584374:	edd57a00 	flds	s15, [r5]
  584378:	ee677a27 	fmuls	s15, s14, s15
  58437c:	e3a02000 	mov	r2, #0	; 0x0
  584380:	ed637a01 	fstmdbs	r3!, {s15}
  584384:	e1a01000 	mov	r1, r0
  584388:	e1a00006 	mov	r0, r6
  58438c:	eb02dcf5 	bl	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  584390:	ebf8348c 	bl	3915c8 <_Z14GetVideoDriverv>
  584394:	e59060d0 	ldr	r6, [r0, #208]
  584398:	ebf8348a 	bl	3915c8 <_Z14GetVideoDriverv>
  58439c:	e59f1404 	ldr	r1, [pc, #1028]	; 5847a8 <_ZN9Character16updateSpecValuesER10SpecValues+0x4a0>
  5843a0:	e08f1001 	add	r1, pc, r1
  5843a4:	e59000d0 	ldr	r0, [r0, #208]
  5843a8:	eb02cb79 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5843ac:	e3a02000 	mov	r2, #0	; 0x0
  5843b0:	e284300c 	add	r3, r4, #12	; 0xc
  5843b4:	e1a01000 	mov	r1, r0
  5843b8:	e1a00006 	mov	r0, r6
  5843bc:	eb02dce9 	bl	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  5843c0:	ebf83480 	bl	3915c8 <_Z14GetVideoDriverv>
  5843c4:	e59060d0 	ldr	r6, [r0, #208]
  5843c8:	ebf8347e 	bl	3915c8 <_Z14GetVideoDriverv>
  5843cc:	e59f13d8 	ldr	r1, [pc, #984]	; 5847ac <_ZN9Character16updateSpecValuesER10SpecValues+0x4a4>
  5843d0:	e08f1001 	add	r1, pc, r1
  5843d4:	e59000d0 	ldr	r0, [r0, #208]
  5843d8:	eb02cb6d 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5843dc:	ed947a04 	flds	s14, [r4, #16]
  5843e0:	edd57a00 	flds	s15, [r5]
  5843e4:	ee677a27 	fmuls	s15, s14, s15
  5843e8:	e28d3030 	add	r3, sp, #48	; 0x30
  5843ec:	e3a02000 	mov	r2, #0	; 0x0
  5843f0:	ee17ca90 	fmrs	ip, s15
  5843f4:	e523c008 	str	ip, [r3, #-8]!
  5843f8:	e1a01000 	mov	r1, r0
  5843fc:	e1a00006 	mov	r0, r6
  584400:	eb02dcd8 	bl	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  584404:	e5943008 	ldr	r3, [r4, #8]
  584408:	eddf7ae0 	flds	s15, [pc, #896]
  58440c:	e7e7c853 	ubfx	ip, r3, #16, #8
  584410:	e7e72453 	ubfx	r2, r3, #8, #8
  584414:	ee06ca90 	fmsr	s13, ip
  584418:	ee072a10 	fmsr	s14, r2
  58441c:	eef86ae6 	fsitos	s13, s13
  584420:	e1a02c23 	lsr	r2, r3, #24
  584424:	e6ef3073 	uxtb	r3, r3
  584428:	ee052a90 	fmsr	s11, r2
  58442c:	ee063a10 	fmsr	s12, r3
  584430:	eeb87ac7 	fsitos	s14, s14
  584434:	eeb86ac6 	fsitos	s12, s12
  584438:	eef85ae5 	fsitos	s11, s11
  58443c:	ee277a27 	fmuls	s14, s14, s15
  584440:	ee655aa7 	fmuls	s11, s11, s15
  584444:	ed8d7a01 	fsts	s14, [sp, #4]
  584448:	ee266a27 	fmuls	s12, s12, s15
  58444c:	edcd5a03 	fsts	s11, [sp, #12]
  584450:	ee667aa7 	fmuls	s15, s13, s15
  584454:	ed8d6a00 	fsts	s12, [sp]
  584458:	edcd7a02 	fsts	s15, [sp, #8]
  58445c:	ebf83459 	bl	3915c8 <_Z14GetVideoDriverv>
  584460:	e59050d0 	ldr	r5, [r0, #208]
  584464:	ebf83457 	bl	3915c8 <_Z14GetVideoDriverv>
  584468:	e59f1340 	ldr	r1, [pc, #832]	; 5847b0 <_ZN9Character16updateSpecValuesER10SpecValues+0x4a8>
  58446c:	e08f1001 	add	r1, pc, r1
  584470:	e59000d0 	ldr	r0, [r0, #208]
  584474:	eb02cb46 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  584478:	e3a02000 	mov	r2, #0	; 0x0
  58447c:	e1a0300d 	mov	r3, sp
  584480:	e1a01000 	mov	r1, r0
  584484:	e1a00005 	mov	r0, r5
  584488:	eb02dd04 	bl	63b8a0 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector4dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  58448c:	ebfdf444 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  584490:	e590301c 	ldr	r3, [r0, #28]
  584494:	e1a00003 	mov	r0, r3
  584498:	e5933000 	ldr	r3, [r3]
  58449c:	e1a0e00f 	mov	lr, pc
  5844a0:	e593f008 	ldr	pc, [r3, #8]
  5844a4:	e1a05000 	mov	r5, r0
  5844a8:	ebfdf43d 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5844ac:	e590301c 	ldr	r3, [r0, #28]
  5844b0:	e28d001c 	add	r0, sp, #28	; 0x1c
  5844b4:	e1a01003 	mov	r1, r3
  5844b8:	e5933000 	ldr	r3, [r3]
  5844bc:	e1a0e00f 	mov	lr, pc
  5844c0:	e593f00c 	ldr	pc, [r3, #12]
  5844c4:	eddd7a07 	flds	s15, [sp, #28]
  5844c8:	ed958a00 	flds	s16, [r5]
  5844cc:	edd58a01 	flds	s17, [r5, #4]
  5844d0:	ee388a67 	fsubs	s16, s16, s15
  5844d4:	eddd7a08 	flds	s15, [sp, #32]
  5844d8:	ed959a02 	flds	s18, [r5, #8]
  5844dc:	ee788ae7 	fsubs	s17, s17, s15
  5844e0:	eddd7a09 	flds	s15, [sp, #36]
  5844e4:	ee686a08 	fmuls	s13, s16, s16
  5844e8:	ee287aa8 	fmuls	s14, s17, s17
  5844ec:	ee399a67 	fsubs	s18, s18, s15
  5844f0:	ee767a87 	fadds	s15, s13, s14
  5844f4:	ee497a09 	fmacs	s15, s18, s18
  5844f8:	eef57a40 	fcmpzs	s15
  5844fc:	eef1fa10 	fmstat
  584500:	1a00006d 	bne	5846bc <_ZN9Character16updateSpecValuesER10SpecValues+0x3b4>
  584504:	ee367a87 	fadds	s14, s13, s14
  584508:	eddfaaa1 	flds	s21, [pc, #644]
  58450c:	ee377a2a 	fadds	s14, s14, s21
  584510:	eeb47a6a 	fcmps	s14, s21
  584514:	eef1fa10 	fmstat
  584518:	0ef09a48 	fcpyseq	s19, s16
  58451c:	0eb0aa68 	fcpyseq	s20, s17
  584520:	1a000078 	bne	584708 <_ZN9Character16updateSpecValuesER10SpecValues+0x400>
  584524:	ee6a7a28 	fmuls	s15, s20, s17
  584528:	ee497a88 	fmacs	s15, s19, s16
  58452c:	ee4a7a89 	fmacs	s15, s21, s18
  584530:	eeb77a00 	fconsts	s14, #112
  584534:	eef47ac7 	fcmpes	s15, s14
  584538:	eef1fa10 	fmstat
  58453c:	cef07a47 	fcpysgt	s15, s14
  584540:	ca000003 	bgt	584554 <_ZN9Character16updateSpecValuesER10SpecValues+0x24c>
  584544:	eebf7a00 	fconsts	s14, #240
  584548:	eef47a47 	fcmps	s15, s14
  58454c:	eef1fa10 	fmstat
  584550:	4ef07a47 	fcpysmi	s15, s14
  584554:	ee170a90 	fmrs	r0, s15
  584558:	ebf7b15d 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  58455c:	eddf7a8d 	flds	s15, [pc, #564]
  584560:	eeb59ac0 	fcmpezs	s18
  584564:	eef1fa10 	fmstat
  584568:	ee040a10 	fmsr	s8, r0
  58456c:	ee648a27 	fmuls	s17, s8, s15
  584570:	eddf7a87 	flds	s15, [pc, #540]
  584574:	edcd7a04 	fsts	s15, [sp, #16]
  584578:	edcd7a06 	fsts	s15, [sp, #24]
  58457c:	ee09aaa7 	fmacs	s20, s19, s15
  584580:	ee0aaaa7 	fmacs	s20, s21, s15
  584584:	eef77a00 	fconsts	s15, #112
  584588:	eeb4aae7 	fcmpes	s20, s15
  58458c:	edcd7a05 	fsts	s15, [sp, #20]
  584590:	4ef18a68 	fnegsmi	s17, s17
  584594:	eef1fa10 	fmstat
  584598:	ceb0aa67 	fcpysgt	s20, s15
  58459c:	ca000003 	bgt	5845b0 <_ZN9Character16updateSpecValuesER10SpecValues+0x2a8>
  5845a0:	eeff7a00 	fconsts	s15, #240
  5845a4:	eeb4aa67 	fcmps	s20, s15
  5845a8:	eef1fa10 	fmstat
  5845ac:	4eb0aa67 	fcpysmi	s20, s15
  5845b0:	ee1a0a10 	fmrs	r0, s20
  5845b4:	ed9fbb73 	vldr	d11, [pc, #460]	; 584788 <_ZN9Character16updateSpecValuesER10SpecValues+0x480>
  5845b8:	ebf7b145 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  5845bc:	ed947a06 	flds	s14, [r4, #24]
  5845c0:	ee788a87 	fadds	s17, s17, s14
  5845c4:	eddf7a73 	flds	s15, [pc, #460]
  5845c8:	ed9f9a71 	flds	s18, [pc, #452]
  5845cc:	eeb58ac0 	fcmpezs	s16
  5845d0:	eef1fa10 	fmstat
  5845d4:	ee040a90 	fmsr	s9, r0
  5845d8:	ee248aa7 	fmuls	s16, s9, s15
  5845dc:	eeb77ae8 	fcvtds	d7, s17
  5845e0:	ee27ab0b 	fmuld	d10, d7, d11
  5845e4:	ec510b1a 	vmov	r0, r1, d10
  5845e8:	ceb18a48 	fnegsgt	s16, s16
  5845ec:	ebf7b096 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  5845f0:	ec410b15 	vmov	d5, r0, r1
  5845f4:	ec510b1a 	vmov	r0, r1, d10
  5845f8:	eef78bc5 	fcvtsd	s17, d5
  5845fc:	ebf7b03e 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  584600:	ed9d6a06 	flds	s12, [sp, #24]
  584604:	ed945a05 	flds	s10, [r4, #20]
  584608:	ed9d7a05 	flds	s14, [sp, #20]
  58460c:	edddaa04 	flds	s21, [sp, #16]
  584610:	ee687a86 	fmuls	s15, s17, s12
  584614:	ee388a05 	fadds	s16, s16, s10
  584618:	eeb75ac8 	fcvtds	d5, s16
  58461c:	ec410b14 	vmov	d4, r0, r1
  584620:	eef76bc4 	fcvtsd	s13, d4
  584624:	ee467a87 	fmacs	s15, s13, s14
  584628:	ee669a86 	fmuls	s19, s13, s12
  58462c:	ee589a87 	fmscs	s19, s17, s14
  584630:	ee258b0b 	fmuld	d8, d5, d11
  584634:	ee777a89 	fadds	s15, s15, s18
  584638:	ec510b18 	vmov	r0, r1, d8
  58463c:	edcd7a06 	fsts	s15, [sp, #24]
  584640:	ebf7b081 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  584644:	ee799a89 	fadds	s19, s19, s18
  584648:	ec410b15 	vmov	d5, r0, r1
  58464c:	ec510b18 	vmov	r0, r1, d8
  584650:	eeb7abc5 	fcvtsd	s20, d5
  584654:	ebf7b028 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  584658:	ee297a8a 	fmuls	s14, s19, s20
  58465c:	ec410b14 	vmov	d4, r0, r1
  584660:	eef76bc4 	fcvtsd	s13, d4
  584664:	ee697aa6 	fmuls	s15, s19, s13
  584668:	ee0a7aa6 	fmacs	s14, s21, s13
  58466c:	ee5a7a8a 	fmscs	s15, s21, s20
  584670:	ee377a09 	fadds	s14, s14, s18
  584674:	ee379a89 	fadds	s18, s15, s18
  584678:	ed8d7a05 	fsts	s14, [sp, #20]
  58467c:	ed8d9a04 	fsts	s18, [sp, #16]
  584680:	ebf833d0 	bl	3915c8 <_Z14GetVideoDriverv>
  584684:	e59040d0 	ldr	r4, [r0, #208]
  584688:	ebf833ce 	bl	3915c8 <_Z14GetVideoDriverv>
  58468c:	e59f1120 	ldr	r1, [pc, #288]	; 5847b4 <_ZN9Character16updateSpecValuesER10SpecValues+0x4ac>
  584690:	e08f1001 	add	r1, pc, r1
  584694:	e59000d0 	ldr	r0, [r0, #208]
  584698:	eb02cabd 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  58469c:	e3a02000 	mov	r2, #0	; 0x0
  5846a0:	e28d3010 	add	r3, sp, #16	; 0x10
  5846a4:	e1a01000 	mov	r1, r0
  5846a8:	e1a00004 	mov	r0, r4
  5846ac:	eb02ddca 	bl	63bddc <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE15setParameterCvtINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5846b0:	e28dd030 	add	sp, sp, #48	; 0x30
  5846b4:	ecbd8b08 	vldmia	sp!, {d8-d11}
  5846b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  5846bc:	eeb17ae7 	fsqrts	s14, s15
  5846c0:	eeb47a47 	fcmps	s14, s14
  5846c4:	eef1fa10 	fmstat
  5846c8:	1a000023 	bne	58475c <_ZN9Character16updateSpecValuesER10SpecValues+0x454>
  5846cc:	eef77a00 	fconsts	s15, #112
  5846d0:	eec77a87 	fdivs	s15, s15, s14
  5846d4:	ee288a27 	fmuls	s16, s16, s15
  5846d8:	ee688aa7 	fmuls	s17, s17, s15
  5846dc:	ee299a27 	fmuls	s18, s18, s15
  5846e0:	ee686a08 	fmuls	s13, s16, s16
  5846e4:	ee287aa8 	fmuls	s14, s17, s17
  5846e8:	ee367a87 	fadds	s14, s13, s14
  5846ec:	eddfaa28 	flds	s21, [pc, #160]
  5846f0:	ee377a2a 	fadds	s14, s14, s21
  5846f4:	eeb47a6a 	fcmps	s14, s21
  5846f8:	eef1fa10 	fmstat
  5846fc:	0ef09a48 	fcpyseq	s19, s16
  584700:	0eb0aa68 	fcpyseq	s20, s17
  584704:	0affff86 	beq	584524 <_ZN9Character16updateSpecValuesER10SpecValues+0x21c>
  584708:	eef17ac7 	fsqrts	s15, s14
  58470c:	eef47a67 	fcmps	s15, s15
  584710:	eef1fa10 	fmstat
  584714:	1a000006 	bne	584734 <_ZN9Character16updateSpecValuesER10SpecValues+0x42c>
  584718:	eeb77a00 	fconsts	s14, #112
  58471c:	eec77a27 	fdivs	s15, s14, s15
  584720:	ed9f7a1b 	flds	s14, [pc, #108]
  584724:	ee679a88 	fmuls	s19, s15, s16
  584728:	ee67aa87 	fmuls	s21, s15, s14
  58472c:	ee27aaa8 	fmuls	s20, s15, s17
  584730:	eaffff7b 	b	584524 <_ZN9Character16updateSpecValuesER10SpecValues+0x21c>
  584734:	ee170a10 	fmrs	r0, s14
  584738:	ebf7b03a 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  58473c:	eeb77a00 	fconsts	s14, #112
  584740:	ee070a90 	fmsr	s15, r0
  584744:	eec77a27 	fdivs	s15, s14, s15
  584748:	ed9f7a11 	flds	s14, [pc, #68]
  58474c:	ee679a88 	fmuls	s19, s15, s16
  584750:	ee67aa87 	fmuls	s21, s15, s14
  584754:	ee27aaa8 	fmuls	s20, s15, s17
  584758:	eaffff71 	b	584524 <_ZN9Character16updateSpecValuesER10SpecValues+0x21c>
  58475c:	ee170a90 	fmrs	r0, s15
  584760:	ebf7b030 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  584764:	eef77a00 	fconsts	s15, #112
  584768:	ee070a10 	fmsr	s14, r0
  58476c:	eec77a87 	fdivs	s15, s15, s14
  584770:	ee288a27 	fmuls	s16, s16, s15
  584774:	ee688aa7 	fmuls	s17, s17, s15
  584778:	ee299a27 	fmuls	s18, s18, s15
  58477c:	ee686a08 	fmuls	s13, s16, s16
  584780:	ee287aa8 	fmuls	s14, s17, s17
  584784:	eaffffd7 	b	5846e8 <_ZN9Character16updateSpecValuesER10SpecValues+0x3e0>
  584788:	a2529d39 	.word	0xa2529d39
  58478c:	3f91df46 	.word	0x3f91df46
  584790:	3b808081 	.word	0x3b808081
  584794:	00000000 	.word	0x00000000
  584798:	42652ee0 	.word	0x42652ee0
  58479c:	007ca580 	.word	0x007ca580
  5847a0:	007ca564 	.word	0x007ca564
  5847a4:	00902dc0 	.word	0x00902dc0
  5847a8:	007ca530 	.word	0x007ca530
  5847ac:	007ca514 	.word	0x007ca514
  5847b0:	007ca490 	.word	0x007ca490
  5847b4:	007ca27c 	.word	0x007ca27c
