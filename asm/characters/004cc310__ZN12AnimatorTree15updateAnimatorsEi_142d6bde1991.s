/* _ZN12AnimatorTree15updateAnimatorsEi
 * AnimatorTree::updateAnimators(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32803
 * Address: 0x004cc310  Size: 0x5c4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTree; source candidate from embedded path
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Alias symbol indices: 32803
 * Status: analysis listing
 */

004cc310 <_ZN12AnimatorTree15updateAnimatorsEi>:
  4cc310:	e92d4070 	push	{r4, r5, r6, lr}
  4cc314:	ed2d8b02 	vstmdb	sp!, {d8}
  4cc318:	e5902004 	ldr	r2, [r0, #4]
  4cc31c:	e24dd008 	sub	sp, sp, #8	; 0x8
  4cc320:	e1a04000 	mov	r4, r0
  4cc324:	e3520000 	cmp	r2, #0	; 0x0
  4cc328:	0a0000f9 	beq	4cc714 <_ZN12AnimatorTree15updateAnimatorsEi+0x404>
  4cc32c:	e5903008 	ldr	r3, [r0, #8]
  4cc330:	e3530000 	cmp	r3, #0	; 0x0
  4cc334:	da0000f6 	ble	4cc714 <_ZN12AnimatorTree15updateAnimatorsEi+0x404>
  4cc338:	e0613003 	rsb	r3, r1, r3
  4cc33c:	e5803008 	str	r3, [r0, #8]
  4cc340:	e3530000 	cmp	r3, #0	; 0x0
  4cc344:	da0000f7 	ble	4cc728 <_ZN12AnimatorTree15updateAnimatorsEi+0x418>
  4cc348:	ee063a10 	fmsr	s12, r3
  4cc34c:	edd07a03 	flds	s15, [r0, #12]
  4cc350:	eeb87ac6 	fsitos	s14, s12
  4cc354:	e3a01004 	mov	r1, #4	; 0x4
  4cc358:	eef87ae7 	fsitos	s15, s15
  4cc35c:	ee878a27 	fdivs	s16, s14, s15
  4cc360:	ebfffb13 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cc364:	e5903028 	ldr	r3, [r0, #40]
  4cc368:	ed937a00 	flds	s14, [r3]
  4cc36c:	eef77a00 	fconsts	s15, #112
  4cc370:	ee777ac8 	fsubs	s15, s15, s16
  4cc374:	eeb57a40 	fcmpzs	s14
  4cc378:	edc37a00 	fsts	s15, [r3]
  4cc37c:	eef1fa10 	fmstat
  4cc380:	1a000002 	bne	4cc390 <_ZN12AnimatorTree15updateAnimatorsEi+0x80>
  4cc384:	eef57a40 	fcmpzs	s15
  4cc388:	eef1fa10 	fmstat
  4cc38c:	1a0000f7 	bne	4cc770 <_ZN12AnimatorTree15updateAnimatorsEi+0x460>
  4cc390:	eeb57a40 	fcmpzs	s14
  4cc394:	eef1fa10 	fmstat
  4cc398:	0a000004 	beq	4cc3b0 <_ZN12AnimatorTree15updateAnimatorsEi+0xa0>
  4cc39c:	eef57a40 	fcmpzs	s15
  4cc3a0:	eef1fa10 	fmstat
  4cc3a4:	05903040 	ldreq	r3, [r0, #64]
  4cc3a8:	02433001 	subeq	r3, r3, #1	; 0x1
  4cc3ac:	05803040 	streq	r3, [r0, #64]
  4cc3b0:	e1a00004 	mov	r0, r4
  4cc3b4:	e3a01004 	mov	r1, #4	; 0x4
  4cc3b8:	ebfffafd 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cc3bc:	e5903028 	ldr	r3, [r0, #40]
  4cc3c0:	edd37a01 	flds	s15, [r3, #4]
  4cc3c4:	eef57a40 	fcmpzs	s15
  4cc3c8:	ed838a01 	fsts	s16, [r3, #4]
  4cc3cc:	eef1fa10 	fmstat
  4cc3d0:	1a000002 	bne	4cc3e0 <_ZN12AnimatorTree15updateAnimatorsEi+0xd0>
  4cc3d4:	eeb58a40 	fcmpzs	s16
  4cc3d8:	eef1fa10 	fmstat
  4cc3dc:	1a0000e7 	bne	4cc780 <_ZN12AnimatorTree15updateAnimatorsEi+0x470>
  4cc3e0:	eef57a40 	fcmpzs	s15
  4cc3e4:	eef1fa10 	fmstat
  4cc3e8:	0a000007 	beq	4cc40c <_ZN12AnimatorTree15updateAnimatorsEi+0xfc>
  4cc3ec:	eeb58a40 	fcmpzs	s16
  4cc3f0:	eef1fa10 	fmstat
  4cc3f4:	1a000004 	bne	4cc40c <_ZN12AnimatorTree15updateAnimatorsEi+0xfc>
  4cc3f8:	e5903040 	ldr	r3, [r0, #64]
  4cc3fc:	e3a05001 	mov	r5, #1	; 0x1
  4cc400:	e2433001 	sub	r3, r3, #1	; 0x1
  4cc404:	e5803040 	str	r3, [r0, #64]
  4cc408:	ea000000 	b	4cc410 <_ZN12AnimatorTree15updateAnimatorsEi+0x100>
  4cc40c:	e3a05001 	mov	r5, #1	; 0x1
  4cc410:	e59f3444 	ldr	r3, [pc, #1092]	; 4cc85c <_ZN12AnimatorTree15updateAnimatorsEi+0x54c>
  4cc414:	e79f3003 	ldr	r3, [pc, r3]
  4cc418:	e5d33000 	ldrb	r3, [r3]
  4cc41c:	e3530000 	cmp	r3, #0	; 0x0
  4cc420:	1a000003 	bne	4cc434 <_ZN12AnimatorTree15updateAnimatorsEi+0x124>
  4cc424:	e1a00005 	mov	r0, r5
  4cc428:	e28dd008 	add	sp, sp, #8	; 0x8
  4cc42c:	ecbd8b02 	vldmia	sp!, {d8}
  4cc430:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cc434:	e59f0424 	ldr	r0, [pc, #1060]	; 4cc860 <_ZN12AnimatorTree15updateAnimatorsEi+0x550>
  4cc438:	e08f0000 	add	r0, pc, r0
  4cc43c:	eb10e2b1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cc440:	e3550000 	cmp	r5, #0	; 0x0
  4cc444:	1a0000b4 	bne	4cc71c <_ZN12AnimatorTree15updateAnimatorsEi+0x40c>
  4cc448:	e59f1414 	ldr	r1, [pc, #1044]	; 4cc864 <_ZN12AnimatorTree15updateAnimatorsEi+0x554>
  4cc44c:	e08f1001 	add	r1, pc, r1
  4cc450:	e59f0410 	ldr	r0, [pc, #1040]	; 4cc868 <_ZN12AnimatorTree15updateAnimatorsEi+0x558>
  4cc454:	e08f0000 	add	r0, pc, r0
  4cc458:	eb10e2aa 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cc45c:	e3a01004 	mov	r1, #4	; 0x4
  4cc460:	e1a00004 	mov	r0, r4
  4cc464:	ebfffad2 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cc468:	e5903028 	ldr	r3, [r0, #40]
  4cc46c:	edd37a00 	flds	s15, [r3]
  4cc470:	eeb76ae7 	fcvtds	d6, s15
  4cc474:	e59f03f0 	ldr	r0, [pc, #1008]	; 4cc86c <_ZN12AnimatorTree15updateAnimatorsEi+0x55c>
  4cc478:	e08f0000 	add	r0, pc, r0
  4cc47c:	ec532b16 	vmov	r2, r3, d6
  4cc480:	eb10e2a0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cc484:	e1a00004 	mov	r0, r4
  4cc488:	ebfffac6 	bl	4cafa8 <_ZNK12AnimatorTree15getTrackBlenderEv>
  4cc48c:	e5903028 	ldr	r3, [r0, #40]
  4cc490:	edd37a00 	flds	s15, [r3]
  4cc494:	eeb76ae7 	fcvtds	d6, s15
  4cc498:	e59f03d0 	ldr	r0, [pc, #976]	; 4cc870 <_ZN12AnimatorTree15updateAnimatorsEi+0x560>
  4cc49c:	e08f0000 	add	r0, pc, r0
  4cc4a0:	ec532b16 	vmov	r2, r3, d6
  4cc4a4:	eb10e297 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cc4a8:	e3a01003 	mov	r1, #3	; 0x3
  4cc4ac:	e1a00004 	mov	r0, r4
  4cc4b0:	ebfffabf 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cc4b4:	e3a01000 	mov	r1, #0	; 0x0
  4cc4b8:	e5903028 	ldr	r3, [r0, #40]
  4cc4bc:	e1a00004 	mov	r0, r4
  4cc4c0:	ed938a00 	flds	s16, [r3]
  4cc4c4:	ebfffa9e 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cc4c8:	eeb78ac8 	fcvtds	d8, s16
  4cc4cc:	e5903000 	ldr	r3, [r0]
  4cc4d0:	e1a0e00f 	mov	lr, pc
  4cc4d4:	e593f044 	ldr	pc, [r3, #68]
  4cc4d8:	e5903000 	ldr	r3, [r0]
  4cc4dc:	e1a06000 	mov	r6, r0
  4cc4e0:	e3530000 	cmp	r3, #0	; 0x0
  4cc4e4:	0a0000aa 	beq	4cc794 <_ZN12AnimatorTree15updateAnimatorsEi+0x484>
  4cc4e8:	e1a00003 	mov	r0, r3
  4cc4ec:	e5933000 	ldr	r3, [r3]
  4cc4f0:	e1a0e00f 	mov	lr, pc
  4cc4f4:	e593f03c 	ldr	pc, [r3, #60]
  4cc4f8:	ec532b18 	vmov	r2, r3, d8
  4cc4fc:	e58d0000 	str	r0, [sp]
  4cc500:	e59f036c 	ldr	r0, [pc, #876]	; 4cc874 <_ZN12AnimatorTree15updateAnimatorsEi+0x564>
  4cc504:	e08f0000 	add	r0, pc, r0
  4cc508:	eb10e27e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cc50c:	e3a01003 	mov	r1, #3	; 0x3
  4cc510:	e1a00004 	mov	r0, r4
  4cc514:	ebfffaa6 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cc518:	e3a01004 	mov	r1, #4	; 0x4
  4cc51c:	e5903028 	ldr	r3, [r0, #40]
  4cc520:	e1a00004 	mov	r0, r4
  4cc524:	ed938a01 	flds	s16, [r3, #4]
  4cc528:	ebfffa85 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cc52c:	eeb78ac8 	fcvtds	d8, s16
  4cc530:	e5903000 	ldr	r3, [r0]
  4cc534:	e1a0e00f 	mov	lr, pc
  4cc538:	e593f044 	ldr	pc, [r3, #68]
  4cc53c:	e5903000 	ldr	r3, [r0]
  4cc540:	e1a06000 	mov	r6, r0
  4cc544:	e3530000 	cmp	r3, #0	; 0x0
  4cc548:	0a0000b9 	beq	4cc834 <_ZN12AnimatorTree15updateAnimatorsEi+0x524>
  4cc54c:	e1a00003 	mov	r0, r3
  4cc550:	e5933000 	ldr	r3, [r3]
  4cc554:	e1a0e00f 	mov	lr, pc
  4cc558:	e593f03c 	ldr	pc, [r3, #60]
  4cc55c:	ec532b18 	vmov	r2, r3, d8
  4cc560:	e58d0000 	str	r0, [sp]
  4cc564:	e59f030c 	ldr	r0, [pc, #780]	; 4cc878 <_ZN12AnimatorTree15updateAnimatorsEi+0x568>
  4cc568:	e08f0000 	add	r0, pc, r0
  4cc56c:	eb10e265 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cc570:	e1a00004 	mov	r0, r4
  4cc574:	ebfffa8b 	bl	4cafa8 <_ZNK12AnimatorTree15getTrackBlenderEv>
  4cc578:	e5903028 	ldr	r3, [r0, #40]
  4cc57c:	edd37a01 	flds	s15, [r3, #4]
  4cc580:	eeb76ae7 	fcvtds	d6, s15
  4cc584:	e59f02f0 	ldr	r0, [pc, #752]	; 4cc87c <_ZN12AnimatorTree15updateAnimatorsEi+0x56c>
  4cc588:	e08f0000 	add	r0, pc, r0
  4cc58c:	ec532b16 	vmov	r2, r3, d6
  4cc590:	eb10e25c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cc594:	e3a01001 	mov	r1, #1	; 0x1
  4cc598:	e1a00004 	mov	r0, r4
  4cc59c:	ebfffa84 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cc5a0:	e5903028 	ldr	r3, [r0, #40]
  4cc5a4:	edd37a00 	flds	s15, [r3]
  4cc5a8:	eeb76ae7 	fcvtds	d6, s15
  4cc5ac:	e59f02cc 	ldr	r0, [pc, #716]	; 4cc880 <_ZN12AnimatorTree15updateAnimatorsEi+0x570>
  4cc5b0:	e08f0000 	add	r0, pc, r0
  4cc5b4:	ec532b16 	vmov	r2, r3, d6
  4cc5b8:	eb10e252 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cc5bc:	e3a01002 	mov	r1, #2	; 0x2
  4cc5c0:	e1a00004 	mov	r0, r4
  4cc5c4:	ebfffa7a 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cc5c8:	e3a01002 	mov	r1, #2	; 0x2
  4cc5cc:	e5903028 	ldr	r3, [r0, #40]
  4cc5d0:	e1a00004 	mov	r0, r4
  4cc5d4:	ed938a00 	flds	s16, [r3]
  4cc5d8:	ebfffa59 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cc5dc:	eeb78ac8 	fcvtds	d8, s16
  4cc5e0:	e5903000 	ldr	r3, [r0]
  4cc5e4:	e1a0e00f 	mov	lr, pc
  4cc5e8:	e593f044 	ldr	pc, [r3, #68]
  4cc5ec:	e5903000 	ldr	r3, [r0]
  4cc5f0:	e1a06000 	mov	r6, r0
  4cc5f4:	e3530000 	cmp	r3, #0	; 0x0
  4cc5f8:	0a000083 	beq	4cc80c <_ZN12AnimatorTree15updateAnimatorsEi+0x4fc>
  4cc5fc:	e1a00003 	mov	r0, r3
  4cc600:	e5933000 	ldr	r3, [r3]
  4cc604:	e1a0e00f 	mov	lr, pc
  4cc608:	e593f03c 	ldr	pc, [r3, #60]
  4cc60c:	ec532b18 	vmov	r2, r3, d8
  4cc610:	e58d0000 	str	r0, [sp]
  4cc614:	e59f0268 	ldr	r0, [pc, #616]	; 4cc884 <_ZN12AnimatorTree15updateAnimatorsEi+0x574>
  4cc618:	e08f0000 	add	r0, pc, r0
  4cc61c:	eb10e239 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cc620:	e3a01002 	mov	r1, #2	; 0x2
  4cc624:	e1a00004 	mov	r0, r4
  4cc628:	ebfffa61 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cc62c:	e3a01003 	mov	r1, #3	; 0x3
  4cc630:	e5903028 	ldr	r3, [r0, #40]
  4cc634:	e1a00004 	mov	r0, r4
  4cc638:	ed938a01 	flds	s16, [r3, #4]
  4cc63c:	ebfffa40 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cc640:	eeb78ac8 	fcvtds	d8, s16
  4cc644:	e5903000 	ldr	r3, [r0]
  4cc648:	e1a0e00f 	mov	lr, pc
  4cc64c:	e593f044 	ldr	pc, [r3, #68]
  4cc650:	e5903000 	ldr	r3, [r0]
  4cc654:	e1a06000 	mov	r6, r0
  4cc658:	e3530000 	cmp	r3, #0	; 0x0
  4cc65c:	0a000060 	beq	4cc7e4 <_ZN12AnimatorTree15updateAnimatorsEi+0x4d4>
  4cc660:	e1a00003 	mov	r0, r3
  4cc664:	e5933000 	ldr	r3, [r3]
  4cc668:	e1a0e00f 	mov	lr, pc
  4cc66c:	e593f03c 	ldr	pc, [r3, #60]
  4cc670:	ec532b18 	vmov	r2, r3, d8
  4cc674:	e58d0000 	str	r0, [sp]
  4cc678:	e59f0208 	ldr	r0, [pc, #520]	; 4cc888 <_ZN12AnimatorTree15updateAnimatorsEi+0x578>
  4cc67c:	e08f0000 	add	r0, pc, r0
  4cc680:	eb10e220 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cc684:	e3a01001 	mov	r1, #1	; 0x1
  4cc688:	e1a00004 	mov	r0, r4
  4cc68c:	ebfffa48 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cc690:	e3a01001 	mov	r1, #1	; 0x1
  4cc694:	e5903028 	ldr	r3, [r0, #40]
  4cc698:	e1a00004 	mov	r0, r4
  4cc69c:	ed938a01 	flds	s16, [r3, #4]
  4cc6a0:	ebfffa27 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cc6a4:	eeb78ac8 	fcvtds	d8, s16
  4cc6a8:	e5903000 	ldr	r3, [r0]
  4cc6ac:	e1a0e00f 	mov	lr, pc
  4cc6b0:	e593f044 	ldr	pc, [r3, #68]
  4cc6b4:	e5903000 	ldr	r3, [r0]
  4cc6b8:	e1a06000 	mov	r6, r0
  4cc6bc:	e3530000 	cmp	r3, #0	; 0x0
  4cc6c0:	0a00003d 	beq	4cc7bc <_ZN12AnimatorTree15updateAnimatorsEi+0x4ac>
  4cc6c4:	e1a00003 	mov	r0, r3
  4cc6c8:	e5933000 	ldr	r3, [r3]
  4cc6cc:	e1a0e00f 	mov	lr, pc
  4cc6d0:	e593f03c 	ldr	pc, [r3, #60]
  4cc6d4:	ec532b18 	vmov	r2, r3, d8
  4cc6d8:	e58d0000 	str	r0, [sp]
  4cc6dc:	e59f01a8 	ldr	r0, [pc, #424]	; 4cc88c <_ZN12AnimatorTree15updateAnimatorsEi+0x57c>
  4cc6e0:	e08f0000 	add	r0, pc, r0
  4cc6e4:	eb10e207 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cc6e8:	e1a00004 	mov	r0, r4
  4cc6ec:	e3a01004 	mov	r1, #4	; 0x4
  4cc6f0:	ebfffa2f 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cc6f4:	e5903028 	ldr	r3, [r0, #40]
  4cc6f8:	edd37a01 	flds	s15, [r3, #4]
  4cc6fc:	eeb76ae7 	fcvtds	d6, s15
  4cc700:	e59f0188 	ldr	r0, [pc, #392]	; 4cc890 <_ZN12AnimatorTree15updateAnimatorsEi+0x580>
  4cc704:	e08f0000 	add	r0, pc, r0
  4cc708:	ec532b16 	vmov	r2, r3, d6
  4cc70c:	eb10e1fd 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4cc710:	eaffff43 	b	4cc424 <_ZN12AnimatorTree15updateAnimatorsEi+0x114>
  4cc714:	e3a05000 	mov	r5, #0	; 0x0
  4cc718:	eaffff3c 	b	4cc410 <_ZN12AnimatorTree15updateAnimatorsEi+0x100>
  4cc71c:	e59f1170 	ldr	r1, [pc, #368]	; 4cc894 <_ZN12AnimatorTree15updateAnimatorsEi+0x584>
  4cc720:	e08f1001 	add	r1, pc, r1
  4cc724:	eaffff49 	b	4cc450 <_ZN12AnimatorTree15updateAnimatorsEi+0x140>
  4cc728:	e3a05000 	mov	r5, #0	; 0x0
  4cc72c:	e3a01004 	mov	r1, #4	; 0x4
  4cc730:	e580500c 	str	r5, [r0, #12]
  4cc734:	e5805008 	str	r5, [r0, #8]
  4cc738:	ebfffa1d 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cc73c:	e1a01005 	mov	r1, r5
  4cc740:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4cc744:	e3a05001 	mov	r5, #1	; 0x1
  4cc748:	e2800028 	add	r0, r0, #40	; 0x28
  4cc74c:	ebff5bd3 	bl	4a36a0 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBase9setWeightEif>
  4cc750:	e1a00004 	mov	r0, r4
  4cc754:	e3a01004 	mov	r1, #4	; 0x4
  4cc758:	ebfffa15 	bl	4cafb4 <_ZNK12AnimatorTree10getBlenderEi>
  4cc75c:	e1a01005 	mov	r1, r5
  4cc760:	e3a02000 	mov	r2, #0	; 0x0
  4cc764:	e2800028 	add	r0, r0, #40	; 0x28
  4cc768:	ebff5bcc 	bl	4a36a0 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBase9setWeightEif>
  4cc76c:	eaffff27 	b	4cc410 <_ZN12AnimatorTree15updateAnimatorsEi+0x100>
  4cc770:	e5903040 	ldr	r3, [r0, #64]
  4cc774:	e2833001 	add	r3, r3, #1	; 0x1
  4cc778:	e5803040 	str	r3, [r0, #64]
  4cc77c:	eaffff0b 	b	4cc3b0 <_ZN12AnimatorTree15updateAnimatorsEi+0xa0>
  4cc780:	e5903040 	ldr	r3, [r0, #64]
  4cc784:	e3a05001 	mov	r5, #1	; 0x1
  4cc788:	e0833005 	add	r3, r3, r5
  4cc78c:	e5803040 	str	r3, [r0, #64]
  4cc790:	eaffff1e 	b	4cc410 <_ZN12AnimatorTree15updateAnimatorsEi+0x100>
  4cc794:	e59f00fc 	ldr	r0, [pc, #252]	; 4cc898 <_ZN12AnimatorTree15updateAnimatorsEi+0x588>
  4cc798:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc79c:	e59f20f8 	ldr	r2, [pc, #248]	; 4cc89c <_ZN12AnimatorTree15updateAnimatorsEi+0x58c>
  4cc7a0:	e59f30f8 	ldr	r3, [pc, #248]	; 4cc8a0 <_ZN12AnimatorTree15updateAnimatorsEi+0x590>
  4cc7a4:	e08f0000 	add	r0, pc, r0
  4cc7a8:	e08f2002 	add	r2, pc, r2
  4cc7ac:	e08f3003 	add	r3, pc, r3
  4cc7b0:	ebfa92f2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc7b4:	e5963000 	ldr	r3, [r6]
  4cc7b8:	eaffff4a 	b	4cc4e8 <_ZN12AnimatorTree15updateAnimatorsEi+0x1d8>
  4cc7bc:	e59f00e0 	ldr	r0, [pc, #224]	; 4cc8a4 <_ZN12AnimatorTree15updateAnimatorsEi+0x594>
  4cc7c0:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc7c4:	e59f20dc 	ldr	r2, [pc, #220]	; 4cc8a8 <_ZN12AnimatorTree15updateAnimatorsEi+0x598>
  4cc7c8:	e59f30dc 	ldr	r3, [pc, #220]	; 4cc8ac <_ZN12AnimatorTree15updateAnimatorsEi+0x59c>
  4cc7cc:	e08f0000 	add	r0, pc, r0
  4cc7d0:	e08f2002 	add	r2, pc, r2
  4cc7d4:	e08f3003 	add	r3, pc, r3
  4cc7d8:	ebfa92e8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc7dc:	e5963000 	ldr	r3, [r6]
  4cc7e0:	eaffffb7 	b	4cc6c4 <_ZN12AnimatorTree15updateAnimatorsEi+0x3b4>
  4cc7e4:	e59f00c4 	ldr	r0, [pc, #196]	; 4cc8b0 <_ZN12AnimatorTree15updateAnimatorsEi+0x5a0>
  4cc7e8:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc7ec:	e59f20c0 	ldr	r2, [pc, #192]	; 4cc8b4 <_ZN12AnimatorTree15updateAnimatorsEi+0x5a4>
  4cc7f0:	e59f30c0 	ldr	r3, [pc, #192]	; 4cc8b8 <_ZN12AnimatorTree15updateAnimatorsEi+0x5a8>
  4cc7f4:	e08f0000 	add	r0, pc, r0
  4cc7f8:	e08f2002 	add	r2, pc, r2
  4cc7fc:	e08f3003 	add	r3, pc, r3
  4cc800:	ebfa92de 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc804:	e5963000 	ldr	r3, [r6]
  4cc808:	eaffff94 	b	4cc660 <_ZN12AnimatorTree15updateAnimatorsEi+0x350>
  4cc80c:	e59f00a8 	ldr	r0, [pc, #168]	; 4cc8bc <_ZN12AnimatorTree15updateAnimatorsEi+0x5ac>
  4cc810:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc814:	e59f20a4 	ldr	r2, [pc, #164]	; 4cc8c0 <_ZN12AnimatorTree15updateAnimatorsEi+0x5b0>
  4cc818:	e59f30a4 	ldr	r3, [pc, #164]	; 4cc8c4 <_ZN12AnimatorTree15updateAnimatorsEi+0x5b4>
  4cc81c:	e08f0000 	add	r0, pc, r0
  4cc820:	e08f2002 	add	r2, pc, r2
  4cc824:	e08f3003 	add	r3, pc, r3
  4cc828:	ebfa92d4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc82c:	e5963000 	ldr	r3, [r6]
  4cc830:	eaffff71 	b	4cc5fc <_ZN12AnimatorTree15updateAnimatorsEi+0x2ec>
  4cc834:	e59f008c 	ldr	r0, [pc, #140]	; 4cc8c8 <_ZN12AnimatorTree15updateAnimatorsEi+0x5b8>
  4cc838:	e3a010a6 	mov	r1, #166	; 0xa6
  4cc83c:	e59f2088 	ldr	r2, [pc, #136]	; 4cc8cc <_ZN12AnimatorTree15updateAnimatorsEi+0x5bc>
  4cc840:	e59f3088 	ldr	r3, [pc, #136]	; 4cc8d0 <_ZN12AnimatorTree15updateAnimatorsEi+0x5c0>
  4cc844:	e08f0000 	add	r0, pc, r0
  4cc848:	e08f2002 	add	r2, pc, r2
  4cc84c:	e08f3003 	add	r3, pc, r3
  4cc850:	ebfa92ca 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cc854:	e5963000 	ldr	r3, [r6]
  4cc858:	eaffff3b 	b	4cc54c <_ZN12AnimatorTree15updateAnimatorsEi+0x23c>
  4cc85c:	009bd5d0 	.word	0x009bd5d0
  4cc860:	0086f018 	.word	0x0086f018
  4cc864:	008c4764 	.word	0x008c4764
  4cc868:	0086f014 	.word	0x0086f014
  4cc86c:	0086eefc 	.word	0x0086eefc
  4cc870:	0086eee8 	.word	0x0086eee8
  4cc874:	0086ef78 	.word	0x0086ef78
  4cc878:	0086ef2c 	.word	0x0086ef2c
  4cc87c:	0086ee44 	.word	0x0086ee44
  4cc880:	0086ee2c 	.word	0x0086ee2c
  4cc884:	0086eddc 	.word	0x0086eddc
  4cc888:	0086ed90 	.word	0x0086ed90
  4cc88c:	0086ed44 	.word	0x0086ed44
  4cc890:	0086ed38 	.word	0x0086ed38
  4cc894:	008c4484 	.word	0x008c4484
  4cc898:	0085d5f0 	.word	0x0085d5f0
  4cc89c:	00878640 	.word	0x00878640
  4cc8a0:	0085d624 	.word	0x0085d624
  4cc8a4:	0085d5c8 	.word	0x0085d5c8
  4cc8a8:	00878618 	.word	0x00878618
  4cc8ac:	0085d5fc 	.word	0x0085d5fc
  4cc8b0:	0085d5a0 	.word	0x0085d5a0
  4cc8b4:	008785f0 	.word	0x008785f0
  4cc8b8:	0085d5d4 	.word	0x0085d5d4
  4cc8bc:	0085d578 	.word	0x0085d578
  4cc8c0:	008785c8 	.word	0x008785c8
  4cc8c4:	0085d5ac 	.word	0x0085d5ac
  4cc8c8:	0085d550 	.word	0x0085d550
  4cc8cc:	008785a0 	.word	0x008785a0
  4cc8d0:	0085d584 	.word	0x0085d584
