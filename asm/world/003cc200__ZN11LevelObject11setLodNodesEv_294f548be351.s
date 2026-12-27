/* _ZN11LevelObject11setLodNodesEv
 * LevelObject::setLodNodes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16046
 * Address: 0x003cc200  Size: 0x474
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 16046
 * Status: analysis listing
 */

003cc200 <_ZN11LevelObject11setLodNodesEv>:
  3cc200:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3cc204:	e5d0303c 	ldrb	r3, [r0, #60]
  3cc208:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  3cc20c:	e1a09000 	mov	r9, r0
  3cc210:	e2433001 	sub	r3, r3, #1	; 0x1
  3cc214:	e6ef3073 	uxtb	r3, r3
  3cc218:	e35300fd 	cmp	r3, #253	; 0xfd
  3cc21c:	8a00008c 	bhi	3cc454 <_ZN11LevelObject11setLodNodesEv+0x254>
  3cc220:	e3a04000 	mov	r4, #0	; 0x0
  3cc224:	e2806024 	add	r6, r0, #36	; 0x24
  3cc228:	e28d205c 	add	r2, sp, #92	; 0x5c
  3cc22c:	e58d4014 	str	r4, [sp, #20]
  3cc230:	e58d2004 	str	r2, [sp, #4]
  3cc234:	e58d4018 	str	r4, [sp, #24]
  3cc238:	e58d401c 	str	r4, [sp, #28]
  3cc23c:	e58d4020 	str	r4, [sp, #32]
  3cc240:	e58d4024 	str	r4, [sp, #36]
  3cc244:	e58d4028 	str	r4, [sp, #40]
  3cc248:	e58d402c 	str	r4, [sp, #44]
  3cc24c:	e58d4030 	str	r4, [sp, #48]
  3cc250:	e58d4034 	str	r4, [sp, #52]
  3cc254:	e58d4038 	str	r4, [sp, #56]
  3cc258:	e58d403c 	str	r4, [sp, #60]
  3cc25c:	e58d4040 	str	r4, [sp, #64]
  3cc260:	e58d4044 	str	r4, [sp, #68]
  3cc264:	e58d4048 	str	r4, [sp, #72]
  3cc268:	e58d404c 	str	r4, [sp, #76]
  3cc26c:	e58d4050 	str	r4, [sp, #80]
  3cc270:	e58d4054 	str	r4, [sp, #84]
  3cc274:	e58d4058 	str	r4, [sp, #88]
  3cc278:	ebff14ca 	bl	3915a8 <_Z9GetDevicev>
  3cc27c:	e3061164 	movw	r1, #24932	; 0x6164
  3cc280:	e59d2004 	ldr	r2, [sp, #4]
  3cc284:	e3461d65 	movt	r1, #28005	; 0x6d65
  3cc288:	e1a03006 	mov	r3, r6
  3cc28c:	e5905018 	ldr	r5, [r0, #24]
  3cc290:	e58d405c 	str	r4, [sp, #92]
  3cc294:	e58d4060 	str	r4, [sp, #96]
  3cc298:	e1a00005 	mov	r0, r5
  3cc29c:	e58d4064 	str	r4, [sp, #100]
  3cc2a0:	e595c000 	ldr	ip, [r5]
  3cc2a4:	e1a0e00f 	mov	lr, pc
  3cc2a8:	e59cf024 	ldr	pc, [ip, #36]
  3cc2ac:	e3061164 	movw	r1, #24932	; 0x6164
  3cc2b0:	e3471365 	movt	r1, #29541	; 0x7365
  3cc2b4:	e1a00005 	mov	r0, r5
  3cc2b8:	e59d2004 	ldr	r2, [sp, #4]
  3cc2bc:	e1a03006 	mov	r3, r6
  3cc2c0:	e595c000 	ldr	ip, [r5]
  3cc2c4:	e1a0e00f 	mov	lr, pc
  3cc2c8:	e59cf024 	ldr	pc, [ip, #36]
  3cc2cc:	e3061164 	movw	r1, #24932	; 0x6164
  3cc2d0:	e1a03006 	mov	r3, r6
  3cc2d4:	e59d2004 	ldr	r2, [sp, #4]
  3cc2d8:	e1a00005 	mov	r0, r5
  3cc2dc:	e3441d65 	movt	r1, #19813	; 0x4d65
  3cc2e0:	e595c000 	ldr	ip, [r5]
  3cc2e4:	e1a0e00f 	mov	lr, pc
  3cc2e8:	e59cf024 	ldr	pc, [ip, #36]
  3cc2ec:	e59d305c 	ldr	r3, [sp, #92]
  3cc2f0:	e59d2060 	ldr	r2, [sp, #96]
  3cc2f4:	e0632002 	rsb	r2, r3, r2
  3cc2f8:	e1b02122 	lsrs	r2, r2, #2
  3cc2fc:	0a000034 	beq	3cc3d4 <_ZN11LevelObject11setLodNodesEv+0x1d4>
  3cc300:	e59f7360 	ldr	r7, [pc, #864]	; 3cc668 <_ZN11LevelObject11setLodNodesEv+0x468>
  3cc304:	e28d5068 	add	r5, sp, #104	; 0x68
  3cc308:	e59fa35c 	ldr	sl, [pc, #860]	; 3cc66c <_ZN11LevelObject11setLodNodesEv+0x46c>
  3cc30c:	e28d2074 	add	r2, sp, #116	; 0x74
  3cc310:	e08f7007 	add	r7, pc, r7
  3cc314:	e58d400c 	str	r4, [sp, #12]
  3cc318:	e08fa00a 	add	sl, pc, sl
  3cc31c:	e1a06005 	mov	r6, r5
  3cc320:	e28db014 	add	fp, sp, #20	; 0x14
  3cc324:	e58d2008 	str	r2, [sp, #8]
  3cc328:	e28d8070 	add	r8, sp, #112	; 0x70
  3cc32c:	ea000008 	b	3cc354 <_ZN11LevelObject11setLodNodesEv+0x154>
  3cc330:	ebfe919f 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  3cc334:	e3500001 	cmp	r0, #1	; 0x1
  3cc338:	0a000047 	beq	3cc45c <_ZN11LevelObject11setLodNodesEv+0x25c>
  3cc33c:	e59d305c 	ldr	r3, [sp, #92]
  3cc340:	e2844001 	add	r4, r4, #1	; 0x1
  3cc344:	e59d2060 	ldr	r2, [sp, #96]
  3cc348:	e0632002 	rsb	r2, r3, r2
  3cc34c:	e1540142 	cmp	r4, r2, asr #2
  3cc350:	2a00001c 	bcs	3cc3c8 <_ZN11LevelObject11setLodNodesEv+0x1c8>
  3cc354:	e7933104 	ldr	r3, [r3, r4, lsl #2]
  3cc358:	e59330d8 	ldr	r3, [r3, #216]
  3cc35c:	e1a00003 	mov	r0, r3
  3cc360:	e58d3074 	str	r3, [sp, #116]
  3cc364:	e5933000 	ldr	r3, [r3]
  3cc368:	e1a0e00f 	mov	lr, pc
  3cc36c:	e593f038 	ldr	pc, [r3, #56]
  3cc370:	e1a03000 	mov	r3, r0
  3cc374:	e8970003 	ldm	r7, {r0, r1}
  3cc378:	e5c51004 	strb	r1, [r5, #4]
  3cc37c:	e1a01006 	mov	r1, r6
  3cc380:	e5850000 	str	r0, [r5]
  3cc384:	e1a00003 	mov	r0, r3
  3cc388:	ebfe93db 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3cc38c:	e1a05006 	mov	r5, r6
  3cc390:	e1a0100a 	mov	r1, sl
  3cc394:	e1a02008 	mov	r2, r8
  3cc398:	e3500000 	cmp	r0, #0	; 0x0
  3cc39c:	e2800004 	add	r0, r0, #4	; 0x4
  3cc3a0:	1affffe2 	bne	3cc330 <_ZN11LevelObject11setLodNodesEv+0x130>
  3cc3a4:	e1a0000b 	mov	r0, fp
  3cc3a8:	e59d1008 	ldr	r1, [sp, #8]
  3cc3ac:	eb00a820 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  3cc3b0:	e59d305c 	ldr	r3, [sp, #92]
  3cc3b4:	e59d2060 	ldr	r2, [sp, #96]
  3cc3b8:	e2844001 	add	r4, r4, #1	; 0x1
  3cc3bc:	e0632002 	rsb	r2, r3, r2
  3cc3c0:	e1540142 	cmp	r4, r2, asr #2
  3cc3c4:	3affffe2 	bcc	3cc354 <_ZN11LevelObject11setLodNodesEv+0x154>
  3cc3c8:	e59d300c 	ldr	r3, [sp, #12]
  3cc3cc:	e3530000 	cmp	r3, #0	; 0x0
  3cc3d0:	1a000028 	bne	3cc478 <_ZN11LevelObject11setLodNodesEv+0x278>
  3cc3d4:	e59d0004 	ldr	r0, [sp, #4]
  3cc3d8:	eb00a892 	bl	3f6628 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEENS2_4core10SAllocatorIS5_LNS2_6memory13E_MEMORY_HINTE0EEEED1Ev>
  3cc3dc:	e59d0050 	ldr	r0, [sp, #80]
  3cc3e0:	e3500000 	cmp	r0, #0	; 0x0
  3cc3e4:	0a000001 	beq	3cc3f0 <_ZN11LevelObject11setLodNodesEv+0x1f0>
  3cc3e8:	e3a01000 	mov	r1, #0	; 0x0
  3cc3ec:	ebfeffe3 	bl	38c380 <_Z10CustomFreePvi>
  3cc3f0:	e59d0044 	ldr	r0, [sp, #68]
  3cc3f4:	e3500000 	cmp	r0, #0	; 0x0
  3cc3f8:	0a000001 	beq	3cc404 <_ZN11LevelObject11setLodNodesEv+0x204>
  3cc3fc:	e3a01000 	mov	r1, #0	; 0x0
  3cc400:	ebfeffde 	bl	38c380 <_Z10CustomFreePvi>
  3cc404:	e59d0038 	ldr	r0, [sp, #56]
  3cc408:	e3500000 	cmp	r0, #0	; 0x0
  3cc40c:	0a000001 	beq	3cc418 <_ZN11LevelObject11setLodNodesEv+0x218>
  3cc410:	e3a01000 	mov	r1, #0	; 0x0
  3cc414:	ebfeffd9 	bl	38c380 <_Z10CustomFreePvi>
  3cc418:	e59d002c 	ldr	r0, [sp, #44]
  3cc41c:	e3500000 	cmp	r0, #0	; 0x0
  3cc420:	0a000001 	beq	3cc42c <_ZN11LevelObject11setLodNodesEv+0x22c>
  3cc424:	e3a01000 	mov	r1, #0	; 0x0
  3cc428:	ebfeffd4 	bl	38c380 <_Z10CustomFreePvi>
  3cc42c:	e59d0020 	ldr	r0, [sp, #32]
  3cc430:	e3500000 	cmp	r0, #0	; 0x0
  3cc434:	0a000001 	beq	3cc440 <_ZN11LevelObject11setLodNodesEv+0x240>
  3cc438:	e3a01000 	mov	r1, #0	; 0x0
  3cc43c:	ebfeffcf 	bl	38c380 <_Z10CustomFreePvi>
  3cc440:	e59d0014 	ldr	r0, [sp, #20]
  3cc444:	e3500000 	cmp	r0, #0	; 0x0
  3cc448:	0a000001 	beq	3cc454 <_ZN11LevelObject11setLodNodesEv+0x254>
  3cc44c:	e3a01000 	mov	r1, #0	; 0x0
  3cc450:	ebfeffca 	bl	38c380 <_Z10CustomFreePvi>
  3cc454:	e28dd07c 	add	sp, sp, #124	; 0x7c
  3cc458:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3cc45c:	e59d3070 	ldr	r3, [sp, #112]
  3cc460:	e58d000c 	str	r0, [sp, #12]
  3cc464:	e59d1008 	ldr	r1, [sp, #8]
  3cc468:	e0833083 	add	r3, r3, r3, lsl #1
  3cc46c:	e08b0103 	add	r0, fp, r3, lsl #2
  3cc470:	eb00a7ef 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  3cc474:	eaffffb0 	b	3cc33c <_ZN11LevelObject11setLodNodesEv+0x13c>
  3cc478:	e59f11f0 	ldr	r1, [pc, #496]	; 3cc670 <_ZN11LevelObject11setLodNodesEv+0x470>
  3cc47c:	e3002306 	movw	r2, #774	; 0x306
  3cc480:	e3a03002 	mov	r3, #2	; 0x2
  3cc484:	e3a00050 	mov	r0, #80	; 0x50
  3cc488:	e08f1001 	add	r1, pc, r1
  3cc48c:	e3a0600c 	mov	r6, #12	; 0xc
  3cc490:	ebfeff85 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3cc494:	e3a03000 	mov	r3, #0	; 0x0
  3cc498:	e2802008 	add	r2, r0, #8	; 0x8
  3cc49c:	e280e02c 	add	lr, r0, #44	; 0x2c
  3cc4a0:	e280c038 	add	ip, r0, #56	; 0x38
  3cc4a4:	e2801044 	add	r1, r0, #68	; 0x44
  3cc4a8:	e2805014 	add	r5, r0, #20	; 0x14
  3cc4ac:	e2804020 	add	r4, r0, #32	; 0x20
  3cc4b0:	e5803008 	str	r3, [r0, #8]
  3cc4b4:	e5806000 	str	r6, [r0]
  3cc4b8:	e3a06006 	mov	r6, #6	; 0x6
  3cc4bc:	e5806004 	str	r6, [r0, #4]
  3cc4c0:	e5823004 	str	r3, [r2, #4]
  3cc4c4:	e5823008 	str	r3, [r2, #8]
  3cc4c8:	e5803014 	str	r3, [r0, #20]
  3cc4cc:	e5853008 	str	r3, [r5, #8]
  3cc4d0:	e5853004 	str	r3, [r5, #4]
  3cc4d4:	e5803020 	str	r3, [r0, #32]
  3cc4d8:	e5843008 	str	r3, [r4, #8]
  3cc4dc:	e5843004 	str	r3, [r4, #4]
  3cc4e0:	e580302c 	str	r3, [r0, #44]
  3cc4e4:	e58e3008 	str	r3, [lr, #8]
  3cc4e8:	e58e3004 	str	r3, [lr, #4]
  3cc4ec:	e5803038 	str	r3, [r0, #56]
  3cc4f0:	e58c3008 	str	r3, [ip, #8]
  3cc4f4:	e58c3004 	str	r3, [ip, #4]
  3cc4f8:	e5803044 	str	r3, [r0, #68]
  3cc4fc:	e5813008 	str	r3, [r1, #8]
  3cc500:	e5813004 	str	r3, [r1, #4]
  3cc504:	e59d1014 	ldr	r1, [sp, #20]
  3cc508:	e5892058 	str	r2, [r9, #88]
  3cc50c:	e5903008 	ldr	r3, [r0, #8]
  3cc510:	e5801008 	str	r1, [r0, #8]
  3cc514:	e59d1018 	ldr	r1, [sp, #24]
  3cc518:	e58d3014 	str	r3, [sp, #20]
  3cc51c:	e5923004 	ldr	r3, [r2, #4]
  3cc520:	e5821004 	str	r1, [r2, #4]
  3cc524:	e59d101c 	ldr	r1, [sp, #28]
  3cc528:	e58d3018 	str	r3, [sp, #24]
  3cc52c:	e5923008 	ldr	r3, [r2, #8]
  3cc530:	e5821008 	str	r1, [r2, #8]
  3cc534:	e5992058 	ldr	r2, [r9, #88]
  3cc538:	e58d301c 	str	r3, [sp, #28]
  3cc53c:	e59d0020 	ldr	r0, [sp, #32]
  3cc540:	e282300c 	add	r3, r2, #12	; 0xc
  3cc544:	e592100c 	ldr	r1, [r2, #12]
  3cc548:	e582000c 	str	r0, [r2, #12]
  3cc54c:	e58d1020 	str	r1, [sp, #32]
  3cc550:	e59d1024 	ldr	r1, [sp, #36]
  3cc554:	e5932004 	ldr	r2, [r3, #4]
  3cc558:	e5831004 	str	r1, [r3, #4]
  3cc55c:	e58d2024 	str	r2, [sp, #36]
  3cc560:	e59d2028 	ldr	r2, [sp, #40]
  3cc564:	e5931008 	ldr	r1, [r3, #8]
  3cc568:	e5832008 	str	r2, [r3, #8]
  3cc56c:	e5992058 	ldr	r2, [r9, #88]
  3cc570:	e59d002c 	ldr	r0, [sp, #44]
  3cc574:	e58d1028 	str	r1, [sp, #40]
  3cc578:	e2823018 	add	r3, r2, #24	; 0x18
  3cc57c:	e5921018 	ldr	r1, [r2, #24]
  3cc580:	e5820018 	str	r0, [r2, #24]
  3cc584:	e58d102c 	str	r1, [sp, #44]
  3cc588:	e59d1030 	ldr	r1, [sp, #48]
  3cc58c:	e5932004 	ldr	r2, [r3, #4]
  3cc590:	e5831004 	str	r1, [r3, #4]
  3cc594:	e58d2030 	str	r2, [sp, #48]
  3cc598:	e59d2034 	ldr	r2, [sp, #52]
  3cc59c:	e5931008 	ldr	r1, [r3, #8]
  3cc5a0:	e5832008 	str	r2, [r3, #8]
  3cc5a4:	e5992058 	ldr	r2, [r9, #88]
  3cc5a8:	e59d0038 	ldr	r0, [sp, #56]
  3cc5ac:	e58d1034 	str	r1, [sp, #52]
  3cc5b0:	e2823024 	add	r3, r2, #36	; 0x24
  3cc5b4:	e5921024 	ldr	r1, [r2, #36]
  3cc5b8:	e5820024 	str	r0, [r2, #36]
  3cc5bc:	e58d1038 	str	r1, [sp, #56]
  3cc5c0:	e59d103c 	ldr	r1, [sp, #60]
  3cc5c4:	e5932004 	ldr	r2, [r3, #4]
  3cc5c8:	e5831004 	str	r1, [r3, #4]
  3cc5cc:	e58d203c 	str	r2, [sp, #60]
  3cc5d0:	e59d2040 	ldr	r2, [sp, #64]
  3cc5d4:	e5931008 	ldr	r1, [r3, #8]
  3cc5d8:	e5832008 	str	r2, [r3, #8]
  3cc5dc:	e5992058 	ldr	r2, [r9, #88]
  3cc5e0:	e59d0044 	ldr	r0, [sp, #68]
  3cc5e4:	e58d1040 	str	r1, [sp, #64]
  3cc5e8:	e2823030 	add	r3, r2, #48	; 0x30
  3cc5ec:	e5921030 	ldr	r1, [r2, #48]
  3cc5f0:	e5820030 	str	r0, [r2, #48]
  3cc5f4:	e58d1044 	str	r1, [sp, #68]
  3cc5f8:	e59d1048 	ldr	r1, [sp, #72]
  3cc5fc:	e5932004 	ldr	r2, [r3, #4]
  3cc600:	e5831004 	str	r1, [r3, #4]
  3cc604:	e58d2048 	str	r2, [sp, #72]
  3cc608:	e59d204c 	ldr	r2, [sp, #76]
  3cc60c:	e5931008 	ldr	r1, [r3, #8]
  3cc610:	e5832008 	str	r2, [r3, #8]
  3cc614:	e5992058 	ldr	r2, [r9, #88]
  3cc618:	e59d0050 	ldr	r0, [sp, #80]
  3cc61c:	e58d104c 	str	r1, [sp, #76]
  3cc620:	e282303c 	add	r3, r2, #60	; 0x3c
  3cc624:	e592103c 	ldr	r1, [r2, #60]
  3cc628:	e582003c 	str	r0, [r2, #60]
  3cc62c:	e58d1050 	str	r1, [sp, #80]
  3cc630:	e59d1054 	ldr	r1, [sp, #84]
  3cc634:	e5932004 	ldr	r2, [r3, #4]
  3cc638:	e5831004 	str	r1, [r3, #4]
  3cc63c:	e59d1058 	ldr	r1, [sp, #88]
  3cc640:	e58d2054 	str	r2, [sp, #84]
  3cc644:	e5932008 	ldr	r2, [r3, #8]
  3cc648:	e5831008 	str	r1, [r3, #8]
  3cc64c:	e59d0004 	ldr	r0, [sp, #4]
  3cc650:	e58d2058 	str	r2, [sp, #88]
  3cc654:	eb00a7f3 	bl	3f6628 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEENS2_4core10SAllocatorIS5_LNS2_6memory13E_MEMORY_HINTE0EEEED1Ev>
  3cc658:	e59d0050 	ldr	r0, [sp, #80]
  3cc65c:	e3500000 	cmp	r0, #0	; 0x0
  3cc660:	1affff60 	bne	3cc3e8 <_ZN11LevelObject11setLodNodesEv+0x1e8>
  3cc664:	eaffff61 	b	3cc3f0 <_ZN11LevelObject11setLodNodesEv+0x1f0>
  3cc668:	009891b8 	.word	0x009891b8
  3cc66c:	00983a64 	.word	0x00983a64
  3cc670:	00961468 	.word	0x00961468
