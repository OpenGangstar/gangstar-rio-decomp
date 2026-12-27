/* _ZN12GSInGameMenu9UpdateMapEv
 * GSInGameMenu::UpdateMap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11647
 * Address: 0x003c2418  Size: 0x270
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11647
 * Status: analysis listing
 */

003c2418 <_ZN12GSInGameMenu9UpdateMapEv>:
  3c2418:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  3c241c:	ed2d8b02 	vstmdb	sp!, {d8}
  3c2420:	e59f4250 	ldr	r4, [pc, #592]	; 3c2678 <_ZN12GSInGameMenu9UpdateMapEv+0x260>
  3c2424:	eddf7a92 	flds	s15, [pc, #584]
  3c2428:	e59f324c 	ldr	r3, [pc, #588]	; 3c267c <_ZN12GSInGameMenu9UpdateMapEv+0x264>
  3c242c:	e24dd024 	sub	sp, sp, #36	; 0x24
  3c2430:	e08f4004 	add	r4, pc, r4
  3c2434:	e28d101c 	add	r1, sp, #28	; 0x1c
  3c2438:	e28d2018 	add	r2, sp, #24	; 0x18
  3c243c:	e1a05000 	mov	r5, r0
  3c2440:	e7943003 	ldr	r3, [r4, r3]
  3c2444:	edcd7a06 	fsts	s15, [sp, #24]
  3c2448:	edcd7a07 	fsts	s15, [sp, #28]
  3c244c:	e5930000 	ldr	r0, [r3]
  3c2450:	ebff5977 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  3c2454:	e59f2224 	ldr	r2, [pc, #548]	; 3c2680 <_ZN12GSInGameMenu9UpdateMapEv+0x268>
  3c2458:	e7943002 	ldr	r3, [r4, r2]
  3c245c:	e5931000 	ldr	r1, [r3]
  3c2460:	e3510000 	cmp	r1, #0	; 0x0
  3c2464:	0a00000e 	beq	3c24a4 <_ZN12GSInGameMenu9UpdateMapEv+0x8c>
  3c2468:	e7944002 	ldr	r4, [r4, r2]
  3c246c:	e3a03001 	mov	r3, #1	; 0x1
  3c2470:	e5c5307e 	strb	r3, [r5, #126]
  3c2474:	e1a00005 	mov	r0, r5
  3c2478:	e28d1010 	add	r1, sp, #16	; 0x10
  3c247c:	e894000c 	ldm	r4, {r2, r3}
  3c2480:	e58d3014 	str	r3, [sp, #20]
  3c2484:	e58d2010 	str	r2, [sp, #16]
  3c2488:	eb0000c0 	bl	3c2790 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE>
  3c248c:	e3a03000 	mov	r3, #0	; 0x0
  3c2490:	e5843004 	str	r3, [r4, #4]
  3c2494:	e5843000 	str	r3, [r4]
  3c2498:	e28dd024 	add	sp, sp, #36	; 0x24
  3c249c:	ecbd8b02 	vldmia	sp!, {d8}
  3c24a0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  3c24a4:	e593a004 	ldr	sl, [r3, #4]
  3c24a8:	e35a0000 	cmp	sl, #0	; 0x0
  3c24ac:	1affffed 	bne	3c2468 <_ZN12GSInGameMenu9UpdateMapEv+0x50>
  3c24b0:	e59f31cc 	ldr	r3, [pc, #460]	; 3c2684 <_ZN12GSInGameMenu9UpdateMapEv+0x26c>
  3c24b4:	e28d8008 	add	r8, sp, #8	; 0x8
  3c24b8:	e1a00008 	mov	r0, r8
  3c24bc:	e1a0700d 	mov	r7, sp
  3c24c0:	e7943003 	ldr	r3, [r4, r3]
  3c24c4:	e5936000 	ldr	r6, [r3]
  3c24c8:	e1a01006 	mov	r1, r6
  3c24cc:	e5963000 	ldr	r3, [r6]
  3c24d0:	e1a0e00f 	mov	lr, pc
  3c24d4:	e593f054 	ldr	pc, [r3, #84]
  3c24d8:	e59d4008 	ldr	r4, [sp, #8]
  3c24dc:	e58dd000 	str	sp, [sp]
  3c24e0:	e1540008 	cmp	r4, r8
  3c24e4:	e58dd004 	str	sp, [sp, #4]
  3c24e8:	1a000012 	bne	3c2538 <_ZN12GSInGameMenu9UpdateMapEv+0x120>
  3c24ec:	ea000055 	b	3c2648 <_ZN12GSInGameMenu9UpdateMapEv+0x230>
  3c24f0:	e5941008 	ldr	r1, [r4, #8]
  3c24f4:	e5963000 	ldr	r3, [r6]
  3c24f8:	e1a0e00f 	mov	lr, pc
  3c24fc:	e593f044 	ldr	pc, [r3, #68]
  3c2500:	e5941008 	ldr	r1, [r4, #8]
  3c2504:	e5963000 	ldr	r3, [r6]
  3c2508:	e1a00006 	mov	r0, r6
  3c250c:	e1a0e00f 	mov	lr, pc
  3c2510:	e593f03c 	ldr	pc, [r3, #60]
  3c2514:	e1a0a000 	mov	sl, r0
  3c2518:	e3a0000c 	mov	r0, #12	; 0xc
  3c251c:	ebff2791 	bl	38c368 <_Z11CustomAllocj>
  3c2520:	e1a0100d 	mov	r1, sp
  3c2524:	e1a03000 	mov	r3, r0
  3c2528:	e3730008 	cmn	r3, #8	; 0x8
  3c252c:	1583a008 	strne	sl, [r3, #8]
  3c2530:	eb21e3ba 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  3c2534:	e5944000 	ldr	r4, [r4]
  3c2538:	e1540008 	cmp	r4, r8
  3c253c:	e1a00006 	mov	r0, r6
  3c2540:	1affffea 	bne	3c24f0 <_ZN12GSInGameMenu9UpdateMapEv+0xd8>
  3c2544:	e5d53078 	ldrb	r3, [r5, #120]
  3c2548:	e3530000 	cmp	r3, #0	; 0x0
  3c254c:	0a000013 	beq	3c25a0 <_ZN12GSInGameMenu9UpdateMapEv+0x188>
  3c2550:	e5d51079 	ldrb	r1, [r5, #121]
  3c2554:	e3510000 	cmp	r1, #0	; 0x0
  3c2558:	1a00003d 	bne	3c2654 <_ZN12GSInGameMenu9UpdateMapEv+0x23c>
  3c255c:	e59d2000 	ldr	r2, [sp]
  3c2560:	e1520007 	cmp	r2, r7
  3c2564:	0a00000d 	beq	3c25a0 <_ZN12GSInGameMenu9UpdateMapEv+0x188>
  3c2568:	e1a03002 	mov	r3, r2
  3c256c:	e5933000 	ldr	r3, [r3]
  3c2570:	e2811001 	add	r1, r1, #1	; 0x1
  3c2574:	e1530007 	cmp	r3, r7
  3c2578:	1afffffb 	bne	3c256c <_ZN12GSInGameMenu9UpdateMapEv+0x154>
  3c257c:	e3510001 	cmp	r1, #1	; 0x1
  3c2580:	13a03000 	movne	r3, #0	; 0x0
  3c2584:	0a000036 	beq	3c2664 <_ZN12GSInGameMenu9UpdateMapEv+0x24c>
  3c2588:	e5922000 	ldr	r2, [r2]
  3c258c:	e2833001 	add	r3, r3, #1	; 0x1
  3c2590:	e1520007 	cmp	r2, r7
  3c2594:	1afffffb 	bne	3c2588 <_ZN12GSInGameMenu9UpdateMapEv+0x170>
  3c2598:	e3530002 	cmp	r3, #2	; 0x2
  3c259c:	0a000025 	beq	3c2638 <_ZN12GSInGameMenu9UpdateMapEv+0x220>
  3c25a0:	ebfecb65 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3c25a4:	edd07a04 	flds	s15, [r0, #16]
  3c25a8:	eef57a40 	fcmpzs	s15
  3c25ac:	eef1fa10 	fmstat
  3c25b0:	0a00001a 	beq	3c2620 <_ZN12GSInGameMenu9UpdateMapEv+0x208>
  3c25b4:	e1a0100d 	mov	r1, sp
  3c25b8:	e1a00005 	mov	r0, r5
  3c25bc:	eb00010b 	bl	3c29f0 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>
  3c25c0:	ed9f8a2b 	flds	s16, [pc, #172]
  3c25c4:	ebfecb5c 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3c25c8:	ed808a04 	fsts	s16, [r0, #16]
  3c25cc:	ebfecb5a 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3c25d0:	ed808a05 	fsts	s16, [r0, #20]
  3c25d4:	e59d0000 	ldr	r0, [sp]
  3c25d8:	e1500007 	cmp	r0, r7
  3c25dc:	0a000005 	beq	3c25f8 <_ZN12GSInGameMenu9UpdateMapEv+0x1e0>
  3c25e0:	e5904000 	ldr	r4, [r0]
  3c25e4:	e3a01000 	mov	r1, #0	; 0x0
  3c25e8:	ebff2764 	bl	38c380 <_Z10CustomFreePvi>
  3c25ec:	e1540007 	cmp	r4, r7
  3c25f0:	e1a00004 	mov	r0, r4
  3c25f4:	1afffff9 	bne	3c25e0 <_ZN12GSInGameMenu9UpdateMapEv+0x1c8>
  3c25f8:	e59d0008 	ldr	r0, [sp, #8]
  3c25fc:	e1500008 	cmp	r0, r8
  3c2600:	0affffa4 	beq	3c2498 <_ZN12GSInGameMenu9UpdateMapEv+0x80>
  3c2604:	e5904000 	ldr	r4, [r0]
  3c2608:	e3a01000 	mov	r1, #0	; 0x0
  3c260c:	ebff275b 	bl	38c380 <_Z10CustomFreePvi>
  3c2610:	e1540008 	cmp	r4, r8
  3c2614:	e1a00004 	mov	r0, r4
  3c2618:	1afffff9 	bne	3c2604 <_ZN12GSInGameMenu9UpdateMapEv+0x1ec>
  3c261c:	eaffff9d 	b	3c2498 <_ZN12GSInGameMenu9UpdateMapEv+0x80>
  3c2620:	ebfecb45 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3c2624:	edd07a05 	flds	s15, [r0, #20]
  3c2628:	eef57a40 	fcmpzs	s15
  3c262c:	eef1fa10 	fmstat
  3c2630:	0affffe7 	beq	3c25d4 <_ZN12GSInGameMenu9UpdateMapEv+0x1bc>
  3c2634:	eaffffde 	b	3c25b4 <_ZN12GSInGameMenu9UpdateMapEv+0x19c>
  3c2638:	e1a00005 	mov	r0, r5
  3c263c:	e1a0100d 	mov	r1, sp
  3c2640:	eb000180 	bl	3c2c48 <_ZN12GSInGameMenu8_zoomMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>
  3c2644:	eaffffd5 	b	3c25a0 <_ZN12GSInGameMenu9UpdateMapEv+0x188>
  3c2648:	e585a05c 	str	sl, [r5, #92]
  3c264c:	e585a058 	str	sl, [r5, #88]
  3c2650:	eaffffbb 	b	3c2544 <_ZN12GSInGameMenu9UpdateMapEv+0x12c>
  3c2654:	e1a00005 	mov	r0, r5
  3c2658:	e1a0100d 	mov	r1, sp
  3c265c:	eb000215 	bl	3c2eb8 <_ZN12GSInGameMenu9saveTouchERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>
  3c2660:	eaffffce 	b	3c25a0 <_ZN12GSInGameMenu9UpdateMapEv+0x188>
  3c2664:	e1a00005 	mov	r0, r5
  3c2668:	e1a0100d 	mov	r1, sp
  3c266c:	eb0000df 	bl	3c29f0 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>
  3c2670:	eaffffca 	b	3c25a0 <_ZN12GSInGameMenu9UpdateMapEv+0x188>
  3c2674:	00000000 	.word	0x00000000
  3c2678:	00ac3074 	.word	0x00ac3074
  3c267c:	000047e0 	.word	0x000047e0
  3c2680:	000021c8 	.word	0x000021c8
  3c2684:	00000654 	.word	0x00000654
