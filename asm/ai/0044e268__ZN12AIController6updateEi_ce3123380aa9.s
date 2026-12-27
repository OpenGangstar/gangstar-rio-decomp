/* _ZN12AIController6updateEi
 * AIController::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8645
 * Address: 0x0044e268  Size: 0x434
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:AIController
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8645
 * Status: analysis listing
 */

0044e268 <_ZN12AIController6updateEi>:
  44e268:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44e26c:	e1a04000 	mov	r4, r0
  44e270:	e5900004 	ldr	r0, [r0, #4]
  44e274:	e3500000 	cmp	r0, #0	; 0x0
  44e278:	0a000050 	beq	44e3c0 <_ZN12AIController6updateEi+0x158>
  44e27c:	e5941000 	ldr	r1, [r4]
  44e280:	eb0004ce 	bl	44f5c0 <_ZNK8Behavior8canEnterEPK11LevelObject>
  44e284:	e3500000 	cmp	r0, #0	; 0x0
  44e288:	0a00004c 	beq	44e3c0 <_ZN12AIController6updateEi+0x158>
  44e28c:	e5947004 	ldr	r7, [r4, #4]
  44e290:	e3570000 	cmp	r7, #0	; 0x0
  44e294:	0a000049 	beq	44e3c0 <_ZN12AIController6updateEi+0x158>
  44e298:	e594c17c 	ldr	ip, [r4, #380]
  44e29c:	e35c0001 	cmp	ip, #1	; 0x1
  44e2a0:	e1a0000c 	mov	r0, ip
  44e2a4:	ca000046 	bgt	44e3c4 <_ZN12AIController6updateEi+0x15c>
  44e2a8:	e3a0505c 	mov	r5, #92	; 0x5c
  44e2ac:	e59430c0 	ldr	r3, [r4, #192]
  44e2b0:	e1530000 	cmp	r3, r0
  44e2b4:	da000005 	ble	44e2d0 <_ZN12AIController6updateEi+0x68>
  44e2b8:	e0030095 	mul	r3, r5, r0
  44e2bc:	e5942180 	ldr	r2, [r4, #384]
  44e2c0:	e0821003 	add	r1, r2, r3
  44e2c4:	e7922003 	ldr	r2, [r2, r3]
  44e2c8:	e1570002 	cmp	r7, r2
  44e2cc:	0a0000c3 	beq	44e5e0 <_ZN12AIController6updateEi+0x378>
  44e2d0:	e3a06000 	mov	r6, #0	; 0x0
  44e2d4:	e3a03001 	mov	r3, #1	; 0x1
  44e2d8:	e1a08006 	mov	r8, r6
  44e2dc:	e3570000 	cmp	r7, #0	; 0x0
  44e2e0:	03a03000 	moveq	r3, #0	; 0x0
  44e2e4:	12033001 	andne	r3, r3, #1	; 0x1
  44e2e8:	e3530000 	cmp	r3, #0	; 0x0
  44e2ec:	0a000083 	beq	44e500 <_ZN12AIController6updateEi+0x298>
  44e2f0:	e5943184 	ldr	r3, [r4, #388]
  44e2f4:	e0203095 	mla	r0, r5, r0, r3
  44e2f8:	e7903186 	ldr	r3, [r0, r6, lsl #3]
  44e2fc:	e1570003 	cmp	r7, r3
  44e300:	0a00001d 	beq	44e37c <_ZN12AIController6updateEi+0x114>
  44e304:	e5903058 	ldr	r3, [r0, #88]
  44e308:	e1560003 	cmp	r6, r3
  44e30c:	aa00000d 	bge	44e348 <_ZN12AIController6updateEi+0xe0>
  44e310:	ebffff4d 	bl	44e04c <_ZN12AIController8Decision3topEv>
  44e314:	e5941000 	ldr	r1, [r4]
  44e318:	e5900000 	ldr	r0, [r0]
  44e31c:	eb0004eb 	bl	44f6d0 <_ZNK8Behavior4exitEP11LevelObject>
  44e320:	e5943184 	ldr	r3, [r4, #388]
  44e324:	e594017c 	ldr	r0, [r4, #380]
  44e328:	e0203095 	mla	r0, r5, r0, r3
  44e32c:	ebffff4c 	bl	44e064 <_ZN12AIController8Decision3popEv>
  44e330:	e5943184 	ldr	r3, [r4, #388]
  44e334:	e594017c 	ldr	r0, [r4, #380]
  44e338:	e0203095 	mla	r0, r5, r0, r3
  44e33c:	e5903058 	ldr	r3, [r0, #88]
  44e340:	e1530006 	cmp	r3, r6
  44e344:	cafffff1 	bgt	44e310 <_ZN12AIController6updateEi+0xa8>
  44e348:	e3580000 	cmp	r8, #0	; 0x0
  44e34c:	0a000002 	beq	44e35c <_ZN12AIController6updateEi+0xf4>
  44e350:	e1a00008 	mov	r0, r8
  44e354:	e5941000 	ldr	r1, [r4]
  44e358:	eb000424 	bl	44f3f0 <_ZNK8Behavior5Child15applyTransitionEP11LevelObject>
  44e35c:	e1a00007 	mov	r0, r7
  44e360:	e5941000 	ldr	r1, [r4]
  44e364:	eb0004bf 	bl	44f668 <_ZNK8Behavior5enterEP11LevelObject>
  44e368:	e594017c 	ldr	r0, [r4, #380]
  44e36c:	e5943184 	ldr	r3, [r4, #388]
  44e370:	e1a01007 	mov	r1, r7
  44e374:	e0203095 	mla	r0, r5, r0, r3
  44e378:	ebffff48 	bl	44e0a0 <_ZN12AIController8Decision4pushEPK8Behavior>
  44e37c:	e1a00007 	mov	r0, r7
  44e380:	e5941000 	ldr	r1, [r4]
  44e384:	e3a02000 	mov	r2, #0	; 0x0
  44e388:	eb0004dd 	bl	44f704 <_ZNK8Behavior12resolveChildEPK11LevelObjecti>
  44e38c:	e2508000 	subs	r8, r0, #0	; 0x0
  44e390:	0a000058 	beq	44e4f8 <_ZN12AIController6updateEi+0x290>
  44e394:	e5987008 	ldr	r7, [r8, #8]
  44e398:	e2866001 	add	r6, r6, #1	; 0x1
  44e39c:	e356000a 	cmp	r6, #10	; 0xa
  44e3a0:	c3a03000 	movgt	r3, #0	; 0x0
  44e3a4:	d3a03001 	movle	r3, #1	; 0x1
  44e3a8:	e3570000 	cmp	r7, #0	; 0x0
  44e3ac:	03a03000 	moveq	r3, #0	; 0x0
  44e3b0:	e3530000 	cmp	r3, #0	; 0x0
  44e3b4:	0a000050 	beq	44e4fc <_ZN12AIController6updateEi+0x294>
  44e3b8:	e594017c 	ldr	r0, [r4, #380]
  44e3bc:	eaffffcb 	b	44e2f0 <_ZN12AIController6updateEi+0x88>
  44e3c0:	e594017c 	ldr	r0, [r4, #380]
  44e3c4:	e59410c0 	ldr	r1, [r4, #192]
  44e3c8:	e1510000 	cmp	r1, r0
  44e3cc:	e1a03001 	mov	r3, r1
  44e3d0:	c3a0505c 	movgt	r5, #92	; 0x5c
  44e3d4:	c5942180 	ldrgt	r2, [r4, #384]
  44e3d8:	ca00000b 	bgt	44e40c <_ZN12AIController6updateEi+0x1a4>
  44e3dc:	ea000014 	b	44e434 <_ZN12AIController6updateEi+0x1cc>
  44e3e0:	ebffff19 	bl	44e04c <_ZN12AIController8Decision3topEv>
  44e3e4:	e5941000 	ldr	r1, [r4]
  44e3e8:	e5900000 	ldr	r0, [r0]
  44e3ec:	eb0004b7 	bl	44f6d0 <_ZNK8Behavior4exitEP11LevelObject>
  44e3f0:	e59400c0 	ldr	r0, [r4, #192]
  44e3f4:	e5943180 	ldr	r3, [r4, #384]
  44e3f8:	e2400001 	sub	r0, r0, #1	; 0x1
  44e3fc:	e0203095 	mla	r0, r5, r0, r3
  44e400:	ebffff17 	bl	44e064 <_ZN12AIController8Decision3popEv>
  44e404:	e59410c0 	ldr	r1, [r4, #192]
  44e408:	e5942180 	ldr	r2, [r4, #384]
  44e40c:	e2413001 	sub	r3, r1, #1	; 0x1
  44e410:	e0202395 	mla	r0, r5, r3, r2
  44e414:	e5901058 	ldr	r1, [r0, #88]
  44e418:	e3510000 	cmp	r1, #0	; 0x0
  44e41c:	1affffef 	bne	44e3e0 <_ZN12AIController6updateEi+0x178>
  44e420:	e594017c 	ldr	r0, [r4, #380]
  44e424:	e1a01003 	mov	r1, r3
  44e428:	e58430c0 	str	r3, [r4, #192]
  44e42c:	e1500003 	cmp	r0, r3
  44e430:	bafffff5 	blt	44e40c <_ZN12AIController6updateEi+0x1a4>
  44e434:	e3530000 	cmp	r3, #0	; 0x0
  44e438:	13a0505c 	movne	r5, #92	; 0x5c
  44e43c:	15942180 	ldrne	r2, [r4, #384]
  44e440:	1a000003 	bne	44e454 <_ZN12AIController6updateEi+0x1ec>
  44e444:	ea00000a 	b	44e474 <_ZN12AIController6updateEi+0x20c>
  44e448:	ebffff05 	bl	44e064 <_ZN12AIController8Decision3popEv>
  44e44c:	e59430c0 	ldr	r3, [r4, #192]
  44e450:	e5942180 	ldr	r2, [r4, #384]
  44e454:	e2433001 	sub	r3, r3, #1	; 0x1
  44e458:	e0202395 	mla	r0, r5, r3, r2
  44e45c:	e5901058 	ldr	r1, [r0, #88]
  44e460:	e3510000 	cmp	r1, #0	; 0x0
  44e464:	1afffff7 	bne	44e448 <_ZN12AIController6updateEi+0x1e0>
  44e468:	e3530000 	cmp	r3, #0	; 0x0
  44e46c:	e58430c0 	str	r3, [r4, #192]
  44e470:	1afffff7 	bne	44e454 <_ZN12AIController6updateEi+0x1ec>
  44e474:	e594c17c 	ldr	ip, [r4, #380]
  44e478:	e35c0000 	cmp	ip, #0	; 0x0
  44e47c:	c3a06000 	movgt	r6, #0	; 0x0
  44e480:	d5943184 	ldrle	r3, [r4, #388]
  44e484:	c1a07006 	movgt	r7, r6
  44e488:	c5943184 	ldrgt	r3, [r4, #388]
  44e48c:	da000012 	ble	44e4dc <_ZN12AIController6updateEi+0x274>
  44e490:	e0832006 	add	r2, r3, r6
  44e494:	e5921058 	ldr	r1, [r2, #88]
  44e498:	e3510000 	cmp	r1, #0	; 0x0
  44e49c:	c3a05000 	movgt	r5, #0	; 0x0
  44e4a0:	da000009 	ble	44e4cc <_ZN12AIController6updateEi+0x264>
  44e4a4:	e7920185 	ldr	r0, [r2, r5, lsl #3]
  44e4a8:	e2855001 	add	r5, r5, #1	; 0x1
  44e4ac:	e5941000 	ldr	r1, [r4]
  44e4b0:	eb000479 	bl	44f69c <_ZNK8Behavior6updateEP11LevelObject>
  44e4b4:	e5943184 	ldr	r3, [r4, #388]
  44e4b8:	e0832006 	add	r2, r3, r6
  44e4bc:	e5921058 	ldr	r1, [r2, #88]
  44e4c0:	e1510005 	cmp	r1, r5
  44e4c4:	cafffff6 	bgt	44e4a4 <_ZN12AIController6updateEi+0x23c>
  44e4c8:	e594c17c 	ldr	ip, [r4, #380]
  44e4cc:	e2877001 	add	r7, r7, #1	; 0x1
  44e4d0:	e286605c 	add	r6, r6, #92	; 0x5c
  44e4d4:	e15c0007 	cmp	ip, r7
  44e4d8:	caffffec 	bgt	44e490 <_ZN12AIController6updateEi+0x228>
  44e4dc:	e5942180 	ldr	r2, [r4, #384]
  44e4e0:	e3a01000 	mov	r1, #0	; 0x0
  44e4e4:	e5843180 	str	r3, [r4, #384]
  44e4e8:	e584117c 	str	r1, [r4, #380]
  44e4ec:	e5842184 	str	r2, [r4, #388]
  44e4f0:	e584c0c0 	str	ip, [r4, #192]
  44e4f4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  44e4f8:	e2866001 	add	r6, r6, #1	; 0x1
  44e4fc:	e594c17c 	ldr	ip, [r4, #380]
  44e500:	e5943184 	ldr	r3, [r4, #388]
  44e504:	e0203c95 	mla	r0, r5, ip, r3
  44e508:	e5902058 	ldr	r2, [r0, #88]
  44e50c:	e1560002 	cmp	r6, r2
  44e510:	aa00000d 	bge	44e54c <_ZN12AIController6updateEi+0x2e4>
  44e514:	ebfffecc 	bl	44e04c <_ZN12AIController8Decision3topEv>
  44e518:	e5941000 	ldr	r1, [r4]
  44e51c:	e5900000 	ldr	r0, [r0]
  44e520:	eb00046a 	bl	44f6d0 <_ZNK8Behavior4exitEP11LevelObject>
  44e524:	e5943184 	ldr	r3, [r4, #388]
  44e528:	e594017c 	ldr	r0, [r4, #380]
  44e52c:	e0203095 	mla	r0, r5, r0, r3
  44e530:	ebfffecb 	bl	44e064 <_ZN12AIController8Decision3popEv>
  44e534:	e5943184 	ldr	r3, [r4, #388]
  44e538:	e594c17c 	ldr	ip, [r4, #380]
  44e53c:	e0203c95 	mla	r0, r5, ip, r3
  44e540:	e5902058 	ldr	r2, [r0, #88]
  44e544:	e1520006 	cmp	r2, r6
  44e548:	cafffff1 	bgt	44e514 <_ZN12AIController6updateEi+0x2ac>
  44e54c:	e2426001 	sub	r6, r2, #1	; 0x1
  44e550:	e3560000 	cmp	r6, #0	; 0x0
  44e554:	da00001e 	ble	44e5d4 <_ZN12AIController6updateEi+0x36c>
  44e558:	e0233c95 	mla	r3, r5, ip, r3
  44e55c:	e5941000 	ldr	r1, [r4]
  44e560:	e3a02001 	mov	r2, #1	; 0x1
  44e564:	e7930186 	ldr	r0, [r3, r6, lsl #3]
  44e568:	eb000465 	bl	44f704 <_ZNK8Behavior12resolveChildEPK11LevelObjecti>
  44e56c:	e2566001 	subs	r6, r6, #1	; 0x1
  44e570:	0a000014 	beq	44e5c8 <_ZN12AIController6updateEi+0x360>
  44e574:	e3500000 	cmp	r0, #0	; 0x0
  44e578:	0a000009 	beq	44e5a4 <_ZN12AIController6updateEi+0x33c>
  44e57c:	e5907008 	ldr	r7, [r0, #8]
  44e580:	e594c17c 	ldr	ip, [r4, #380]
  44e584:	e3570000 	cmp	r7, #0	; 0x0
  44e588:	e28c0001 	add	r0, ip, #1	; 0x1
  44e58c:	e584017c 	str	r0, [r4, #380]
  44e590:	e1a0c000 	mov	ip, r0
  44e594:	0affff8a 	beq	44e3c4 <_ZN12AIController6updateEi+0x15c>
  44e598:	e3500001 	cmp	r0, #1	; 0x1
  44e59c:	caffff88 	bgt	44e3c4 <_ZN12AIController6updateEi+0x15c>
  44e5a0:	eaffff41 	b	44e2ac <_ZN12AIController6updateEi+0x44>
  44e5a4:	e5943184 	ldr	r3, [r4, #388]
  44e5a8:	e3a02001 	mov	r2, #1	; 0x1
  44e5ac:	e594c17c 	ldr	ip, [r4, #380]
  44e5b0:	e5941000 	ldr	r1, [r4]
  44e5b4:	e0233c95 	mla	r3, r5, ip, r3
  44e5b8:	e7930186 	ldr	r0, [r3, r6, lsl #3]
  44e5bc:	eb000450 	bl	44f704 <_ZNK8Behavior12resolveChildEPK11LevelObjecti>
  44e5c0:	e2566001 	subs	r6, r6, #1	; 0x1
  44e5c4:	1affffea 	bne	44e574 <_ZN12AIController6updateEi+0x30c>
  44e5c8:	e3500000 	cmp	r0, #0	; 0x0
  44e5cc:	1affffea 	bne	44e57c <_ZN12AIController6updateEi+0x314>
  44e5d0:	e594c17c 	ldr	ip, [r4, #380]
  44e5d4:	e28c0001 	add	r0, ip, #1	; 0x1
  44e5d8:	e584017c 	str	r0, [r4, #380]
  44e5dc:	eaffff78 	b	44e3c4 <_ZN12AIController6updateEi+0x15c>
  44e5e0:	e5940184 	ldr	r0, [r4, #388]
  44e5e4:	e3a0205c 	mov	r2, #92	; 0x5c
  44e5e8:	e0800003 	add	r0, r0, r3
  44e5ec:	ebfc8a70 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  44e5f0:	e594c17c 	ldr	ip, [r4, #380]
  44e5f4:	e5943184 	ldr	r3, [r4, #388]
  44e5f8:	e0223c95 	mla	r2, r5, ip, r3
  44e5fc:	e5926058 	ldr	r6, [r2, #88]
  44e600:	e3560000 	cmp	r6, #0	; 0x0
  44e604:	ca000004 	bgt	44e61c <_ZN12AIController6updateEi+0x3b4>
  44e608:	ea000021 	b	44e694 <_ZN12AIController6updateEi+0x42c>
  44e60c:	e3560000 	cmp	r6, #0	; 0x0
  44e610:	0a000019 	beq	44e67c <_ZN12AIController6updateEi+0x414>
  44e614:	e594c17c 	ldr	ip, [r4, #380]
  44e618:	e5943184 	ldr	r3, [r4, #388]
  44e61c:	e0233c95 	mla	r3, r5, ip, r3
  44e620:	e2466001 	sub	r6, r6, #1	; 0x1
  44e624:	e5941000 	ldr	r1, [r4]
  44e628:	e7938186 	ldr	r8, [r3, r6, lsl #3]
  44e62c:	e1a00008 	mov	r0, r8
  44e630:	eb0003f7 	bl	44f614 <_ZNK8Behavior7canExitEPK11LevelObject>
  44e634:	e3500000 	cmp	r0, #0	; 0x0
  44e638:	1afffff3 	bne	44e60c <_ZN12AIController6updateEi+0x3a4>
  44e63c:	e2866001 	add	r6, r6, #1	; 0x1
  44e640:	e3560000 	cmp	r6, #0	; 0x0
  44e644:	0a00000c 	beq	44e67c <_ZN12AIController6updateEi+0x414>
  44e648:	e1a00008 	mov	r0, r8
  44e64c:	e5941000 	ldr	r1, [r4]
  44e650:	e3a02000 	mov	r2, #0	; 0x0
  44e654:	eb00042a 	bl	44f704 <_ZNK8Behavior12resolveChildEPK11LevelObjecti>
  44e658:	e2508000 	subs	r8, r0, #0	; 0x0
  44e65c:	0affffa6 	beq	44e4fc <_ZN12AIController6updateEi+0x294>
  44e660:	e594c17c 	ldr	ip, [r4, #380]
  44e664:	e356000a 	cmp	r6, #10	; 0xa
  44e668:	c3a03000 	movgt	r3, #0	; 0x0
  44e66c:	d3a03001 	movle	r3, #1	; 0x1
  44e670:	e5987008 	ldr	r7, [r8, #8]
  44e674:	e1a0000c 	mov	r0, ip
  44e678:	eaffff17 	b	44e2dc <_ZN12AIController6updateEi+0x74>
  44e67c:	e594c17c 	ldr	ip, [r4, #380]
  44e680:	e3a06000 	mov	r6, #0	; 0x0
  44e684:	e3a03001 	mov	r3, #1	; 0x1
  44e688:	e1a08006 	mov	r8, r6
  44e68c:	e1a0000c 	mov	r0, ip
  44e690:	eaffff11 	b	44e2dc <_ZN12AIController6updateEi+0x74>
  44e694:	e3a08000 	mov	r8, #0	; 0x0
  44e698:	eaffffe8 	b	44e640 <_ZN12AIController6updateEi+0x3d8>
