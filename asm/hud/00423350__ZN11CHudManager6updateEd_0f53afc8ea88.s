/* _ZN11CHudManager6updateEd
 * CHudManager::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5856
 * Address: 0x00423350  Size: 0xef0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 5856
 * Status: analysis listing
 */

00423350 <_ZN11CHudManager6updateEd>:
  423350:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  423354:	ed2d8b02 	vstmdb	sp!, {d8}
  423358:	e59f5890 	ldr	r5, [pc, #2192]	; 423bf0 <_ZN11CHudManager6updateEd+0x8a0>
  42335c:	ec432b18 	vmov	d8, r2, r3
  423360:	e59f388c 	ldr	r3, [pc, #2188]	; 423bf4 <_ZN11CHudManager6updateEd+0x8a4>
  423364:	e24ddf8b 	sub	sp, sp, #556	; 0x22c
  423368:	e08f5005 	add	r5, pc, r5
  42336c:	e1a04000 	mov	r4, r0
  423370:	e7953003 	ldr	r3, [r5, r3]
  423374:	e5d32000 	ldrb	r2, [r3]
  423378:	e3520000 	cmp	r2, #0	; 0x0
  42337c:	1a00001d 	bne	4233f8 <_ZN11CHudManager6updateEd+0xa8>
  423380:	e5903038 	ldr	r3, [r0, #56]
  423384:	ed937a17 	flds	s14, [r3, #92]
  423388:	e59f3868 	ldr	r3, [pc, #2152]	; 423bf8 <_ZN11CHudManager6updateEd+0x8a8>
  42338c:	e7953003 	ldr	r3, [r5, r3]
  423390:	edd37a00 	flds	s15, [r3]
  423394:	eef87ae7 	fsitos	s15, s15
  423398:	eeb47ae7 	fcmpes	s14, s15
  42339c:	eef1fa10 	fmstat
  4233a0:	ca000218 	bgt	423c08 <_ZN11CHudManager6updateEd+0x8b8>
  4233a4:	e59f7850 	ldr	r7, [pc, #2128]	; 423bfc <_ZN11CHudManager6updateEd+0x8ac>
  4233a8:	e7953007 	ldr	r3, [r5, r7]
  4233ac:	e5930000 	ldr	r0, [r3]
  4233b0:	ebfd47e8 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  4233b4:	e3a01000 	mov	r1, #0	; 0x0
  4233b8:	eb13924b 	bl	907cec <_ZN3glf12InputManager11GetKeyboardEj>
  4233bc:	e2806066 	add	r6, r0, #102	; 0x66
  4233c0:	e1a00006 	mov	r0, r6
  4233c4:	eb13885c 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  4233c8:	e3500000 	cmp	r0, #0	; 0x0
  4233cc:	1a0001d5 	bne	423b28 <_ZN11CHudManager6updateEd+0x7d8>
  4233d0:	e1a00006 	mov	r0, r6
  4233d4:	eb138860 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  4233d8:	e3500000 	cmp	r0, #0	; 0x0
  4233dc:	1a0001eb 	bne	423b90 <_ZN11CHudManager6updateEd+0x840>
  4233e0:	ebfe5875 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  4233e4:	e3500000 	cmp	r0, #0	; 0x0
  4233e8:	1a00013b 	bne	4238dc <_ZN11CHudManager6updateEd+0x58c>
  4233ec:	e28ddf8b 	add	sp, sp, #556	; 0x22c
  4233f0:	ecbd8b02 	vldmia	sp!, {d8}
  4233f4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4233f8:	e5903038 	ldr	r3, [r0, #56]
  4233fc:	ed937a17 	flds	s14, [r3, #92]
  423400:	e59f37f0 	ldr	r3, [pc, #2032]	; 423bf8 <_ZN11CHudManager6updateEd+0x8a8>
  423404:	e7953003 	ldr	r3, [r5, r3]
  423408:	edd37a00 	flds	s15, [r3]
  42340c:	eef87ae7 	fsitos	s15, s15
  423410:	eeb47ae7 	fcmpes	s14, s15
  423414:	eef1fa10 	fmstat
  423418:	5affffe1 	bpl	4233a4 <_ZN11CHudManager6updateEd+0x54>
  42341c:	e59020ac 	ldr	r2, [r0, #172]
  423420:	e3a01001 	mov	r1, #1	; 0x1
  423424:	e5c21010 	strb	r1, [r2, #16]
  423428:	edd37a00 	flds	s15, [r3]
  42342c:	eef87ae7 	fsitos	s15, s15
  423430:	e5902038 	ldr	r2, [r0, #56]
  423434:	ed927a17 	flds	s14, [r2, #92]
  423438:	ee777a27 	fadds	s15, s14, s15
  42343c:	edc27a17 	fsts	s15, [r2, #92]
  423440:	edd37a00 	flds	s15, [r3]
  423444:	eef87ae7 	fsitos	s15, s15
  423448:	e5902038 	ldr	r2, [r0, #56]
  42344c:	ed927a19 	flds	s14, [r2, #100]
  423450:	ee777a27 	fadds	s15, s14, s15
  423454:	edc27a19 	fsts	s15, [r2, #100]
  423458:	edd37a00 	flds	s15, [r3]
  42345c:	eef87ae7 	fsitos	s15, s15
  423460:	e590209c 	ldr	r2, [r0, #156]
  423464:	ed927a17 	flds	s14, [r2, #92]
  423468:	ee777a27 	fadds	s15, s14, s15
  42346c:	edc27a17 	fsts	s15, [r2, #92]
  423470:	edd37a00 	flds	s15, [r3]
  423474:	eef87ae7 	fsitos	s15, s15
  423478:	e590209c 	ldr	r2, [r0, #156]
  42347c:	ed927a19 	flds	s14, [r2, #100]
  423480:	ee777a27 	fadds	s15, s14, s15
  423484:	edc27a19 	fsts	s15, [r2, #100]
  423488:	edd37a00 	flds	s15, [r3]
  42348c:	eef87ae7 	fsitos	s15, s15
  423490:	e5902064 	ldr	r2, [r0, #100]
  423494:	ed927a17 	flds	s14, [r2, #92]
  423498:	ee777a27 	fadds	s15, s14, s15
  42349c:	edc27a17 	fsts	s15, [r2, #92]
  4234a0:	edd37a00 	flds	s15, [r3]
  4234a4:	eef87ae7 	fsitos	s15, s15
  4234a8:	e5902064 	ldr	r2, [r0, #100]
  4234ac:	ed927a19 	flds	s14, [r2, #100]
  4234b0:	ee777a27 	fadds	s15, s14, s15
  4234b4:	edc27a19 	fsts	s15, [r2, #100]
  4234b8:	edd37a00 	flds	s15, [r3]
  4234bc:	eef87ae7 	fsitos	s15, s15
  4234c0:	e5902088 	ldr	r2, [r0, #136]
  4234c4:	ed927a17 	flds	s14, [r2, #92]
  4234c8:	ee777a27 	fadds	s15, s14, s15
  4234cc:	edc27a17 	fsts	s15, [r2, #92]
  4234d0:	edd37a00 	flds	s15, [r3]
  4234d4:	eef87ae7 	fsitos	s15, s15
  4234d8:	e5902088 	ldr	r2, [r0, #136]
  4234dc:	ed927a19 	flds	s14, [r2, #100]
  4234e0:	ee777a27 	fadds	s15, s14, s15
  4234e4:	edc27a19 	fsts	s15, [r2, #100]
  4234e8:	edd37a00 	flds	s15, [r3]
  4234ec:	eef87ae7 	fsitos	s15, s15
  4234f0:	e5902058 	ldr	r2, [r0, #88]
  4234f4:	ed927a17 	flds	s14, [r2, #92]
  4234f8:	ee777a27 	fadds	s15, s14, s15
  4234fc:	edc27a17 	fsts	s15, [r2, #92]
  423500:	edd37a00 	flds	s15, [r3]
  423504:	eef87ae7 	fsitos	s15, s15
  423508:	e5902058 	ldr	r2, [r0, #88]
  42350c:	ed927a19 	flds	s14, [r2, #100]
  423510:	ee777a27 	fadds	s15, s14, s15
  423514:	edc27a19 	fsts	s15, [r2, #100]
  423518:	edd37a00 	flds	s15, [r3]
  42351c:	eef87ae7 	fsitos	s15, s15
  423520:	e5902064 	ldr	r2, [r0, #100]
  423524:	ed927a17 	flds	s14, [r2, #92]
  423528:	ee777a27 	fadds	s15, s14, s15
  42352c:	edc27a17 	fsts	s15, [r2, #92]
  423530:	edd37a00 	flds	s15, [r3]
  423534:	eef87ae7 	fsitos	s15, s15
  423538:	e5902064 	ldr	r2, [r0, #100]
  42353c:	ed927a19 	flds	s14, [r2, #100]
  423540:	ee777a27 	fadds	s15, s14, s15
  423544:	edc27a19 	fsts	s15, [r2, #100]
  423548:	edd37a00 	flds	s15, [r3]
  42354c:	eef87ae7 	fsitos	s15, s15
  423550:	e5902084 	ldr	r2, [r0, #132]
  423554:	ed927a17 	flds	s14, [r2, #92]
  423558:	ee777a27 	fadds	s15, s14, s15
  42355c:	edc27a17 	fsts	s15, [r2, #92]
  423560:	edd37a00 	flds	s15, [r3]
  423564:	eef87ae7 	fsitos	s15, s15
  423568:	e5902084 	ldr	r2, [r0, #132]
  42356c:	ed927a19 	flds	s14, [r2, #100]
  423570:	ee777a27 	fadds	s15, s14, s15
  423574:	edc27a19 	fsts	s15, [r2, #100]
  423578:	edd37a00 	flds	s15, [r3]
  42357c:	eef87ae7 	fsitos	s15, s15
  423580:	e5902098 	ldr	r2, [r0, #152]
  423584:	ed927a17 	flds	s14, [r2, #92]
  423588:	ee777a27 	fadds	s15, s14, s15
  42358c:	edc27a17 	fsts	s15, [r2, #92]
  423590:	edd37a00 	flds	s15, [r3]
  423594:	eef87ae7 	fsitos	s15, s15
  423598:	e5902098 	ldr	r2, [r0, #152]
  42359c:	ed927a19 	flds	s14, [r2, #100]
  4235a0:	ee777a27 	fadds	s15, s14, s15
  4235a4:	edc27a19 	fsts	s15, [r2, #100]
  4235a8:	edd37a00 	flds	s15, [r3]
  4235ac:	eef87ae7 	fsitos	s15, s15
  4235b0:	e5902060 	ldr	r2, [r0, #96]
  4235b4:	ed927a17 	flds	s14, [r2, #92]
  4235b8:	ee777a27 	fadds	s15, s14, s15
  4235bc:	edc27a17 	fsts	s15, [r2, #92]
  4235c0:	edd37a00 	flds	s15, [r3]
  4235c4:	eef87ae7 	fsitos	s15, s15
  4235c8:	e5902060 	ldr	r2, [r0, #96]
  4235cc:	ed927a19 	flds	s14, [r2, #100]
  4235d0:	ee777a27 	fadds	s15, s14, s15
  4235d4:	edc27a19 	fsts	s15, [r2, #100]
  4235d8:	edd37a00 	flds	s15, [r3]
  4235dc:	eef87ae7 	fsitos	s15, s15
  4235e0:	e590203c 	ldr	r2, [r0, #60]
  4235e4:	ed927a17 	flds	s14, [r2, #92]
  4235e8:	ee777a27 	fadds	s15, s14, s15
  4235ec:	edc27a17 	fsts	s15, [r2, #92]
  4235f0:	edd37a00 	flds	s15, [r3]
  4235f4:	eef87ae7 	fsitos	s15, s15
  4235f8:	e590203c 	ldr	r2, [r0, #60]
  4235fc:	ed927a19 	flds	s14, [r2, #100]
  423600:	ee777a27 	fadds	s15, s14, s15
  423604:	edc27a19 	fsts	s15, [r2, #100]
  423608:	edd37a00 	flds	s15, [r3]
  42360c:	eef87ae7 	fsitos	s15, s15
  423610:	e5902068 	ldr	r2, [r0, #104]
  423614:	ed927a17 	flds	s14, [r2, #92]
  423618:	ee777a27 	fadds	s15, s14, s15
  42361c:	edc27a17 	fsts	s15, [r2, #92]
  423620:	edd37a00 	flds	s15, [r3]
  423624:	eef87ae7 	fsitos	s15, s15
  423628:	e5902068 	ldr	r2, [r0, #104]
  42362c:	ed927a19 	flds	s14, [r2, #100]
  423630:	ee777a27 	fadds	s15, s14, s15
  423634:	edc27a19 	fsts	s15, [r2, #100]
  423638:	edd37a00 	flds	s15, [r3]
  42363c:	eef87ae7 	fsitos	s15, s15
  423640:	e590206c 	ldr	r2, [r0, #108]
  423644:	ed927a17 	flds	s14, [r2, #92]
  423648:	ee777a27 	fadds	s15, s14, s15
  42364c:	edc27a17 	fsts	s15, [r2, #92]
  423650:	edd37a00 	flds	s15, [r3]
  423654:	eef87ae7 	fsitos	s15, s15
  423658:	e590206c 	ldr	r2, [r0, #108]
  42365c:	ed927a19 	flds	s14, [r2, #100]
  423660:	ee777a27 	fadds	s15, s14, s15
  423664:	edc27a19 	fsts	s15, [r2, #100]
  423668:	edd37a00 	flds	s15, [r3]
  42366c:	eef87ae7 	fsitos	s15, s15
  423670:	e5902070 	ldr	r2, [r0, #112]
  423674:	ed927a17 	flds	s14, [r2, #92]
  423678:	ee777a27 	fadds	s15, s14, s15
  42367c:	edc27a17 	fsts	s15, [r2, #92]
  423680:	edd37a00 	flds	s15, [r3]
  423684:	eef87ae7 	fsitos	s15, s15
  423688:	e5902070 	ldr	r2, [r0, #112]
  42368c:	ed927a19 	flds	s14, [r2, #100]
  423690:	ee777a27 	fadds	s15, s14, s15
  423694:	edc27a19 	fsts	s15, [r2, #100]
  423698:	edd37a00 	flds	s15, [r3]
  42369c:	eef87ae7 	fsitos	s15, s15
  4236a0:	e5902048 	ldr	r2, [r0, #72]
  4236a4:	ed927a17 	flds	s14, [r2, #92]
  4236a8:	ee777a27 	fadds	s15, s14, s15
  4236ac:	edc27a17 	fsts	s15, [r2, #92]
  4236b0:	edd37a00 	flds	s15, [r3]
  4236b4:	eef87ae7 	fsitos	s15, s15
  4236b8:	e5902048 	ldr	r2, [r0, #72]
  4236bc:	ed927a19 	flds	s14, [r2, #100]
  4236c0:	ee777a27 	fadds	s15, s14, s15
  4236c4:	edc27a19 	fsts	s15, [r2, #100]
  4236c8:	edd37a00 	flds	s15, [r3]
  4236cc:	eef87ae7 	fsitos	s15, s15
  4236d0:	e590204c 	ldr	r2, [r0, #76]
  4236d4:	ed927a17 	flds	s14, [r2, #92]
  4236d8:	ee777a27 	fadds	s15, s14, s15
  4236dc:	edc27a17 	fsts	s15, [r2, #92]
  4236e0:	edd37a00 	flds	s15, [r3]
  4236e4:	eef87ae7 	fsitos	s15, s15
  4236e8:	e590204c 	ldr	r2, [r0, #76]
  4236ec:	ed927a19 	flds	s14, [r2, #100]
  4236f0:	ee777a27 	fadds	s15, s14, s15
  4236f4:	edc27a19 	fsts	s15, [r2, #100]
  4236f8:	edd37a00 	flds	s15, [r3]
  4236fc:	eef87ae7 	fsitos	s15, s15
  423700:	e5902050 	ldr	r2, [r0, #80]
  423704:	ed927a17 	flds	s14, [r2, #92]
  423708:	ee777a27 	fadds	s15, s14, s15
  42370c:	edc27a17 	fsts	s15, [r2, #92]
  423710:	edd37a00 	flds	s15, [r3]
  423714:	eef87ae7 	fsitos	s15, s15
  423718:	e5902050 	ldr	r2, [r0, #80]
  42371c:	ed927a19 	flds	s14, [r2, #100]
  423720:	ee777a27 	fadds	s15, s14, s15
  423724:	edc27a19 	fsts	s15, [r2, #100]
  423728:	edd37a00 	flds	s15, [r3]
  42372c:	eef87ae7 	fsitos	s15, s15
  423730:	e5902054 	ldr	r2, [r0, #84]
  423734:	ed927a17 	flds	s14, [r2, #92]
  423738:	ee777a27 	fadds	s15, s14, s15
  42373c:	edc27a17 	fsts	s15, [r2, #92]
  423740:	edd37a00 	flds	s15, [r3]
  423744:	eef87ae7 	fsitos	s15, s15
  423748:	e5902054 	ldr	r2, [r0, #84]
  42374c:	ed927a19 	flds	s14, [r2, #100]
  423750:	ee777a27 	fadds	s15, s14, s15
  423754:	edc27a19 	fsts	s15, [r2, #100]
  423758:	edd37a00 	flds	s15, [r3]
  42375c:	eef87ae7 	fsitos	s15, s15
  423760:	e5902040 	ldr	r2, [r0, #64]
  423764:	ed927a17 	flds	s14, [r2, #92]
  423768:	ee777a27 	fadds	s15, s14, s15
  42376c:	edc27a17 	fsts	s15, [r2, #92]
  423770:	edd37a00 	flds	s15, [r3]
  423774:	eef87ae7 	fsitos	s15, s15
  423778:	e5902040 	ldr	r2, [r0, #64]
  42377c:	ed927a19 	flds	s14, [r2, #100]
  423780:	ee777a27 	fadds	s15, s14, s15
  423784:	edc27a19 	fsts	s15, [r2, #100]
  423788:	edd37a00 	flds	s15, [r3]
  42378c:	eef87ae7 	fsitos	s15, s15
  423790:	e5902044 	ldr	r2, [r0, #68]
  423794:	ed927a17 	flds	s14, [r2, #92]
  423798:	ee777a27 	fadds	s15, s14, s15
  42379c:	edc27a17 	fsts	s15, [r2, #92]
  4237a0:	edd37a00 	flds	s15, [r3]
  4237a4:	eef87ae7 	fsitos	s15, s15
  4237a8:	e5902044 	ldr	r2, [r0, #68]
  4237ac:	ed927a19 	flds	s14, [r2, #100]
  4237b0:	ee777a27 	fadds	s15, s14, s15
  4237b4:	edc27a19 	fsts	s15, [r2, #100]
  4237b8:	edd37a00 	flds	s15, [r3]
  4237bc:	eef87ae7 	fsitos	s15, s15
  4237c0:	e5902074 	ldr	r2, [r0, #116]
  4237c4:	ed927a17 	flds	s14, [r2, #92]
  4237c8:	ee777a27 	fadds	s15, s14, s15
  4237cc:	edc27a17 	fsts	s15, [r2, #92]
  4237d0:	edd37a00 	flds	s15, [r3]
  4237d4:	eef87ae7 	fsitos	s15, s15
  4237d8:	e5902074 	ldr	r2, [r0, #116]
  4237dc:	ed927a19 	flds	s14, [r2, #100]
  4237e0:	ee777a27 	fadds	s15, s14, s15
  4237e4:	edc27a19 	fsts	s15, [r2, #100]
  4237e8:	edd37a00 	flds	s15, [r3]
  4237ec:	eef87ae7 	fsitos	s15, s15
  4237f0:	e5902078 	ldr	r2, [r0, #120]
  4237f4:	ed927a17 	flds	s14, [r2, #92]
  4237f8:	ee777a27 	fadds	s15, s14, s15
  4237fc:	edc27a17 	fsts	s15, [r2, #92]
  423800:	edd37a00 	flds	s15, [r3]
  423804:	eef87ae7 	fsitos	s15, s15
  423808:	e5902078 	ldr	r2, [r0, #120]
  42380c:	ed927a19 	flds	s14, [r2, #100]
  423810:	ee777a27 	fadds	s15, s14, s15
  423814:	edc27a19 	fsts	s15, [r2, #100]
  423818:	edd37a00 	flds	s15, [r3]
  42381c:	eef87ae7 	fsitos	s15, s15
  423820:	e590207c 	ldr	r2, [r0, #124]
  423824:	ed927a17 	flds	s14, [r2, #92]
  423828:	ee777a27 	fadds	s15, s14, s15
  42382c:	edc27a17 	fsts	s15, [r2, #92]
  423830:	edd37a00 	flds	s15, [r3]
  423834:	eef87ae7 	fsitos	s15, s15
  423838:	e590207c 	ldr	r2, [r0, #124]
  42383c:	ed927a19 	flds	s14, [r2, #100]
  423840:	ee777a27 	fadds	s15, s14, s15
  423844:	edc27a19 	fsts	s15, [r2, #100]
  423848:	edd37a00 	flds	s15, [r3]
  42384c:	eef87ae7 	fsitos	s15, s15
  423850:	e5902080 	ldr	r2, [r0, #128]
  423854:	ed927a17 	flds	s14, [r2, #92]
  423858:	ee777a27 	fadds	s15, s14, s15
  42385c:	edc27a17 	fsts	s15, [r2, #92]
  423860:	edd37a00 	flds	s15, [r3]
  423864:	eef87ae7 	fsitos	s15, s15
  423868:	e5902080 	ldr	r2, [r0, #128]
  42386c:	ed927a19 	flds	s14, [r2, #100]
  423870:	ee777a27 	fadds	s15, s14, s15
  423874:	edc27a19 	fsts	s15, [r2, #100]
  423878:	edd37a00 	flds	s15, [r3]
  42387c:	eef87ae7 	fsitos	s15, s15
  423880:	e59020b8 	ldr	r2, [r0, #184]
  423884:	ed927a17 	flds	s14, [r2, #92]
  423888:	ee777a27 	fadds	s15, s14, s15
  42388c:	edc27a17 	fsts	s15, [r2, #92]
  423890:	edd37a00 	flds	s15, [r3]
  423894:	eef87ae7 	fsitos	s15, s15
  423898:	e59020b8 	ldr	r2, [r0, #184]
  42389c:	ed927a19 	flds	s14, [r2, #100]
  4238a0:	ee777a27 	fadds	s15, s14, s15
  4238a4:	edc27a19 	fsts	s15, [r2, #100]
  4238a8:	edd37a00 	flds	s15, [r3]
  4238ac:	eef87ae7 	fsitos	s15, s15
  4238b0:	e59020b4 	ldr	r2, [r0, #180]
  4238b4:	ed927a17 	flds	s14, [r2, #92]
  4238b8:	ee777a27 	fadds	s15, s14, s15
  4238bc:	edc27a17 	fsts	s15, [r2, #92]
  4238c0:	edd37a00 	flds	s15, [r3]
  4238c4:	eef87ae7 	fsitos	s15, s15
  4238c8:	e59030b4 	ldr	r3, [r0, #180]
  4238cc:	ed937a19 	flds	s14, [r3, #100]
  4238d0:	ee777a27 	fadds	s15, s14, s15
  4238d4:	edc37a19 	fsts	s15, [r3, #100]
  4238d8:	eafffeb1 	b	4233a4 <_ZN11CHudManager6updateEd+0x54>
  4238dc:	eebd8bc8 	ftosizd	s16, d8
  4238e0:	e7953007 	ldr	r3, [r5, r7]
  4238e4:	e28d1f89 	add	r1, sp, #548	; 0x224
  4238e8:	e28d2e22 	add	r2, sp, #544	; 0x220
  4238ec:	eddf7abe 	flds	s15, [pc, #760]
  4238f0:	edcd7a88 	fsts	s15, [sp, #544]
  4238f4:	e5930000 	ldr	r0, [r3]
  4238f8:	edcd7a89 	fsts	s15, [sp, #548]
  4238fc:	e59f32fc 	ldr	r3, [pc, #764]	; 423c00 <_ZN11CHudManager6updateEd+0x8b0>
  423900:	e7953003 	ldr	r3, [r5, r3]
  423904:	ed838a00 	fsts	s16, [r3]
  423908:	ebfdd449 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  42390c:	e5d47114 	ldrb	r7, [r4, #276]
  423910:	e3570000 	cmp	r7, #0	; 0x0
  423914:	1a000055 	bne	423a70 <_ZN11CHudManager6updateEd+0x720>
  423918:	e5943100 	ldr	r3, [r4, #256]
  42391c:	e5949104 	ldr	r9, [r4, #260]
  423920:	e59f22dc 	ldr	r2, [pc, #732]	; 423c04 <_ZN11CHudManager6updateEd+0x8b4>
  423924:	e0639009 	rsb	r9, r3, r9
  423928:	e7952002 	ldr	r2, [r5, r2]
  42392c:	e1b09149 	asrs	r9, r9, #2
  423930:	e5926000 	ldr	r6, [r2]
  423934:	0a0001f3 	beq	424108 <_ZN11CHudManager6updateEd+0xdb8>
  423938:	e28d8e21 	add	r8, sp, #528	; 0x210
  42393c:	e1a09007 	mov	r9, r7
  423940:	ea000013 	b	423994 <_ZN11CHudManager6updateEd+0x644>
  423944:	e5953000 	ldr	r3, [r5]
  423948:	e1a0e00f 	mov	lr, pc
  42394c:	e593f018 	ldr	pc, [r3, #24]
  423950:	e3500000 	cmp	r0, #0	; 0x0
  423954:	1a0001da 	bne	4240c4 <_ZN11CHudManager6updateEd+0xd74>
  423958:	e5963000 	ldr	r3, [r6]
  42395c:	e1a01008 	mov	r1, r8
  423960:	e1a00006 	mov	r0, r6
  423964:	e2877001 	add	r7, r7, #1	; 0x1
  423968:	e1a0e00f 	mov	lr, pc
  42396c:	e593f038 	ldr	pc, [r3, #56]
  423970:	e2901001 	adds	r1, r0, #1	; 0x1
  423974:	13a01001 	movne	r1, #1	; 0x1
  423978:	e1a00005 	mov	r0, r5
  42397c:	eb003cc8 	bl	432ca4 <_ZN10HudElement23setWasInRegionLastFrameEb>
  423980:	e5943100 	ldr	r3, [r4, #256]
  423984:	e5942104 	ldr	r2, [r4, #260]
  423988:	e0632002 	rsb	r2, r3, r2
  42398c:	e1570142 	cmp	r7, r2, asr #2
  423990:	2a0001fc 	bcs	424188 <_ZN11CHudManager6updateEd+0xe38>
  423994:	e7935107 	ldr	r5, [r3, r7, lsl #2]
  423998:	e1a00008 	mov	r0, r8
  42399c:	e1a01005 	mov	r1, r5
  4239a0:	e5953000 	ldr	r3, [r5]
  4239a4:	e1a0e00f 	mov	lr, pc
  4239a8:	e593f024 	ldr	pc, [r3, #36]
  4239ac:	ed9d7a89 	flds	s14, [sp, #548]
  4239b0:	eddd6a84 	flds	s13, [sp, #528]
  4239b4:	ee266a87 	fmuls	s12, s13, s14
  4239b8:	eddd6a86 	flds	s13, [sp, #536]
  4239bc:	eddd7a88 	flds	s15, [sp, #544]
  4239c0:	e1a01008 	mov	r1, r8
  4239c4:	e1a00006 	mov	r0, r6
  4239c8:	ee666a87 	fmuls	s13, s13, s14
  4239cc:	ed9d7a87 	flds	s14, [sp, #540]
  4239d0:	ed8d6a84 	fsts	s12, [sp, #528]
  4239d4:	ee277a27 	fmuls	s14, s14, s15
  4239d8:	edcd6a86 	fsts	s13, [sp, #536]
  4239dc:	eddd6a85 	flds	s13, [sp, #532]
  4239e0:	ee667aa7 	fmuls	s15, s13, s15
  4239e4:	ed8d7a87 	fsts	s14, [sp, #540]
  4239e8:	edcd7a85 	fsts	s15, [sp, #532]
  4239ec:	e5963000 	ldr	r3, [r6]
  4239f0:	e1a0e00f 	mov	lr, pc
  4239f4:	e593f034 	ldr	pc, [r3, #52]
  4239f8:	e1a0a000 	mov	sl, r0
  4239fc:	e1a00005 	mov	r0, r5
  423a00:	e37a0001 	cmn	sl, #1	; 0x1
  423a04:	1affffce 	bne	423944 <_ZN11CHudManager6updateEd+0x5f4>
  423a08:	e5953000 	ldr	r3, [r5]
  423a0c:	e1a00005 	mov	r0, r5
  423a10:	e1a0e00f 	mov	lr, pc
  423a14:	e593f038 	ldr	pc, [r3, #56]
  423a18:	e3500000 	cmp	r0, #0	; 0x0
  423a1c:	0affffcd 	beq	423958 <_ZN11CHudManager6updateEd+0x608>
  423a20:	e3a01000 	mov	r1, #0	; 0x0
  423a24:	e1a00005 	mov	r0, r5
  423a28:	e1a02001 	mov	r2, r1
  423a2c:	eb003c81 	bl	432c38 <_ZN10HudElement5blinkEbb>
  423a30:	e1a00005 	mov	r0, r5
  423a34:	e5953000 	ldr	r3, [r5]
  423a38:	e1a0e00f 	mov	lr, pc
  423a3c:	e593f034 	ldr	pc, [r3, #52]
  423a40:	eaffffc4 	b	423958 <_ZN11CHudManager6updateEd+0x608>
  423a44:	e1a00003 	mov	r0, r3
  423a48:	e5933000 	ldr	r3, [r3]
  423a4c:	e1a0e00f 	mov	lr, pc
  423a50:	e593f008 	ldr	pc, [r3, #8]
  423a54:	e3500000 	cmp	r0, #0	; 0x0
  423a58:	0a000004 	beq	423a70 <_ZN11CHudManager6updateEd+0x720>
  423a5c:	e594310c 	ldr	r3, [r4, #268]
  423a60:	e1a00003 	mov	r0, r3
  423a64:	e5933000 	ldr	r3, [r3]
  423a68:	e1a0e00f 	mov	lr, pc
  423a6c:	e593f004 	ldr	pc, [r3, #4]
  423a70:	e5943004 	ldr	r3, [r4, #4]
  423a74:	e594200c 	ldr	r2, [r4, #12]
  423a78:	e1530002 	cmp	r3, r2
  423a7c:	0a000005 	beq	423a98 <_ZN11CHudManager6updateEd+0x748>
  423a80:	e5942010 	ldr	r2, [r4, #16]
  423a84:	e1530002 	cmp	r3, r2
  423a88:	0a000002 	beq	423a98 <_ZN11CHudManager6updateEd+0x748>
  423a8c:	e594201c 	ldr	r2, [r4, #28]
  423a90:	e1530002 	cmp	r3, r2
  423a94:	1afffe54 	bne	4233ec <_ZN11CHudManager6updateEd+0x9c>
  423a98:	e1a00003 	mov	r0, r3
  423a9c:	e5933000 	ldr	r3, [r3]
  423aa0:	e1a0e00f 	mov	lr, pc
  423aa4:	e593f008 	ldr	pc, [r3, #8]
  423aa8:	e3500000 	cmp	r0, #0	; 0x0
  423aac:	0afffe4e 	beq	4233ec <_ZN11CHudManager6updateEd+0x9c>
  423ab0:	e594300c 	ldr	r3, [r4, #12]
  423ab4:	e3a08401 	mov	r8, #16777216	; 0x1000000
  423ab8:	e3a09000 	mov	r9, #0	; 0x0
  423abc:	e1c300d8 	ldrd	r0, [r3, #8]
  423ac0:	e1806008 	orr	r6, r0, r8
  423ac4:	e1817009 	orr	r7, r1, r9
  423ac8:	e1c360f8 	strd	r6, [r3, #8]
  423acc:	e3a08010 	mov	r8, #16	; 0x10
  423ad0:	e594300c 	ldr	r3, [r4, #12]
  423ad4:	e3a09000 	mov	r9, #0	; 0x0
  423ad8:	e7e00c50 	ubfx	r0, r0, #24, #1
  423adc:	e1c3a0d8 	ldrd	sl, [r3, #8]
  423ae0:	e18a6008 	orr	r6, sl, r8
  423ae4:	e18b7009 	orr	r7, fp, r9
  423ae8:	e1c360f8 	strd	r6, [r3, #8]
  423aec:	e594300c 	ldr	r3, [r4, #12]
  423af0:	e5d3200b 	ldrb	r2, [r3, #11]
  423af4:	e2022001 	and	r2, r2, #1	; 0x1
  423af8:	e1500002 	cmp	r0, r2
  423afc:	0afffe3a 	beq	4233ec <_ZN11CHudManager6updateEd+0x9c>
  423b00:	e1a00003 	mov	r0, r3
  423b04:	e5933000 	ldr	r3, [r3]
  423b08:	e1a0e00f 	mov	lr, pc
  423b0c:	e593f004 	ldr	pc, [r3, #4]
  423b10:	e594300c 	ldr	r3, [r4, #12]
  423b14:	e1a00003 	mov	r0, r3
  423b18:	e5933000 	ldr	r3, [r3]
  423b1c:	e1a0e00f 	mov	lr, pc
  423b20:	e593f000 	ldr	pc, [r3]
  423b24:	eafffe30 	b	4233ec <_ZN11CHudManager6updateEd+0x9c>
  423b28:	e5943098 	ldr	r3, [r4, #152]
  423b2c:	e1a00003 	mov	r0, r3
  423b30:	e5933000 	ldr	r3, [r3]
  423b34:	e1a0e00f 	mov	lr, pc
  423b38:	e593f018 	ldr	pc, [r3, #24]
  423b3c:	e3500000 	cmp	r0, #0	; 0x0
  423b40:	0afffe22 	beq	4233d0 <_ZN11CHudManager6updateEd+0x80>
  423b44:	ebfd45fc 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  423b48:	ebfd4602 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  423b4c:	e3a01000 	mov	r1, #0	; 0x0
  423b50:	eb13906f 	bl	907d14 <_ZN3glf12InputManager10GetGamepadEj>
  423b54:	e3a01000 	mov	r1, #0	; 0x0
  423b58:	e3a020d6 	mov	r2, #214	; 0xd6
  423b5c:	e3a03003 	mov	r3, #3	; 0x3
  423b60:	e594c098 	ldr	ip, [r4, #152]
  423b64:	eddc7a16 	flds	s15, [ip, #88]
  423b68:	edcd7a00 	fsts	s15, [sp]
  423b6c:	eddc7a17 	flds	s15, [ip, #92]
  423b70:	e3a0c001 	mov	ip, #1	; 0x1
  423b74:	edcd7a01 	fsts	s15, [sp, #4]
  423b78:	e58dc008 	str	ip, [sp, #8]
  423b7c:	eb138b29 	bl	906828 <_ZN3glf7Gamepad15RaiseTouchEventEiNS_14InputEventTypeEjffb>
  423b80:	e1a00006 	mov	r0, r6
  423b84:	eb138674 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  423b88:	e3500000 	cmp	r0, #0	; 0x0
  423b8c:	0afffe13 	beq	4233e0 <_ZN11CHudManager6updateEd+0x90>
  423b90:	e5943098 	ldr	r3, [r4, #152]
  423b94:	e1a00003 	mov	r0, r3
  423b98:	e5933000 	ldr	r3, [r3]
  423b9c:	e1a0e00f 	mov	lr, pc
  423ba0:	e593f018 	ldr	pc, [r3, #24]
  423ba4:	e3500000 	cmp	r0, #0	; 0x0
  423ba8:	0afffe0c 	beq	4233e0 <_ZN11CHudManager6updateEd+0x90>
  423bac:	ebfd45e2 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  423bb0:	ebfd45e8 	bl	375358 <_ZN3glf3App11GetInputMgrEv>
  423bb4:	e3a01000 	mov	r1, #0	; 0x0
  423bb8:	eb139055 	bl	907d14 <_ZN3glf12InputManager10GetGamepadEj>
  423bbc:	e3a01000 	mov	r1, #0	; 0x0
  423bc0:	e3a020d8 	mov	r2, #216	; 0xd8
  423bc4:	e3a03003 	mov	r3, #3	; 0x3
  423bc8:	e594c098 	ldr	ip, [r4, #152]
  423bcc:	eddc7a16 	flds	s15, [ip, #88]
  423bd0:	edcd7a00 	fsts	s15, [sp]
  423bd4:	eddc7a17 	flds	s15, [ip, #92]
  423bd8:	e3a0c001 	mov	ip, #1	; 0x1
  423bdc:	edcd7a01 	fsts	s15, [sp, #4]
  423be0:	e58dc008 	str	ip, [sp, #8]
  423be4:	eb138b0f 	bl	906828 <_ZN3glf7Gamepad15RaiseTouchEventEiNS_14InputEventTypeEjffb>
  423be8:	eafffdfc 	b	4233e0 <_ZN11CHudManager6updateEd+0x90>
  423bec:	00000000 	.word	0x00000000
  423bf0:	00a6213c 	.word	0x00a6213c
  423bf4:	00003c28 	.word	0x00003c28
  423bf8:	000035d8 	.word	0x000035d8
  423bfc:	000047e0 	.word	0x000047e0
  423c00:	00000920 	.word	0x00000920
  423c04:	00000654 	.word	0x00000654
  423c08:	e59010ac 	ldr	r1, [r0, #172]
  423c0c:	e5c12010 	strb	r2, [r1, #16]
  423c10:	edd37a00 	flds	s15, [r3]
  423c14:	eef87ae7 	fsitos	s15, s15
  423c18:	e5902038 	ldr	r2, [r0, #56]
  423c1c:	ed927a17 	flds	s14, [r2, #92]
  423c20:	ee777a67 	fsubs	s15, s14, s15
  423c24:	edc27a17 	fsts	s15, [r2, #92]
  423c28:	edd37a00 	flds	s15, [r3]
  423c2c:	eef87ae7 	fsitos	s15, s15
  423c30:	e5902038 	ldr	r2, [r0, #56]
  423c34:	ed927a19 	flds	s14, [r2, #100]
  423c38:	ee777a67 	fsubs	s15, s14, s15
  423c3c:	edc27a19 	fsts	s15, [r2, #100]
  423c40:	edd37a00 	flds	s15, [r3]
  423c44:	eef87ae7 	fsitos	s15, s15
  423c48:	e590209c 	ldr	r2, [r0, #156]
  423c4c:	ed927a17 	flds	s14, [r2, #92]
  423c50:	ee777a67 	fsubs	s15, s14, s15
  423c54:	edc27a17 	fsts	s15, [r2, #92]
  423c58:	edd37a00 	flds	s15, [r3]
  423c5c:	eef87ae7 	fsitos	s15, s15
  423c60:	e590209c 	ldr	r2, [r0, #156]
  423c64:	ed927a19 	flds	s14, [r2, #100]
  423c68:	ee777a67 	fsubs	s15, s14, s15
  423c6c:	edc27a19 	fsts	s15, [r2, #100]
  423c70:	edd37a00 	flds	s15, [r3]
  423c74:	eef87ae7 	fsitos	s15, s15
  423c78:	e5902064 	ldr	r2, [r0, #100]
  423c7c:	ed927a17 	flds	s14, [r2, #92]
  423c80:	ee777a67 	fsubs	s15, s14, s15
  423c84:	edc27a17 	fsts	s15, [r2, #92]
  423c88:	edd37a00 	flds	s15, [r3]
  423c8c:	eef87ae7 	fsitos	s15, s15
  423c90:	e5902064 	ldr	r2, [r0, #100]
  423c94:	ed927a19 	flds	s14, [r2, #100]
  423c98:	ee777a67 	fsubs	s15, s14, s15
  423c9c:	edc27a19 	fsts	s15, [r2, #100]
  423ca0:	edd37a00 	flds	s15, [r3]
  423ca4:	eef87ae7 	fsitos	s15, s15
  423ca8:	e5902088 	ldr	r2, [r0, #136]
  423cac:	ed927a17 	flds	s14, [r2, #92]
  423cb0:	ee777a67 	fsubs	s15, s14, s15
  423cb4:	edc27a17 	fsts	s15, [r2, #92]
  423cb8:	edd37a00 	flds	s15, [r3]
  423cbc:	eef87ae7 	fsitos	s15, s15
  423cc0:	e5902088 	ldr	r2, [r0, #136]
  423cc4:	ed927a19 	flds	s14, [r2, #100]
  423cc8:	ee777a67 	fsubs	s15, s14, s15
  423ccc:	edc27a19 	fsts	s15, [r2, #100]
  423cd0:	edd37a00 	flds	s15, [r3]
  423cd4:	eef87ae7 	fsitos	s15, s15
  423cd8:	e5902058 	ldr	r2, [r0, #88]
  423cdc:	ed927a17 	flds	s14, [r2, #92]
  423ce0:	ee777a67 	fsubs	s15, s14, s15
  423ce4:	edc27a17 	fsts	s15, [r2, #92]
  423ce8:	edd37a00 	flds	s15, [r3]
  423cec:	eef87ae7 	fsitos	s15, s15
  423cf0:	e5902058 	ldr	r2, [r0, #88]
  423cf4:	ed927a19 	flds	s14, [r2, #100]
  423cf8:	ee777a67 	fsubs	s15, s14, s15
  423cfc:	edc27a19 	fsts	s15, [r2, #100]
  423d00:	edd37a00 	flds	s15, [r3]
  423d04:	eef87ae7 	fsitos	s15, s15
  423d08:	e5902064 	ldr	r2, [r0, #100]
  423d0c:	ed927a17 	flds	s14, [r2, #92]
  423d10:	ee777a67 	fsubs	s15, s14, s15
  423d14:	edc27a17 	fsts	s15, [r2, #92]
  423d18:	edd37a00 	flds	s15, [r3]
  423d1c:	eef87ae7 	fsitos	s15, s15
  423d20:	e5902064 	ldr	r2, [r0, #100]
  423d24:	ed927a19 	flds	s14, [r2, #100]
  423d28:	ee777a67 	fsubs	s15, s14, s15
  423d2c:	edc27a19 	fsts	s15, [r2, #100]
  423d30:	edd37a00 	flds	s15, [r3]
  423d34:	eef87ae7 	fsitos	s15, s15
  423d38:	e5902084 	ldr	r2, [r0, #132]
  423d3c:	ed927a17 	flds	s14, [r2, #92]
  423d40:	ee777a67 	fsubs	s15, s14, s15
  423d44:	edc27a17 	fsts	s15, [r2, #92]
  423d48:	edd37a00 	flds	s15, [r3]
  423d4c:	eef87ae7 	fsitos	s15, s15
  423d50:	e5902084 	ldr	r2, [r0, #132]
  423d54:	ed927a19 	flds	s14, [r2, #100]
  423d58:	ee777a67 	fsubs	s15, s14, s15
  423d5c:	edc27a19 	fsts	s15, [r2, #100]
  423d60:	edd37a00 	flds	s15, [r3]
  423d64:	eef87ae7 	fsitos	s15, s15
  423d68:	e5902098 	ldr	r2, [r0, #152]
  423d6c:	ed927a17 	flds	s14, [r2, #92]
  423d70:	ee777a67 	fsubs	s15, s14, s15
  423d74:	edc27a17 	fsts	s15, [r2, #92]
  423d78:	edd37a00 	flds	s15, [r3]
  423d7c:	eef87ae7 	fsitos	s15, s15
  423d80:	e5902098 	ldr	r2, [r0, #152]
  423d84:	ed927a19 	flds	s14, [r2, #100]
  423d88:	ee777a67 	fsubs	s15, s14, s15
  423d8c:	edc27a19 	fsts	s15, [r2, #100]
  423d90:	edd37a00 	flds	s15, [r3]
  423d94:	eef87ae7 	fsitos	s15, s15
  423d98:	e5902060 	ldr	r2, [r0, #96]
  423d9c:	ed927a17 	flds	s14, [r2, #92]
  423da0:	ee777a67 	fsubs	s15, s14, s15
  423da4:	edc27a17 	fsts	s15, [r2, #92]
  423da8:	edd37a00 	flds	s15, [r3]
  423dac:	eef87ae7 	fsitos	s15, s15
  423db0:	e5902060 	ldr	r2, [r0, #96]
  423db4:	ed927a19 	flds	s14, [r2, #100]
  423db8:	ee777a67 	fsubs	s15, s14, s15
  423dbc:	edc27a19 	fsts	s15, [r2, #100]
  423dc0:	edd37a00 	flds	s15, [r3]
  423dc4:	eef87ae7 	fsitos	s15, s15
  423dc8:	e590203c 	ldr	r2, [r0, #60]
  423dcc:	ed927a17 	flds	s14, [r2, #92]
  423dd0:	ee777a67 	fsubs	s15, s14, s15
  423dd4:	edc27a17 	fsts	s15, [r2, #92]
  423dd8:	edd37a00 	flds	s15, [r3]
  423ddc:	eef87ae7 	fsitos	s15, s15
  423de0:	e590203c 	ldr	r2, [r0, #60]
  423de4:	ed927a19 	flds	s14, [r2, #100]
  423de8:	ee777a67 	fsubs	s15, s14, s15
  423dec:	edc27a19 	fsts	s15, [r2, #100]
  423df0:	edd37a00 	flds	s15, [r3]
  423df4:	eef87ae7 	fsitos	s15, s15
  423df8:	e5902068 	ldr	r2, [r0, #104]
  423dfc:	ed927a17 	flds	s14, [r2, #92]
  423e00:	ee777a67 	fsubs	s15, s14, s15
  423e04:	edc27a17 	fsts	s15, [r2, #92]
  423e08:	edd37a00 	flds	s15, [r3]
  423e0c:	eef87ae7 	fsitos	s15, s15
  423e10:	e5902068 	ldr	r2, [r0, #104]
  423e14:	ed927a19 	flds	s14, [r2, #100]
  423e18:	ee777a67 	fsubs	s15, s14, s15
  423e1c:	edc27a19 	fsts	s15, [r2, #100]
  423e20:	edd37a00 	flds	s15, [r3]
  423e24:	eef87ae7 	fsitos	s15, s15
  423e28:	e590206c 	ldr	r2, [r0, #108]
  423e2c:	ed927a17 	flds	s14, [r2, #92]
  423e30:	ee777a67 	fsubs	s15, s14, s15
  423e34:	edc27a17 	fsts	s15, [r2, #92]
  423e38:	edd37a00 	flds	s15, [r3]
  423e3c:	eef87ae7 	fsitos	s15, s15
  423e40:	e590206c 	ldr	r2, [r0, #108]
  423e44:	ed927a19 	flds	s14, [r2, #100]
  423e48:	ee777a67 	fsubs	s15, s14, s15
  423e4c:	edc27a19 	fsts	s15, [r2, #100]
  423e50:	edd37a00 	flds	s15, [r3]
  423e54:	eef87ae7 	fsitos	s15, s15
  423e58:	e5902070 	ldr	r2, [r0, #112]
  423e5c:	ed927a17 	flds	s14, [r2, #92]
  423e60:	ee777a67 	fsubs	s15, s14, s15
  423e64:	edc27a17 	fsts	s15, [r2, #92]
  423e68:	edd37a00 	flds	s15, [r3]
  423e6c:	eef87ae7 	fsitos	s15, s15
  423e70:	e5902070 	ldr	r2, [r0, #112]
  423e74:	ed927a19 	flds	s14, [r2, #100]
  423e78:	ee777a67 	fsubs	s15, s14, s15
  423e7c:	edc27a19 	fsts	s15, [r2, #100]
  423e80:	edd37a00 	flds	s15, [r3]
  423e84:	eef87ae7 	fsitos	s15, s15
  423e88:	e5902048 	ldr	r2, [r0, #72]
  423e8c:	ed927a17 	flds	s14, [r2, #92]
  423e90:	ee777a67 	fsubs	s15, s14, s15
  423e94:	edc27a17 	fsts	s15, [r2, #92]
  423e98:	edd37a00 	flds	s15, [r3]
  423e9c:	eef87ae7 	fsitos	s15, s15
  423ea0:	e5902048 	ldr	r2, [r0, #72]
  423ea4:	ed927a19 	flds	s14, [r2, #100]
  423ea8:	ee777a67 	fsubs	s15, s14, s15
  423eac:	edc27a19 	fsts	s15, [r2, #100]
  423eb0:	edd37a00 	flds	s15, [r3]
  423eb4:	eef87ae7 	fsitos	s15, s15
  423eb8:	e590204c 	ldr	r2, [r0, #76]
  423ebc:	ed927a17 	flds	s14, [r2, #92]
  423ec0:	ee777a67 	fsubs	s15, s14, s15
  423ec4:	edc27a17 	fsts	s15, [r2, #92]
  423ec8:	edd37a00 	flds	s15, [r3]
  423ecc:	eef87ae7 	fsitos	s15, s15
  423ed0:	e590204c 	ldr	r2, [r0, #76]
  423ed4:	ed927a19 	flds	s14, [r2, #100]
  423ed8:	ee777a67 	fsubs	s15, s14, s15
  423edc:	edc27a19 	fsts	s15, [r2, #100]
  423ee0:	edd37a00 	flds	s15, [r3]
  423ee4:	eef87ae7 	fsitos	s15, s15
  423ee8:	e5902050 	ldr	r2, [r0, #80]
  423eec:	ed927a17 	flds	s14, [r2, #92]
  423ef0:	ee777a67 	fsubs	s15, s14, s15
  423ef4:	edc27a17 	fsts	s15, [r2, #92]
  423ef8:	edd37a00 	flds	s15, [r3]
  423efc:	eef87ae7 	fsitos	s15, s15
  423f00:	e5902050 	ldr	r2, [r0, #80]
  423f04:	ed927a19 	flds	s14, [r2, #100]
  423f08:	ee777a67 	fsubs	s15, s14, s15
  423f0c:	edc27a19 	fsts	s15, [r2, #100]
  423f10:	edd37a00 	flds	s15, [r3]
  423f14:	eef87ae7 	fsitos	s15, s15
  423f18:	e5902054 	ldr	r2, [r0, #84]
  423f1c:	ed927a17 	flds	s14, [r2, #92]
  423f20:	ee777a67 	fsubs	s15, s14, s15
  423f24:	edc27a17 	fsts	s15, [r2, #92]
  423f28:	edd37a00 	flds	s15, [r3]
  423f2c:	eef87ae7 	fsitos	s15, s15
  423f30:	e5902054 	ldr	r2, [r0, #84]
  423f34:	ed927a19 	flds	s14, [r2, #100]
  423f38:	ee777a67 	fsubs	s15, s14, s15
  423f3c:	edc27a19 	fsts	s15, [r2, #100]
  423f40:	edd37a00 	flds	s15, [r3]
  423f44:	eef87ae7 	fsitos	s15, s15
  423f48:	e5902040 	ldr	r2, [r0, #64]
  423f4c:	ed927a17 	flds	s14, [r2, #92]
  423f50:	ee777a67 	fsubs	s15, s14, s15
  423f54:	edc27a17 	fsts	s15, [r2, #92]
  423f58:	edd37a00 	flds	s15, [r3]
  423f5c:	eef87ae7 	fsitos	s15, s15
  423f60:	e5902040 	ldr	r2, [r0, #64]
  423f64:	ed927a19 	flds	s14, [r2, #100]
  423f68:	ee777a67 	fsubs	s15, s14, s15
  423f6c:	edc27a19 	fsts	s15, [r2, #100]
  423f70:	edd37a00 	flds	s15, [r3]
  423f74:	eef87ae7 	fsitos	s15, s15
  423f78:	e5902044 	ldr	r2, [r0, #68]
  423f7c:	ed927a17 	flds	s14, [r2, #92]
  423f80:	ee777a67 	fsubs	s15, s14, s15
  423f84:	edc27a17 	fsts	s15, [r2, #92]
  423f88:	edd37a00 	flds	s15, [r3]
  423f8c:	eef87ae7 	fsitos	s15, s15
  423f90:	e5902044 	ldr	r2, [r0, #68]
  423f94:	ed927a19 	flds	s14, [r2, #100]
  423f98:	ee777a67 	fsubs	s15, s14, s15
  423f9c:	edc27a19 	fsts	s15, [r2, #100]
  423fa0:	edd37a00 	flds	s15, [r3]
  423fa4:	eef87ae7 	fsitos	s15, s15
  423fa8:	e5902074 	ldr	r2, [r0, #116]
  423fac:	ed927a17 	flds	s14, [r2, #92]
  423fb0:	ee777a67 	fsubs	s15, s14, s15
  423fb4:	edc27a17 	fsts	s15, [r2, #92]
  423fb8:	edd37a00 	flds	s15, [r3]
  423fbc:	eef87ae7 	fsitos	s15, s15
  423fc0:	e5902074 	ldr	r2, [r0, #116]
  423fc4:	ed927a19 	flds	s14, [r2, #100]
  423fc8:	ee777a67 	fsubs	s15, s14, s15
  423fcc:	edc27a19 	fsts	s15, [r2, #100]
  423fd0:	edd37a00 	flds	s15, [r3]
  423fd4:	eef87ae7 	fsitos	s15, s15
  423fd8:	e5902078 	ldr	r2, [r0, #120]
  423fdc:	ed927a17 	flds	s14, [r2, #92]
  423fe0:	ee777a67 	fsubs	s15, s14, s15
  423fe4:	edc27a17 	fsts	s15, [r2, #92]
  423fe8:	edd37a00 	flds	s15, [r3]
  423fec:	eef87ae7 	fsitos	s15, s15
  423ff0:	e5902078 	ldr	r2, [r0, #120]
  423ff4:	ed927a19 	flds	s14, [r2, #100]
  423ff8:	ee777a67 	fsubs	s15, s14, s15
  423ffc:	edc27a19 	fsts	s15, [r2, #100]
  424000:	edd37a00 	flds	s15, [r3]
  424004:	eef87ae7 	fsitos	s15, s15
  424008:	e590207c 	ldr	r2, [r0, #124]
  42400c:	ed927a17 	flds	s14, [r2, #92]
  424010:	ee777a67 	fsubs	s15, s14, s15
  424014:	edc27a17 	fsts	s15, [r2, #92]
  424018:	edd37a00 	flds	s15, [r3]
  42401c:	eef87ae7 	fsitos	s15, s15
  424020:	e590207c 	ldr	r2, [r0, #124]
  424024:	ed927a19 	flds	s14, [r2, #100]
  424028:	ee777a67 	fsubs	s15, s14, s15
  42402c:	edc27a19 	fsts	s15, [r2, #100]
  424030:	edd37a00 	flds	s15, [r3]
  424034:	eef87ae7 	fsitos	s15, s15
  424038:	e5902080 	ldr	r2, [r0, #128]
  42403c:	ed927a17 	flds	s14, [r2, #92]
  424040:	ee777a67 	fsubs	s15, s14, s15
  424044:	edc27a17 	fsts	s15, [r2, #92]
  424048:	edd37a00 	flds	s15, [r3]
  42404c:	eef87ae7 	fsitos	s15, s15
  424050:	e5902080 	ldr	r2, [r0, #128]
  424054:	ed927a19 	flds	s14, [r2, #100]
  424058:	ee777a67 	fsubs	s15, s14, s15
  42405c:	edc27a19 	fsts	s15, [r2, #100]
  424060:	edd37a00 	flds	s15, [r3]
  424064:	eef87ae7 	fsitos	s15, s15
  424068:	e59020b8 	ldr	r2, [r0, #184]
  42406c:	ed927a17 	flds	s14, [r2, #92]
  424070:	ee777a67 	fsubs	s15, s14, s15
  424074:	edc27a17 	fsts	s15, [r2, #92]
  424078:	edd37a00 	flds	s15, [r3]
  42407c:	eef87ae7 	fsitos	s15, s15
  424080:	e59020b8 	ldr	r2, [r0, #184]
  424084:	ed927a19 	flds	s14, [r2, #100]
  424088:	ee777a67 	fsubs	s15, s14, s15
  42408c:	edc27a19 	fsts	s15, [r2, #100]
  424090:	edd37a00 	flds	s15, [r3]
  424094:	eef87ae7 	fsitos	s15, s15
  424098:	e59020b4 	ldr	r2, [r0, #180]
  42409c:	ed927a17 	flds	s14, [r2, #92]
  4240a0:	ee777a67 	fsubs	s15, s14, s15
  4240a4:	edc27a17 	fsts	s15, [r2, #92]
  4240a8:	edd37a00 	flds	s15, [r3]
  4240ac:	eef87ae7 	fsitos	s15, s15
  4240b0:	e59030b4 	ldr	r3, [r0, #180]
  4240b4:	ed937a19 	flds	s14, [r3, #100]
  4240b8:	ee777a67 	fsubs	s15, s14, s15
  4240bc:	edc37a19 	fsts	s15, [r3, #100]
  4240c0:	eafffcb7 	b	4233a4 <_ZN11CHudManager6updateEd+0x54>
  4240c4:	e3a01000 	mov	r1, #0	; 0x0
  4240c8:	e1a00005 	mov	r0, r5
  4240cc:	e1a02001 	mov	r2, r1
  4240d0:	eb003ad8 	bl	432c38 <_ZN10HudElement5blinkEbb>
  4240d4:	e5953000 	ldr	r3, [r5]
  4240d8:	e1a0100a 	mov	r1, sl
  4240dc:	e1a00005 	mov	r0, r5
  4240e0:	e1a0e00f 	mov	lr, pc
  4240e4:	e593f030 	ldr	pc, [r3, #48]
  4240e8:	e28d1f8a 	add	r1, sp, #552	; 0x228
  4240ec:	e0813109 	add	r3, r1, r9, lsl #2
  4240f0:	e2899001 	add	r9, r9, #1	; 0x1
  4240f4:	e503a118 	str	sl, [r3, #-280]
  4240f8:	eafffe16 	b	423958 <_ZN11CHudManager6updateEd+0x608>
  4240fc:	e1a00007 	mov	r0, r7
  424100:	e1a01005 	mov	r1, r5
  424104:	eb00bf74 	bl	453edc <_ZSt16__insertion_sortIPlEvT_S1_>
  424108:	e28d5010 	add	r5, sp, #16	; 0x10
  42410c:	e1a00006 	mov	r0, r6
  424110:	e1a01005 	mov	r1, r5
  424114:	e3a02040 	mov	r2, #64	; 0x40
  424118:	eb04334a 	bl	530e48 <_ZNK15TouchScreenBase14getTouchIDListEPlj>
  42411c:	e594310c 	ldr	r3, [r4, #268]
  424120:	e3530000 	cmp	r3, #0	; 0x0
  424124:	0afffe51 	beq	423a70 <_ZN11CHudManager6updateEd+0x720>
  424128:	e1500009 	cmp	r0, r9
  42412c:	9afffe44 	bls	423a44 <_ZN11CHudManager6updateEd+0x6f4>
  424130:	e3500000 	cmp	r0, #0	; 0x0
  424134:	0afffe4d 	beq	423a70 <_ZN11CHudManager6updateEd+0x720>
  424138:	e3590000 	cmp	r9, #0	; 0x0
  42413c:	059d1010 	ldreq	r1, [sp, #16]
  424140:	0a000039 	beq	42422c <_ZN11CHudManager6updateEd+0xedc>
  424144:	e59d2110 	ldr	r2, [sp, #272]
  424148:	e59d1010 	ldr	r1, [sp, #16]
  42414c:	e1510002 	cmp	r1, r2
  424150:	028dce11 	addeq	ip, sp, #272	; 0x110
  424154:	03a02000 	moveq	r2, #0	; 0x0
  424158:	0a000006 	beq	424178 <_ZN11CHudManager6updateEd+0xe28>
  42415c:	ea000032 	b	42422c <_ZN11CHudManager6updateEd+0xedc>
  424160:	e1520009 	cmp	r2, r9
  424164:	0a00002d 	beq	424220 <_ZN11CHudManager6updateEd+0xed0>
  424168:	e5b51004 	ldr	r1, [r5, #4]!
  42416c:	e5bc6004 	ldr	r6, [ip, #4]!
  424170:	e1510006 	cmp	r1, r6
  424174:	1a00002c 	bne	42422c <_ZN11CHudManager6updateEd+0xedc>
  424178:	e2822001 	add	r2, r2, #1	; 0x1
  42417c:	e1520000 	cmp	r2, r0
  424180:	1afffff6 	bne	424160 <_ZN11CHudManager6updateEd+0xe10>
  424184:	eafffe39 	b	423a70 <_ZN11CHudManager6updateEd+0x720>
  424188:	e28d7e11 	add	r7, sp, #272	; 0x110
  42418c:	e0875109 	add	r5, r7, r9, lsl #2
  424190:	e1550007 	cmp	r5, r7
  424194:	0affffdb 	beq	424108 <_ZN11CHudManager6updateEd+0xdb8>
  424198:	e0678005 	rsb	r8, r7, r5
  42419c:	e1a00007 	mov	r0, r7
  4241a0:	e1a01005 	mov	r1, r5
  4241a4:	e1a02148 	asr	r2, r8, #2
  4241a8:	e16f2f12 	clz	r2, r2
  4241ac:	e262201f 	rsb	r2, r2, #31	; 0x1f
  4241b0:	e1a02082 	lsl	r2, r2, #1
  4241b4:	eb00bb9e 	bl	453034 <_ZSt16__introsort_loopIPliEvT_S1_T0_>
  4241b8:	e3580043 	cmp	r8, #67	; 0x43
  4241bc:	daffffce 	ble	4240fc <_ZN11CHudManager6updateEd+0xdac>
  4241c0:	e2878040 	add	r8, r7, #64	; 0x40
  4241c4:	e1a00007 	mov	r0, r7
  4241c8:	e1a01008 	mov	r1, r8
  4241cc:	eb00bf42 	bl	453edc <_ZSt16__insertion_sortIPlEvT_S1_>
  4241d0:	e1550008 	cmp	r5, r8
  4241d4:	0affffcb 	beq	424108 <_ZN11CHudManager6updateEd+0xdb8>
  4241d8:	e2877038 	add	r7, r7, #56	; 0x38
  4241dc:	e1a01008 	mov	r1, r8
  4241e0:	e5b73004 	ldr	r3, [r7, #4]!
  4241e4:	e498c004 	ldr	ip, [r8], #4
  4241e8:	e15c0003 	cmp	ip, r3
  4241ec:	aa000007 	bge	424210 <_ZN11CHudManager6updateEd+0xec0>
  4241f0:	e1a00001 	mov	r0, r1
  4241f4:	e1a02007 	mov	r2, r7
  4241f8:	e5803000 	str	r3, [r0]
  4241fc:	e1a01002 	mov	r1, r2
  424200:	e5323004 	ldr	r3, [r2, #-4]!
  424204:	e1a00001 	mov	r0, r1
  424208:	e15c0003 	cmp	ip, r3
  42420c:	bafffff9 	blt	4241f8 <_ZN11CHudManager6updateEd+0xea8>
  424210:	e1550008 	cmp	r5, r8
  424214:	e581c000 	str	ip, [r1]
  424218:	1affffef 	bne	4241dc <_ZN11CHudManager6updateEd+0xe8c>
  42421c:	eaffffb9 	b	424108 <_ZN11CHudManager6updateEd+0xdb8>
  424220:	e28d1f8a 	add	r1, sp, #552	; 0x228
  424224:	e0812102 	add	r2, r1, r2, lsl #2
  424228:	e5121218 	ldr	r1, [r2, #-536]
  42422c:	e1a00003 	mov	r0, r3
  424230:	e5933000 	ldr	r3, [r3]
  424234:	e1a0e00f 	mov	lr, pc
  424238:	e593f000 	ldr	pc, [r3]
  42423c:	eafffe0b 	b	423a70 <_ZN11CHudManager6updateEd+0x720>
