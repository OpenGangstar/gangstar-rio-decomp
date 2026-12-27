/* _ZN18WantedLevelManager6updateEd
 * WantedLevelManager::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7369
 * Address: 0x004512f8  Size: 0x23c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 7369
 * Status: analysis listing
 */

004512f8 <_ZN18WantedLevelManager6updateEd>:
  4512f8:	e92d4070 	push	{r4, r5, r6, lr}
  4512fc:	ed2d8b02 	vstmdb	sp!, {d8}
  451300:	ec432b18 	vmov	d8, r2, r3
  451304:	e5d0306b 	ldrb	r3, [r0, #107]
  451308:	e59f5210 	ldr	r5, [pc, #528]	; 451520 <_ZN18WantedLevelManager6updateEd+0x228>
  45130c:	e24dd010 	sub	sp, sp, #16	; 0x10
  451310:	e3530000 	cmp	r3, #0	; 0x0
  451314:	e1a04000 	mov	r4, r0
  451318:	e08f5005 	add	r5, pc, r5
  45131c:	1a00000d 	bne	451358 <_ZN18WantedLevelManager6updateEd+0x60>
  451320:	e5903004 	ldr	r3, [r0, #4]
  451324:	e3530000 	cmp	r3, #0	; 0x0
  451328:	da000035 	ble	451404 <_ZN18WantedLevelManager6updateEd+0x10c>
  45132c:	e5d02069 	ldrb	r2, [r0, #105]
  451330:	e3520000 	cmp	r2, #0	; 0x0
  451334:	1a000035 	bne	451410 <_ZN18WantedLevelManager6updateEd+0x118>
  451338:	e590201c 	ldr	r2, [r0, #28]
  45133c:	e3520000 	cmp	r2, #0	; 0x0
  451340:	1a00004e 	bne	451480 <_ZN18WantedLevelManager6updateEd+0x188>
  451344:	ed9f7b73 	vldr	d7, [pc, #460]	; 451518 <_ZN18WantedLevelManager6updateEd+0x220>
  451348:	e3a02001 	mov	r2, #1	; 0x1
  45134c:	e5c02069 	strb	r2, [r0, #105]
  451350:	ed807b18 	vstr	d7, [r0, #96]
  451354:	ea00001d 	b	4513d0 <_ZN18WantedLevelManager6updateEd+0xd8>
  451358:	ebfce5e6 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  45135c:	eef77a00 	fconsts	s15, #112
  451360:	e59f21bc 	ldr	r2, [pc, #444]	; 451524 <_ZN18WantedLevelManager6updateEd+0x22c>
  451364:	e3a03000 	mov	r3, #0	; 0x0
  451368:	e7952002 	ldr	r2, [r5, r2]
  45136c:	e59010f0 	ldr	r1, [r0, #240]
  451370:	edc17a1d 	fsts	s15, [r1, #116]
  451374:	ed9f7b67 	vldr	d7, [pc, #412]	; 451518 <_ZN18WantedLevelManager6updateEd+0x220>
  451378:	e28d0004 	add	r0, sp, #4	; 0x4
  45137c:	e5c4306b 	strb	r3, [r4, #107]
  451380:	e5c43069 	strb	r3, [r4, #105]
  451384:	ed847b16 	vstr	d7, [r4, #88]
  451388:	e5923000 	ldr	r3, [r2]
  45138c:	e1a01003 	mov	r1, r3
  451390:	e5933000 	ldr	r3, [r3]
  451394:	e1a0e00f 	mov	lr, pc
  451398:	e593f06c 	ldr	pc, [r3, #108]
  45139c:	e59f3184 	ldr	r3, [pc, #388]	; 451528 <_ZN18WantedLevelManager6updateEd+0x230>
  4513a0:	eddd7a01 	flds	s15, [sp, #4]
  4513a4:	e3a01001 	mov	r1, #1	; 0x1
  4513a8:	e7952003 	ldr	r2, [r5, r3]
  4513ac:	e59f3178 	ldr	r3, [pc, #376]	; 45152c <_ZN18WantedLevelManager6updateEd+0x234>
  4513b0:	e5c21000 	strb	r1, [r2]
  4513b4:	e7953003 	ldr	r3, [r5, r3]
  4513b8:	edc37a00 	fsts	s15, [r3]
  4513bc:	eddd7a02 	flds	s15, [sp, #8]
  4513c0:	edc37a01 	fsts	s15, [r3, #4]
  4513c4:	eddd7a03 	flds	s15, [sp, #12]
  4513c8:	edc37a02 	fsts	s15, [r3, #8]
  4513cc:	e5943004 	ldr	r3, [r4, #4]
  4513d0:	e3530000 	cmp	r3, #0	; 0x0
  4513d4:	cd947a08 	fldsgt	s14, [r4, #32]
  4513d8:	cd946a09 	fldsgt	s12, [r4, #36]
  4513dc:	d3a03000 	movle	r3, #0	; 0x0
  4513e0:	ceb87bc7 	fsitodgt	d7, s14
  4513e4:	d5843020 	strle	r3, [r4, #32]
  4513e8:	ceb76ac6 	fcvtdsgt	d6, s12
  4513ec:	ce067b08 	fmacdgt	d7, d6, d8
  4513f0:	cebd7bc7 	ftosizdgt	s14, d7
  4513f4:	cd847a08 	fstsgt	s14, [r4, #32]
  4513f8:	e28dd010 	add	sp, sp, #16	; 0x10
  4513fc:	ecbd8b02 	vldmia	sp!, {d8}
  451400:	e8bd8070 	pop	{r4, r5, r6, pc}
  451404:	e5d02069 	ldrb	r2, [r0, #105]
  451408:	e3520000 	cmp	r2, #0	; 0x0
  45140c:	0a00001b 	beq	451480 <_ZN18WantedLevelManager6updateEd+0x188>
  451410:	e1a00004 	mov	r0, r4
  451414:	eb000206 	bl	451c34 <_ZNK18WantedLevelManager23getEffectiveWantedLevelEv>
  451418:	edd47a1d 	flds	s15, [r4, #116]
  45141c:	eef87ae7 	fsitos	s15, s15
  451420:	ee070a10 	fmsr	s14, r0
  451424:	eeb47ae7 	fcmpes	s14, s15
  451428:	eef1fa10 	fmstat
  45142c:	da000011 	ble	451478 <_ZN18WantedLevelManager6updateEd+0x180>
  451430:	e5943004 	ldr	r3, [r4, #4]
  451434:	ed946b18 	vldr	d6, [r4, #96]
  451438:	e0843183 	add	r3, r4, r3, lsl #3
  45143c:	ed937b0a 	vldr	d7, [r3, #40]
  451440:	eeb46bc7 	fcmped	d6, d7
  451444:	eef1fa10 	fmstat
  451448:	ba000020 	blt	4514d0 <_ZN18WantedLevelManager6updateEd+0x1d8>
  45144c:	e59f30d4 	ldr	r3, [pc, #212]	; 451528 <_ZN18WantedLevelManager6updateEd+0x230>
  451450:	e3a06000 	mov	r6, #0	; 0x0
  451454:	e59f20d4 	ldr	r2, [pc, #212]	; 451530 <_ZN18WantedLevelManager6updateEd+0x238>
  451458:	e3a01001 	mov	r1, #1	; 0x1
  45145c:	e584600c 	str	r6, [r4, #12]
  451460:	e7953003 	ldr	r3, [r5, r3]
  451464:	e5846004 	str	r6, [r4, #4]
  451468:	e7950002 	ldr	r0, [r5, r2]
  45146c:	e5c36000 	strb	r6, [r3]
  451470:	eb003bdf 	bl	4603f4 <_ZN18AchievementManager19recordBadgesEscapedEi>
  451474:	e5c46069 	strb	r6, [r4, #105]
  451478:	e5943004 	ldr	r3, [r4, #4]
  45147c:	eaffffd3 	b	4513d0 <_ZN18WantedLevelManager6updateEd+0xd8>
  451480:	ed947b16 	vldr	d7, [r4, #88]
  451484:	ed946b0a 	vldr	d6, [r4, #40]
  451488:	eeb47bc6 	fcmped	d7, d6
  45148c:	eef1fa10 	fmstat
  451490:	ba000009 	blt	4514bc <_ZN18WantedLevelManager6updateEd+0x1c4>
  451494:	e59f208c 	ldr	r2, [pc, #140]	; 451528 <_ZN18WantedLevelManager6updateEd+0x230>
  451498:	e3a03000 	mov	r3, #0	; 0x0
  45149c:	ed9f7b1d 	vldr	d7, [pc, #116]	; 451518 <_ZN18WantedLevelManager6updateEd+0x220>
  4514a0:	e5843004 	str	r3, [r4, #4]
  4514a4:	e7952002 	ldr	r2, [r5, r2]
  4514a8:	e584300c 	str	r3, [r4, #12]
  4514ac:	e5c23000 	strb	r3, [r2]
  4514b0:	ed847b16 	vstr	d7, [r4, #88]
  4514b4:	e5943004 	ldr	r3, [r4, #4]
  4514b8:	eaffffc4 	b	4513d0 <_ZN18WantedLevelManager6updateEd+0xd8>
  4514bc:	ed946a09 	flds	s12, [r4, #36]
  4514c0:	eeb76ac6 	fcvtds	d6, s12
  4514c4:	ee067b08 	fmacd	d7, d6, d8
  4514c8:	ed847b16 	vstr	d7, [r4, #88]
  4514cc:	eaffffbf 	b	4513d0 <_ZN18WantedLevelManager6updateEd+0xd8>
  4514d0:	ebfce588 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4514d4:	e5943004 	ldr	r3, [r4, #4]
  4514d8:	ed946b18 	vldr	d6, [r4, #96]
  4514dc:	e0843183 	add	r3, r4, r3, lsl #3
  4514e0:	ed937b0a 	vldr	d7, [r3, #40]
  4514e4:	ee867b07 	fdivd	d7, d6, d7
  4514e8:	e59030f0 	ldr	r3, [r0, #240]
  4514ec:	eeb76b00 	fconstd	d6, #112
  4514f0:	ee367b47 	fsubd	d7, d6, d7
  4514f4:	eef77bc7 	fcvtsd	s15, d7
  4514f8:	edc37a1d 	fsts	s15, [r3, #116]
  4514fc:	ed946a09 	flds	s12, [r4, #36]
  451500:	eeb76ac6 	fcvtds	d6, s12
  451504:	ed947b18 	vldr	d7, [r4, #96]
  451508:	e5943004 	ldr	r3, [r4, #4]
  45150c:	ee067b08 	fmacd	d7, d6, d8
  451510:	ed847b18 	vstr	d7, [r4, #96]
  451514:	eaffffad 	b	4513d0 <_ZN18WantedLevelManager6updateEd+0xd8>
  451518:	00000000 	.word	0x00000000
  45151c:	00000000 	.word	0x00000000
  451520:	00a3418c 	.word	0x00a3418c
  451524:	00003748 	.word	0x00003748
  451528:	00001d38 	.word	0x00001d38
  45152c:	00001f10 	.word	0x00001f10
  451530:	00001670 	.word	0x00001670
