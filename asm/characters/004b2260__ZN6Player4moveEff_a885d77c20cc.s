/* _ZN6Player4moveEff
 * Player::move(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19220
 * Address: 0x004b2260  Size: 0x424
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 19220
 * Status: analysis listing
 */

004b2260 <_ZN6Player4moveEff>:
  4b2260:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4b2264:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  4b2268:	e59f63f8 	ldr	r6, [pc, #1016]	; 4b2668 <_ZN6Player4moveEff+0x408>
  4b226c:	ee082a10 	fmsr	s16, r2
  4b2270:	e59f73f4 	ldr	r7, [pc, #1012]	; 4b266c <_ZN6Player4moveEff+0x40c>
  4b2274:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b2278:	e08f6006 	add	r6, pc, r6
  4b227c:	e3403001 	movt	r3, #1	; 0x1
  4b2280:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  4b2284:	e1a04000 	mov	r4, r0
  4b2288:	e7962007 	ldr	r2, [r6, r7]
  4b228c:	e1a05001 	mov	r5, r1
  4b2290:	e5922000 	ldr	r2, [r2]
  4b2294:	e7920003 	ldr	r0, [r2, r3]
  4b2298:	ebfe3133 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  4b229c:	e3500000 	cmp	r0, #0	; 0x0
  4b22a0:	0a000002 	beq	4b22b0 <_ZN6Player4moveEff+0x50>
  4b22a4:	e28dd06c 	add	sp, sp, #108	; 0x6c
  4b22a8:	ecbd8b06 	vldmia	sp!, {d8-d10}
  4b22ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4b22b0:	e5943000 	ldr	r3, [r4]
  4b22b4:	e1a00004 	mov	r0, r4
  4b22b8:	e1a0e00f 	mov	lr, pc
  4b22bc:	e593f184 	ldr	pc, [r3, #388]
  4b22c0:	e3500000 	cmp	r0, #0	; 0x0
  4b22c4:	1a000071 	bne	4b2490 <_ZN6Player4moveEff+0x230>
  4b22c8:	eeb58a40 	fcmpzs	s16
  4b22cc:	eef1fa10 	fmstat
  4b22d0:	1a000006 	bne	4b22f0 <_ZN6Player4moveEff+0x90>
  4b22d4:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b22d8:	e3e08001 	mvn	r8, #1	; 0x1
  4b22dc:	e3e09000 	mvn	r9, #0	; 0x0
  4b22e0:	e184a0d3 	ldrd	sl, [r4, r3]
  4b22e4:	e00a0008 	and	r0, sl, r8
  4b22e8:	e00b1009 	and	r1, fp, r9
  4b22ec:	e18400f3 	strd	r0, [r4, r3]
  4b22f0:	eef78a00 	fconsts	s17, #112
  4b22f4:	e5845ba0 	str	r5, [r4, #2976]
  4b22f8:	e1a00004 	mov	r0, r4
  4b22fc:	eeb48ae8 	fcmpes	s16, s17
  4b2300:	eef1fa10 	fmstat
  4b2304:	b3a03000 	movlt	r3, #0	; 0x0
  4b2308:	a3a03001 	movge	r3, #1	; 0x1
  4b230c:	e5c43ba4 	strb	r3, [r4, #2980]
  4b2310:	eb038691 	bl	593d5c <_ZNK9Character14hasDestinationEv>
  4b2314:	e3500000 	cmp	r0, #0	; 0x0
  4b2318:	05840ba8 	streq	r0, [r4, #2984]
  4b231c:	0a000050 	beq	4b2464 <_ZN6Player4moveEff+0x204>
  4b2320:	eeb58a40 	fcmpzs	s16
  4b2324:	ed9f9ace 	flds	s18, [pc, #824]
  4b2328:	eef1fa10 	fmstat
  4b232c:	0affffdc 	beq	4b22a4 <_ZN6Player4moveEff+0x44>
  4b2330:	e28da05c 	add	sl, sp, #92	; 0x5c
  4b2334:	e5943000 	ldr	r3, [r4]
  4b2338:	e1a0000a 	mov	r0, sl
  4b233c:	e1a01004 	mov	r1, r4
  4b2340:	e1a0e00f 	mov	lr, pc
  4b2344:	e593f06c 	ldr	pc, [r3, #108]
  4b2348:	e28d8050 	add	r8, sp, #80	; 0x50
  4b234c:	e2841e85 	add	r1, r4, #2128	; 0x850
  4b2350:	e1a0200a 	mov	r2, sl
  4b2354:	e281100c 	add	r1, r1, #12	; 0xc
  4b2358:	e1a00008 	mov	r0, r8
  4b235c:	ebfd0943 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4b2360:	e1a00008 	mov	r0, r8
  4b2364:	ebfd091b 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4b2368:	e28d9038 	add	r9, sp, #56	; 0x38
  4b236c:	e28da02c 	add	sl, sp, #44	; 0x2c
  4b2370:	e28d8004 	add	r8, sp, #4	; 0x4
  4b2374:	edd0aa02 	flds	s21, [r0, #8]
  4b2378:	ed90aa00 	flds	s20, [r0]
  4b237c:	edd09a01 	flds	s19, [r0, #4]
  4b2380:	eb013c87 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b2384:	e1a01000 	mov	r1, r0
  4b2388:	e1a00009 	mov	r0, r9
  4b238c:	eb013f71 	bl	502158 <_ZNK13CameraManager9getLookAtEv>
  4b2390:	eb013c83 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b2394:	eb013f4f 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  4b2398:	e1a01009 	mov	r1, r9
  4b239c:	e1a02000 	mov	r2, r0
  4b23a0:	e1a0000a 	mov	r0, sl
  4b23a4:	ebfd0931 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4b23a8:	e1a0000a 	mov	r0, sl
  4b23ac:	ebfd0909 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4b23b0:	e1a01005 	mov	r1, r5
  4b23b4:	e28d2020 	add	r2, sp, #32	; 0x20
  4b23b8:	e1a03000 	mov	r3, r0
  4b23bc:	e1a00008 	mov	r0, r8
  4b23c0:	edd37a00 	flds	s15, [r3]
  4b23c4:	edcd7a11 	fsts	s15, [sp, #68]
  4b23c8:	edd37a01 	flds	s15, [r3, #4]
  4b23cc:	edcd7a12 	fsts	s15, [sp, #72]
  4b23d0:	edd37a02 	flds	s15, [r3, #8]
  4b23d4:	ed8d9a09 	fsts	s18, [sp, #36]
  4b23d8:	edcd7a13 	fsts	s15, [sp, #76]
  4b23dc:	edcd8a0a 	fsts	s17, [sp, #40]
  4b23e0:	ed8d9a01 	fsts	s18, [sp, #4]
  4b23e4:	ed8d9a02 	fsts	s18, [sp, #8]
  4b23e8:	ed8d9a03 	fsts	s18, [sp, #12]
  4b23ec:	edcd8a04 	fsts	s17, [sp, #16]
  4b23f0:	ed8d9a08 	fsts	s18, [sp, #32]
  4b23f4:	ebffc41e 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4b23f8:	e1a01008 	mov	r1, r8
  4b23fc:	e28d2044 	add	r2, sp, #68	; 0x44
  4b2400:	e1a03000 	mov	r3, r0
  4b2404:	e28d0014 	add	r0, sp, #20	; 0x14
  4b2408:	edd37a00 	flds	s15, [r3]
  4b240c:	edcd7a01 	fsts	s15, [sp, #4]
  4b2410:	edd37a01 	flds	s15, [r3, #4]
  4b2414:	edcd7a02 	fsts	s15, [sp, #8]
  4b2418:	edd37a02 	flds	s15, [r3, #8]
  4b241c:	edcd7a03 	fsts	s15, [sp, #12]
  4b2420:	edd37a03 	flds	s15, [r3, #12]
  4b2424:	edcd7a04 	fsts	s15, [sp, #16]
  4b2428:	ebfb5ba6 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  4b242c:	eddd7a06 	flds	s15, [sp, #24]
  4b2430:	ee697aa7 	fmuls	s15, s19, s15
  4b2434:	eddd6a05 	flds	s13, [sp, #20]
  4b2438:	e59f3230 	ldr	r3, [pc, #560]	; 4b2670 <_ZN6Player4moveEff+0x410>
  4b243c:	e7963003 	ldr	r3, [r6, r3]
  4b2440:	ed937a00 	flds	s14, [r3]
  4b2444:	ee4a7a26 	fmacs	s15, s20, s13
  4b2448:	eddd6a07 	flds	s13, [sp, #28]
  4b244c:	ee4a7aa6 	fmacs	s15, s21, s13
  4b2450:	eeb47ae7 	fcmpes	s14, s15
  4b2454:	eef1fa10 	fmstat
  4b2458:	aa000011 	bge	4b24a4 <_ZN6Player4moveEff+0x244>
  4b245c:	e3a03000 	mov	r3, #0	; 0x0
  4b2460:	e5843ba8 	str	r3, [r4, #2984]
  4b2464:	e5943000 	ldr	r3, [r4]
  4b2468:	e1a00004 	mov	r0, r4
  4b246c:	e1a0e00f 	mov	lr, pc
  4b2470:	e593f098 	ldr	pc, [r3, #152]
  4b2474:	e3500000 	cmp	r0, #0	; 0x0
  4b2478:	1affff89 	bne	4b22a4 <_ZN6Player4moveEff+0x44>
  4b247c:	e1a00004 	mov	r0, r4
  4b2480:	e1a01005 	mov	r1, r5
  4b2484:	ee182a10 	fmrs	r2, s16
  4b2488:	eb03243e 	bl	57b588 <_ZN9Character4moveEff>
  4b248c:	eaffff84 	b	4b22a4 <_ZN6Player4moveEff+0x44>
  4b2490:	e3a01000 	mov	r1, #0	; 0x0
  4b2494:	e1a00004 	mov	r0, r4
  4b2498:	e1a02001 	mov	r2, r1
  4b249c:	eb032439 	bl	57b588 <_ZN9Character4moveEff>
  4b24a0:	eaffff7f 	b	4b22a4 <_ZN6Player4moveEff+0x44>
  4b24a4:	e7962007 	ldr	r2, [r6, r7]
  4b24a8:	e3073abc 	movw	r3, #31420	; 0x7abc
  4b24ac:	e3403001 	movt	r3, #1	; 0x1
  4b24b0:	e5922000 	ldr	r2, [r2]
  4b24b4:	e7923003 	ldr	r3, [r2, r3]
  4b24b8:	e593301c 	ldr	r3, [r3, #28]
  4b24bc:	e1a00003 	mov	r0, r3
  4b24c0:	e5933000 	ldr	r3, [r3]
  4b24c4:	e1a0e00f 	mov	lr, pc
  4b24c8:	e593f010 	ldr	pc, [r3, #16]
  4b24cc:	e5941ba8 	ldr	r1, [r4, #2984]
  4b24d0:	e3510000 	cmp	r1, #0	; 0x0
  4b24d4:	e1a07000 	mov	r7, r0
  4b24d8:	0a000041 	beq	4b25e4 <_ZN6Player4moveEff+0x384>
  4b24dc:	e59f3190 	ldr	r3, [pc, #400]	; 4b2674 <_ZN6Player4moveEff+0x414>
  4b24e0:	e7963003 	ldr	r3, [r6, r3]
  4b24e4:	e5d33000 	ldrb	r3, [r3]
  4b24e8:	e3530000 	cmp	r3, #0	; 0x0
  4b24ec:	1a000047 	bne	4b2610 <_ZN6Player4moveEff+0x3b0>
  4b24f0:	e59f3180 	ldr	r3, [pc, #384]	; 4b2678 <_ZN6Player4moveEff+0x418>
  4b24f4:	e7963003 	ldr	r3, [r6, r3]
  4b24f8:	e5933000 	ldr	r3, [r3]
  4b24fc:	e0811003 	add	r1, r1, r3
  4b2500:	e1570001 	cmp	r7, r1
  4b2504:	3affffd6 	bcc	4b2464 <_ZN6Player4moveEff+0x204>
  4b2508:	e5943670 	ldr	r3, [r4, #1648]
  4b250c:	e3130020 	tst	r3, #32	; 0x20
  4b2510:	1a000044 	bne	4b2628 <_ZN6Player4moveEff+0x3c8>
  4b2514:	e3130002 	tst	r3, #2	; 0x2
  4b2518:	0affffcf 	beq	4b245c <_ZN6Player4moveEff+0x1fc>
  4b251c:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b2520:	e3a06102 	mov	r6, #-2147483648	; 0x80000000
  4b2524:	e3a07000 	mov	r7, #0	; 0x0
  4b2528:	e18320d4 	ldrd	r2, [r3, r4]
  4b252c:	e0020006 	and	r0, r2, r6
  4b2530:	e0031007 	and	r1, r3, r7
  4b2534:	e3500102 	cmp	r0, #-2147483648	; 0x80000000
  4b2538:	0a000040 	beq	4b2640 <_ZN6Player4moveEff+0x3e0>
  4b253c:	e3a06000 	mov	r6, #0	; 0x0
  4b2540:	e3a07001 	mov	r7, #1	; 0x1
  4b2544:	e0020006 	and	r0, r2, r6
  4b2548:	e0031007 	and	r1, r3, r7
  4b254c:	e3500000 	cmp	r0, #0	; 0x0
  4b2550:	1a000001 	bne	4b255c <_ZN6Player4moveEff+0x2fc>
  4b2554:	e3510001 	cmp	r1, #1	; 0x1
  4b2558:	0a00003b 	beq	4b264c <_ZN6Player4moveEff+0x3ec>
  4b255c:	e3a01000 	mov	r1, #0	; 0x0
  4b2560:	e3a03001 	mov	r3, #1	; 0x1
  4b2564:	e594c000 	ldr	ip, [r4]
  4b2568:	e1a00004 	mov	r0, r4
  4b256c:	e1a02001 	mov	r2, r1
  4b2570:	e1a0e00f 	mov	lr, pc
  4b2574:	e59cf1e4 	ldr	pc, [ip, #484]
  4b2578:	e5943670 	ldr	r3, [r4, #1648]
  4b257c:	e3130002 	tst	r3, #2	; 0x2
  4b2580:	0affffb5 	beq	4b245c <_ZN6Player4moveEff+0x1fc>
  4b2584:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b2588:	e3a06102 	mov	r6, #-2147483648	; 0x80000000
  4b258c:	e3a07000 	mov	r7, #0	; 0x0
  4b2590:	e18320d4 	ldrd	r2, [r3, r4]
  4b2594:	e0020006 	and	r0, r2, r6
  4b2598:	e0031007 	and	r1, r3, r7
  4b259c:	e3500102 	cmp	r0, #-2147483648	; 0x80000000
  4b25a0:	0a00002c 	beq	4b2658 <_ZN6Player4moveEff+0x3f8>
  4b25a4:	e3a06000 	mov	r6, #0	; 0x0
  4b25a8:	e3a07001 	mov	r7, #1	; 0x1
  4b25ac:	e0020006 	and	r0, r2, r6
  4b25b0:	e0031007 	and	r1, r3, r7
  4b25b4:	e3500000 	cmp	r0, #0	; 0x0
  4b25b8:	1a000001 	bne	4b25c4 <_ZN6Player4moveEff+0x364>
  4b25bc:	e3510001 	cmp	r1, #1	; 0x1
  4b25c0:	0affffa5 	beq	4b245c <_ZN6Player4moveEff+0x1fc>
  4b25c4:	e3a01000 	mov	r1, #0	; 0x0
  4b25c8:	e594c000 	ldr	ip, [r4]
  4b25cc:	e1a00004 	mov	r0, r4
  4b25d0:	e1a02001 	mov	r2, r1
  4b25d4:	e3a03001 	mov	r3, #1	; 0x1
  4b25d8:	e1a0e00f 	mov	lr, pc
  4b25dc:	e59cf1e4 	ldr	pc, [ip, #484]
  4b25e0:	eaffff9d 	b	4b245c <_ZN6Player4moveEff+0x1fc>
  4b25e4:	e59f3088 	ldr	r3, [pc, #136]	; 4b2674 <_ZN6Player4moveEff+0x414>
  4b25e8:	e7963003 	ldr	r3, [r6, r3]
  4b25ec:	e5d33000 	ldrb	r3, [r3]
  4b25f0:	e3530000 	cmp	r3, #0	; 0x0
  4b25f4:	05847ba8 	streq	r7, [r4, #2984]
  4b25f8:	0affff99 	beq	4b2464 <_ZN6Player4moveEff+0x204>
  4b25fc:	e59f0078 	ldr	r0, [pc, #120]	; 4b267c <_ZN6Player4moveEff+0x41c>
  4b2600:	e08f0000 	add	r0, pc, r0
  4b2604:	eb114a3f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b2608:	e5847ba8 	str	r7, [r4, #2984]
  4b260c:	eaffff94 	b	4b2464 <_ZN6Player4moveEff+0x204>
  4b2610:	e0611000 	rsb	r1, r1, r0
  4b2614:	e59f0064 	ldr	r0, [pc, #100]	; 4b2680 <_ZN6Player4moveEff+0x420>
  4b2618:	e08f0000 	add	r0, pc, r0
  4b261c:	eb114a39 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4b2620:	e5941ba8 	ldr	r1, [r4, #2984]
  4b2624:	eaffffb1 	b	4b24f0 <_ZN6Player4moveEff+0x290>
  4b2628:	e5943000 	ldr	r3, [r4]
  4b262c:	e1a00004 	mov	r0, r4
  4b2630:	e1a0e00f 	mov	lr, pc
  4b2634:	e593f20c 	ldr	pc, [r3, #524]
  4b2638:	e5943670 	ldr	r3, [r4, #1648]
  4b263c:	eaffffb4 	b	4b2514 <_ZN6Player4moveEff+0x2b4>
  4b2640:	e3510000 	cmp	r1, #0	; 0x0
  4b2644:	0affff84 	beq	4b245c <_ZN6Player4moveEff+0x1fc>
  4b2648:	eaffffbb 	b	4b253c <_ZN6Player4moveEff+0x2dc>
  4b264c:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b2650:	e18320d4 	ldrd	r2, [r3, r4]
  4b2654:	eaffffd2 	b	4b25a4 <_ZN6Player4moveEff+0x344>
  4b2658:	e3510000 	cmp	r1, #0	; 0x0
  4b265c:	0affff7e 	beq	4b245c <_ZN6Player4moveEff+0x1fc>
  4b2660:	eaffffcf 	b	4b25a4 <_ZN6Player4moveEff+0x344>
  4b2664:	00000000 	.word	0x00000000
  4b2668:	009d322c 	.word	0x009d322c
  4b266c:	000047e0 	.word	0x000047e0
  4b2670:	00003cdc 	.word	0x00003cdc
  4b2674:	000046f4 	.word	0x000046f4
  4b2678:	00001e84 	.word	0x00001e84
  4b267c:	00888828 	.word	0x00888828
  4b2680:	00888804 	.word	0x00888804
