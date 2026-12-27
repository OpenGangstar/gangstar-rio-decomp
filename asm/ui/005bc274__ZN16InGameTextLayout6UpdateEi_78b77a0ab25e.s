/* _ZN16InGameTextLayout6UpdateEi
 * InGameTextLayout::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9020
 * Address: 0x005bc274  Size: 0x3b8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9020
 * Status: analysis listing
 */

005bc274 <_ZN16InGameTextLayout6UpdateEi>:
  5bc274:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5bc278:	e59f4370 	ldr	r4, [pc, #880]	; 5bc5f0 <_ZN16InGameTextLayout6UpdateEi+0x37c>
  5bc27c:	e59f5370 	ldr	r5, [pc, #880]	; 5bc5f4 <_ZN16InGameTextLayout6UpdateEi+0x380>
  5bc280:	e24dd0b8 	sub	sp, sp, #184	; 0xb8
  5bc284:	e08f4004 	add	r4, pc, r4
  5bc288:	e1a06000 	mov	r6, r0
  5bc28c:	e1a07001 	mov	r7, r1
  5bc290:	e7943005 	ldr	r3, [r4, r5]
  5bc294:	e5933000 	ldr	r3, [r3]
  5bc298:	e58d30b4 	str	r3, [sp, #180]
  5bc29c:	ebf751da 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bc2a0:	e5d030b6 	ldrb	r3, [r0, #182]
  5bc2a4:	e3530000 	cmp	r3, #0	; 0x0
  5bc2a8:	1a000002 	bne	5bc2b8 <_ZN16InGameTextLayout6UpdateEi+0x44>
  5bc2ac:	e5d63009 	ldrb	r3, [r6, #9]
  5bc2b0:	e3530000 	cmp	r3, #0	; 0x0
  5bc2b4:	0a000006 	beq	5bc2d4 <_ZN16InGameTextLayout6UpdateEi+0x60>
  5bc2b8:	e7943005 	ldr	r3, [r4, r5]
  5bc2bc:	e59d20b4 	ldr	r2, [sp, #180]
  5bc2c0:	e5933000 	ldr	r3, [r3]
  5bc2c4:	e1520003 	cmp	r2, r3
  5bc2c8:	1a0000c7 	bne	5bc5ec <_ZN16InGameTextLayout6UpdateEi+0x378>
  5bc2cc:	e28dd0b8 	add	sp, sp, #184	; 0xb8
  5bc2d0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5bc2d4:	e1a01007 	mov	r1, r7
  5bc2d8:	e1a00006 	mov	r0, r6
  5bc2dc:	ebfffd76 	bl	5bb8bc <_ZN18SpecialFlashLayout6UpdateEi>
  5bc2e0:	e59f3310 	ldr	r3, [pc, #784]	; 5bc5f8 <_ZN16InGameTextLayout6UpdateEi+0x384>
  5bc2e4:	e7943003 	ldr	r3, [r4, r3]
  5bc2e8:	e5d33000 	ldrb	r3, [r3]
  5bc2ec:	e3530000 	cmp	r3, #0	; 0x0
  5bc2f0:	1a000009 	bne	5bc31c <_ZN16InGameTextLayout6UpdateEi+0xa8>
  5bc2f4:	e59f3300 	ldr	r3, [pc, #768]	; 5bc5fc <_ZN16InGameTextLayout6UpdateEi+0x388>
  5bc2f8:	e7943003 	ldr	r3, [r4, r3]
  5bc2fc:	e5d33000 	ldrb	r3, [r3]
  5bc300:	e3530000 	cmp	r3, #0	; 0x0
  5bc304:	1a000004 	bne	5bc31c <_ZN16InGameTextLayout6UpdateEi+0xa8>
  5bc308:	e59f32f0 	ldr	r3, [pc, #752]	; 5bc600 <_ZN16InGameTextLayout6UpdateEi+0x38c>
  5bc30c:	e7943003 	ldr	r3, [r4, r3]
  5bc310:	e5d37000 	ldrb	r7, [r3]
  5bc314:	e3570000 	cmp	r7, #0	; 0x0
  5bc318:	0a00005f 	beq	5bc49c <_ZN16InGameTextLayout6UpdateEi+0x228>
  5bc31c:	e596000c 	ldr	r0, [r6, #12]
  5bc320:	e3500000 	cmp	r0, #0	; 0x0
  5bc324:	0a00002b 	beq	5bc3d8 <_ZN16InGameTextLayout6UpdateEi+0x164>
  5bc328:	e59f22d4 	ldr	r2, [pc, #724]	; 5bc604 <_ZN16InGameTextLayout6UpdateEi+0x390>
  5bc32c:	e3073abc 	movw	r3, #31420	; 0x7abc
  5bc330:	e3403001 	movt	r3, #1	; 0x1
  5bc334:	e7942002 	ldr	r2, [r4, r2]
  5bc338:	e5922000 	ldr	r2, [r2]
  5bc33c:	e7923003 	ldr	r3, [r2, r3]
  5bc340:	e593301c 	ldr	r3, [r3, #28]
  5bc344:	e1a00003 	mov	r0, r3
  5bc348:	e5933000 	ldr	r3, [r3]
  5bc34c:	e1a0e00f 	mov	lr, pc
  5bc350:	e593f010 	ldr	pc, [r3, #16]
  5bc354:	e596300c 	ldr	r3, [r6, #12]
  5bc358:	e2833f7d 	add	r3, r3, #500	; 0x1f4
  5bc35c:	e1530000 	cmp	r3, r0
  5bc360:	9a000039 	bls	5bc44c <_ZN16InGameTextLayout6UpdateEi+0x1d8>
  5bc364:	e1a00006 	mov	r0, r6
  5bc368:	eb0000c3 	bl	5bc67c <_ZN16InGameTextLayout23showXtraMissionCompleteEv>
  5bc36c:	e3500000 	cmp	r0, #0	; 0x0
  5bc370:	0a000016 	beq	5bc3d0 <_ZN16InGameTextLayout6UpdateEi+0x15c>
  5bc374:	e596a004 	ldr	sl, [r6, #4]
  5bc378:	e35a0000 	cmp	sl, #0	; 0x0
  5bc37c:	0a000073 	beq	5bc550 <_ZN16InGameTextLayout6UpdateEi+0x2dc>
  5bc380:	e28d8048 	add	r8, sp, #72	; 0x48
  5bc384:	e3a01000 	mov	r1, #0	; 0x0
  5bc388:	e1a00008 	mov	r0, r8
  5bc38c:	e28d7024 	add	r7, sp, #36	; 0x24
  5bc390:	eb0f756c 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5bc394:	e59f226c 	ldr	r2, [pc, #620]	; 5bc608 <_ZN16InGameTextLayout6UpdateEi+0x394>
  5bc398:	e1a0100a 	mov	r1, sl
  5bc39c:	e1a03008 	mov	r3, r8
  5bc3a0:	e08f2002 	add	r2, pc, r2
  5bc3a4:	e1a00007 	mov	r0, r7
  5bc3a8:	eb1189b8 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5bc3ac:	e1a00007 	mov	r0, r7
  5bc3b0:	eb0f7b6c 	bl	99b168 <_ZNK7gameswf15CharacterHandle9isVisibleEv>
  5bc3b4:	e1a0a000 	mov	sl, r0
  5bc3b8:	e1a00007 	mov	r0, r7
  5bc3bc:	eb0f7589 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bc3c0:	e1a00008 	mov	r0, r8
  5bc3c4:	eb0f7587 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bc3c8:	e35a0000 	cmp	sl, #0	; 0x0
  5bc3cc:	0a00005f 	beq	5bc550 <_ZN16InGameTextLayout6UpdateEi+0x2dc>
  5bc3d0:	ebf80f18 	bl	3c0038 <_ZN14GSFailSkipMenu6updateEv>
  5bc3d4:	eaffffb7 	b	5bc2b8 <_ZN16InGameTextLayout6UpdateEi+0x44>
  5bc3d8:	ebf7518b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bc3dc:	e5d030df 	ldrb	r3, [r0, #223]
  5bc3e0:	e3530000 	cmp	r3, #0	; 0x0
  5bc3e4:	0a00000e 	beq	5bc424 <_ZN16InGameTextLayout6UpdateEi+0x1b0>
  5bc3e8:	e59f2214 	ldr	r2, [pc, #532]	; 5bc604 <_ZN16InGameTextLayout6UpdateEi+0x390>
  5bc3ec:	e3073abc 	movw	r3, #31420	; 0x7abc
  5bc3f0:	e3403001 	movt	r3, #1	; 0x1
  5bc3f4:	e7942002 	ldr	r2, [r4, r2]
  5bc3f8:	e5922000 	ldr	r2, [r2]
  5bc3fc:	e7923003 	ldr	r3, [r2, r3]
  5bc400:	e593301c 	ldr	r3, [r3, #28]
  5bc404:	e1a00003 	mov	r0, r3
  5bc408:	e5933000 	ldr	r3, [r3]
  5bc40c:	e1a0e00f 	mov	lr, pc
  5bc410:	e593f010 	ldr	pc, [r3, #16]
  5bc414:	e586000c 	str	r0, [r6, #12]
  5bc418:	e3500000 	cmp	r0, #0	; 0x0
  5bc41c:	0affffd0 	beq	5bc364 <_ZN16InGameTextLayout6UpdateEi+0xf0>
  5bc420:	eaffffc0 	b	5bc328 <_ZN16InGameTextLayout6UpdateEi+0xb4>
  5bc424:	e59f31e0 	ldr	r3, [pc, #480]	; 5bc60c <_ZN16InGameTextLayout6UpdateEi+0x398>
  5bc428:	e7943003 	ldr	r3, [r4, r3]
  5bc42c:	e5933000 	ldr	r3, [r3]
  5bc430:	e3530000 	cmp	r3, #0	; 0x0
  5bc434:	0a000002 	beq	5bc444 <_ZN16InGameTextLayout6UpdateEi+0x1d0>
  5bc438:	e593367c 	ldr	r3, [r3, #1660]
  5bc43c:	e3530000 	cmp	r3, #0	; 0x0
  5bc440:	0a00003c 	beq	5bc538 <_ZN16InGameTextLayout6UpdateEi+0x2c4>
  5bc444:	e596000c 	ldr	r0, [r6, #12]
  5bc448:	eafffff2 	b	5bc418 <_ZN16InGameTextLayout6UpdateEi+0x1a4>
  5bc44c:	ebf7516e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bc450:	e3a07000 	mov	r7, #0	; 0x0
  5bc454:	e5c070df 	strb	r7, [r0, #223]
  5bc458:	ebf7516b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bc45c:	e5c070de 	strb	r7, [r0, #222]
  5bc460:	ebf7529d 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5bc464:	e59f11a4 	ldr	r1, [pc, #420]	; 5bc610 <_ZN16InGameTextLayout6UpdateEi+0x39c>
  5bc468:	e3a0205f 	mov	r2, #95	; 0x5f
  5bc46c:	e3a03001 	mov	r3, #1	; 0x1
  5bc470:	e08f1001 	add	r1, pc, r1
  5bc474:	e1a08000 	mov	r8, r0
  5bc478:	e3a00004 	mov	r0, #4	; 0x4
  5bc47c:	ebf73f8a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5bc480:	e1a0a000 	mov	sl, r0
  5bc484:	ebf7f4ee 	bl	3b9844 <_ZN21GSBlockingReviewPopupC1Ev>
  5bc488:	e1a00008 	mov	r0, r8
  5bc48c:	e1a0100a 	mov	r1, sl
  5bc490:	ebf7a75b 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5bc494:	e586700c 	str	r7, [r6, #12]
  5bc498:	eaffffb1 	b	5bc364 <_ZN16InGameTextLayout6UpdateEi+0xf0>
  5bc49c:	ebf6e3a6 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5bc4a0:	e59f316c 	ldr	r3, [pc, #364]	; 5bc614 <_ZN16InGameTextLayout6UpdateEi+0x3a0>
  5bc4a4:	e7948003 	ldr	r8, [r4, r3]
  5bc4a8:	e5d83000 	ldrb	r3, [r8]
  5bc4ac:	e3530000 	cmp	r3, #0	; 0x0
  5bc4b0:	1a00002e 	bne	5bc570 <_ZN16InGameTextLayout6UpdateEi+0x2fc>
  5bc4b4:	e59f315c 	ldr	r3, [pc, #348]	; 5bc618 <_ZN16InGameTextLayout6UpdateEi+0x3a4>
  5bc4b8:	e7947003 	ldr	r7, [r4, r3]
  5bc4bc:	e5973000 	ldr	r3, [r7]
  5bc4c0:	e3530000 	cmp	r3, #0	; 0x0
  5bc4c4:	daffff94 	ble	5bc31c <_ZN16InGameTextLayout6UpdateEi+0xa8>
  5bc4c8:	ee063a90 	fmsr	s13, r3
  5bc4cc:	eeb87be6 	fsitod	d7, s13
  5bc4d0:	e28d2018 	add	r2, sp, #24	; 0x18
  5bc4d4:	e3a09000 	mov	r9, #0	; 0x0
  5bc4d8:	e3a01002 	mov	r1, #2	; 0x2
  5bc4dc:	e5cd9001 	strb	r9, [sp, #1]
  5bc4e0:	e5cd1000 	strb	r1, [sp]
  5bc4e4:	e28d3004 	add	r3, sp, #4	; 0x4
  5bc4e8:	e28d806c 	add	r8, sp, #108	; 0x6c
  5bc4ec:	e1a0a00d 	mov	sl, sp
  5bc4f0:	ed8d7b06 	vstr	d7, [sp, #24]
  5bc4f4:	e8920003 	ldm	r2, {r0, r1}
  5bc4f8:	e8830003 	stm	r3, {r0, r1}
  5bc4fc:	e1a00008 	mov	r0, r8
  5bc500:	e5961004 	ldr	r1, [r6, #4]
  5bc504:	eb1187bf 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bc508:	e59f110c 	ldr	r1, [pc, #268]	; 5bc61c <_ZN16InGameTextLayout6UpdateEi+0x3a8>
  5bc50c:	e1a0200d 	mov	r2, sp
  5bc510:	e3a03001 	mov	r3, #1	; 0x1
  5bc514:	e08f1001 	add	r1, pc, r1
  5bc518:	e1a00008 	mov	r0, r8
  5bc51c:	eb0f7982 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bc520:	e1a00008 	mov	r0, r8
  5bc524:	eb0f752f 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bc528:	e1a0000d 	mov	r0, sp
  5bc52c:	e5879000 	str	r9, [r7]
  5bc530:	eb1170e4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bc534:	eaffff78 	b	5bc31c <_ZN16InGameTextLayout6UpdateEi+0xa8>
  5bc538:	ebf75133 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5bc53c:	e5d030de 	ldrb	r3, [r0, #222]
  5bc540:	e3530000 	cmp	r3, #0	; 0x0
  5bc544:	1affffa7 	bne	5bc3e8 <_ZN16InGameTextLayout6UpdateEi+0x174>
  5bc548:	e596000c 	ldr	r0, [r6, #12]
  5bc54c:	eaffffb1 	b	5bc418 <_ZN16InGameTextLayout6UpdateEi+0x1a4>
  5bc550:	e1a00006 	mov	r0, r6
  5bc554:	eb000194 	bl	5bcbac <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv>
  5bc558:	e3a01000 	mov	r1, #0	; 0x0
  5bc55c:	e1a00006 	mov	r0, r6
  5bc560:	e1a02001 	mov	r2, r1
  5bc564:	eb000030 	bl	5bc62c <_ZN16InGameTextLayout23showXtraMissionCompleteEbPKN7Structs7MissionE>
  5bc568:	ebf80eb2 	bl	3c0038 <_ZN14GSFailSkipMenu6updateEv>
  5bc56c:	eaffff51 	b	5bc2b8 <_ZN16InGameTextLayout6UpdateEi+0x44>
  5bc570:	ebf6e371 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5bc574:	e5c87000 	strb	r7, [r8]
  5bc578:	ebf6e36f 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5bc57c:	e59f309c 	ldr	r3, [pc, #156]	; 5bc620 <_ZN16InGameTextLayout6UpdateEi+0x3ac>
  5bc580:	e7943003 	ldr	r3, [r4, r3]
  5bc584:	e5d33000 	ldrb	r3, [r3]
  5bc588:	e3530000 	cmp	r3, #0	; 0x0
  5bc58c:	159f3090 	ldrne	r3, [pc, #144]	; 5bc624 <_ZN16InGameTextLayout6UpdateEi+0x3b0>
  5bc590:	17943003 	ldrne	r3, [r4, r3]
  5bc594:	15d33000 	ldrbne	r3, [r3]
  5bc598:	e28d7090 	add	r7, sp, #144	; 0x90
  5bc59c:	e5961004 	ldr	r1, [r6, #4]
  5bc5a0:	e1a00007 	mov	r0, r7
  5bc5a4:	e5cd3010 	strb	r3, [sp, #16]
  5bc5a8:	e3a0a001 	mov	sl, #1	; 0x1
  5bc5ac:	e3a03000 	mov	r3, #0	; 0x0
  5bc5b0:	e5cda00c 	strb	sl, [sp, #12]
  5bc5b4:	e28d800c 	add	r8, sp, #12	; 0xc
  5bc5b8:	e5cd300d 	strb	r3, [sp, #13]
  5bc5bc:	eb118791 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bc5c0:	e59f1060 	ldr	r1, [pc, #96]	; 5bc628 <_ZN16InGameTextLayout6UpdateEi+0x3b4>
  5bc5c4:	e1a0300a 	mov	r3, sl
  5bc5c8:	e1a02008 	mov	r2, r8
  5bc5cc:	e1a00007 	mov	r0, r7
  5bc5d0:	e08f1001 	add	r1, pc, r1
  5bc5d4:	eb0f7954 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bc5d8:	e1a00007 	mov	r0, r7
  5bc5dc:	eb0f7501 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bc5e0:	e1a00008 	mov	r0, r8
  5bc5e4:	eb1170b7 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bc5e8:	eaffffb1 	b	5bc4b4 <_ZN16InGameTextLayout6UpdateEi+0x240>
  5bc5ec:	ebf6d10e 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bc5f0:	008c9220 	.word	0x008c9220
  5bc5f4:	00004038 	.word	0x00004038
  5bc5f8:	00003ec8 	.word	0x00003ec8
  5bc5fc:	0000469c 	.word	0x0000469c
  5bc600:	00003e4c 	.word	0x00003e4c
  5bc604:	000047e0 	.word	0x000047e0
  5bc608:	0079558c 	.word	0x0079558c
  5bc60c:	00003748 	.word	0x00003748
  5bc610:	0076dfe0 	.word	0x0076dfe0
  5bc614:	00003790 	.word	0x00003790
  5bc618:	000025fc 	.word	0x000025fc
  5bc61c:	00795408 	.word	0x00795408
  5bc620:	000009c0 	.word	0x000009c0
  5bc624:	00003c28 	.word	0x00003c28
  5bc628:	0076e0dc 	.word	0x0076e0dc
