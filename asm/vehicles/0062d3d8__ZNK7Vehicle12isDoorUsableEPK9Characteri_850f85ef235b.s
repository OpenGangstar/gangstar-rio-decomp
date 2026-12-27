/* _ZNK7Vehicle12isDoorUsableEPK9Characteri
 * Vehicle::isDoorUsable(Character const*, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30436
 * Address: 0x0062d3d8  Size: 0x4a8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 30436
 * Status: analysis listing
 */

0062d3d8 <_ZNK7Vehicle12isDoorUsableEPK9Characteri>:
  62d3d8:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  62d3dc:	e1a06001 	mov	r6, r1
  62d3e0:	e24dd014 	sub	sp, sp, #20	; 0x14
  62d3e4:	e1a01002 	mov	r1, r2
  62d3e8:	e1a04002 	mov	r4, r2
  62d3ec:	e1a05000 	mov	r5, r0
  62d3f0:	ebffffec 	bl	62d3a8 <_ZNK7Vehicle12isDoorLockedEi>
  62d3f4:	e2507000 	subs	r7, r0, #0	; 0x0
  62d3f8:	0a00000b 	beq	62d42c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x54>
  62d3fc:	e5d537ef 	ldrb	r3, [r5, #2031]
  62d400:	e3530000 	cmp	r3, #0	; 0x0
  62d404:	1a000002 	bne	62d414 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x3c>
  62d408:	e3a00000 	mov	r0, #0	; 0x0
  62d40c:	e28dd014 	add	sp, sp, #20	; 0x14
  62d410:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  62d414:	e59f043c 	ldr	r0, [pc, #1084]	; 62d858 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x480>
  62d418:	e1a01004 	mov	r1, r4
  62d41c:	e08f0000 	add	r0, pc, r0
  62d420:	eb0b5eb8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d424:	e3a00000 	mov	r0, #0	; 0x0
  62d428:	eafffff7 	b	62d40c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x34>
  62d42c:	e1a00006 	mov	r0, r6
  62d430:	ebfcf633 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  62d434:	e3500000 	cmp	r0, #0	; 0x0
  62d438:	1a00003d 	bne	62d534 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x15c>
  62d43c:	e30038b8 	movw	r3, #2232	; 0x8b8
  62d440:	e3a00502 	mov	r0, #8388608	; 0x800000
  62d444:	e3a01000 	mov	r1, #0	; 0x0
  62d448:	e18680d3 	ldrd	r8, [r6, r3]
  62d44c:	e0082000 	and	r2, r8, r0
  62d450:	e0093001 	and	r3, r9, r1
  62d454:	e3520502 	cmp	r2, #8388608	; 0x800000
  62d458:	0a000040 	beq	62d560 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x188>
  62d45c:	e1a00006 	mov	r0, r6
  62d460:	ebfcf627 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  62d464:	e3500000 	cmp	r0, #0	; 0x0
  62d468:	1a000002 	bne	62d478 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0xa0>
  62d46c:	e5963670 	ldr	r3, [r6, #1648]
  62d470:	e3130c01 	tst	r3, #256	; 0x100
  62d474:	1a000051 	bne	62d5c0 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x1e8>
  62d478:	e3540000 	cmp	r4, #0	; 0x0
  62d47c:	ba00005a 	blt	62d5ec <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x214>
  62d480:	e59537d4 	ldr	r3, [r5, #2004]
  62d484:	e1540003 	cmp	r4, r3
  62d488:	aa000057 	bge	62d5ec <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x214>
  62d48c:	e59537e8 	ldr	r3, [r5, #2024]
  62d490:	e3a0202c 	mov	r2, #44	; 0x2c
  62d494:	e0233492 	mla	r3, r2, r4, r3
  62d498:	e5931014 	ldr	r1, [r3, #20]
  62d49c:	e1a00005 	mov	r0, r5
  62d4a0:	ebffca50 	bl	61fde8 <_ZNK7Vehicle15getSeatOccupantEi>
  62d4a4:	e1560000 	cmp	r6, r0
  62d4a8:	13500000 	cmpne	r0, #0	; 0x0
  62d4ac:	e1a07000 	mov	r7, r0
  62d4b0:	0a00000a 	beq	62d4e0 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x108>
  62d4b4:	e1a00006 	mov	r0, r6
  62d4b8:	ebfcf611 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  62d4bc:	e3500000 	cmp	r0, #0	; 0x0
  62d4c0:	05963670 	ldreq	r3, [r6, #1648]
  62d4c4:	0a000060 	beq	62d64c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x274>
  62d4c8:	e5963670 	ldr	r3, [r6, #1648]
  62d4cc:	e3130002 	tst	r3, #2	; 0x2
  62d4d0:	0a00005d 	beq	62d64c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x274>
  62d4d4:	e5d73621 	ldrb	r3, [r7, #1569]
  62d4d8:	e3530000 	cmp	r3, #0	; 0x0
  62d4dc:	0a0000b7 	beq	62d7c0 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x3e8>
  62d4e0:	e1a00005 	mov	r0, r5
  62d4e4:	e1a01004 	mov	r1, r4
  62d4e8:	ebffffa2 	bl	62d378 <_ZNK7Vehicle11getDoorUserEi>
  62d4ec:	e1560000 	cmp	r6, r0
  62d4f0:	13500000 	cmpne	r0, #0	; 0x0
  62d4f4:	e1a07000 	mov	r7, r0
  62d4f8:	0a00003d 	beq	62d5f4 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x21c>
  62d4fc:	e1a00005 	mov	r0, r5
  62d500:	e1a01004 	mov	r1, r4
  62d504:	ebffdd57 	bl	624a68 <_ZNK7Vehicle13isDoorOpeningEi>
  62d508:	e3500000 	cmp	r0, #0	; 0x0
  62d50c:	0a000077 	beq	62d6f0 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x318>
  62d510:	e5d537ef 	ldrb	r3, [r5, #2031]
  62d514:	e3530000 	cmp	r3, #0	; 0x0
  62d518:	0affffba 	beq	62d408 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x30>
  62d51c:	e59f0338 	ldr	r0, [pc, #824]	; 62d85c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x484>
  62d520:	e1a01004 	mov	r1, r4
  62d524:	e08f0000 	add	r0, pc, r0
  62d528:	eb0b5e76 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d52c:	e3a00000 	mov	r0, #0	; 0x0
  62d530:	eaffffb5 	b	62d40c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x34>
  62d534:	e3540001 	cmp	r4, #1	; 0x1
  62d538:	9affffbf 	bls	62d43c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x64>
  62d53c:	e5d537ef 	ldrb	r3, [r5, #2031]
  62d540:	e3530000 	cmp	r3, #0	; 0x0
  62d544:	0affffaf 	beq	62d408 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x30>
  62d548:	e59f0310 	ldr	r0, [pc, #784]	; 62d860 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x488>
  62d54c:	e1a01004 	mov	r1, r4
  62d550:	e08f0000 	add	r0, pc, r0
  62d554:	eb0b5e6b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d558:	e1a00007 	mov	r0, r7
  62d55c:	eaffffaa 	b	62d40c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x34>
  62d560:	e3530000 	cmp	r3, #0	; 0x0
  62d564:	1affffbc 	bne	62d45c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x84>
  62d568:	e59537d0 	ldr	r3, [r5, #2000]
  62d56c:	e3530000 	cmp	r3, #0	; 0x0
  62d570:	d3e02000 	mvnle	r2, #0	; 0x0
  62d574:	c59527dc 	ldrgt	r2, [r5, #2012]
  62d578:	c5922008 	ldrgt	r2, [r2, #8]
  62d57c:	e1540002 	cmp	r4, r2
  62d580:	0affffb5 	beq	62d45c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x84>
  62d584:	e3530000 	cmp	r3, #0	; 0x0
  62d588:	d3e03000 	mvnle	r3, #0	; 0x0
  62d58c:	c59537dc 	ldrgt	r3, [r5, #2012]
  62d590:	c593300c 	ldrgt	r3, [r3, #12]
  62d594:	e1540003 	cmp	r4, r3
  62d598:	0affffaf 	beq	62d45c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x84>
  62d59c:	e5d537ef 	ldrb	r3, [r5, #2031]
  62d5a0:	e3530000 	cmp	r3, #0	; 0x0
  62d5a4:	0affff97 	beq	62d408 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x30>
  62d5a8:	e59f02b4 	ldr	r0, [pc, #692]	; 62d864 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x48c>
  62d5ac:	e1a01004 	mov	r1, r4
  62d5b0:	e08f0000 	add	r0, pc, r0
  62d5b4:	eb0b5e53 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d5b8:	e3a00000 	mov	r0, #0	; 0x0
  62d5bc:	eaffff92 	b	62d40c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x34>
  62d5c0:	e3540000 	cmp	r4, #0	; 0x0
  62d5c4:	0a000040 	beq	62d6cc <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x2f4>
  62d5c8:	e5d537ef 	ldrb	r3, [r5, #2031]
  62d5cc:	e3530000 	cmp	r3, #0	; 0x0
  62d5d0:	0affff8c 	beq	62d408 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x30>
  62d5d4:	e59f028c 	ldr	r0, [pc, #652]	; 62d868 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x490>
  62d5d8:	e1a01004 	mov	r1, r4
  62d5dc:	e08f0000 	add	r0, pc, r0
  62d5e0:	eb0b5e48 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d5e4:	e3a00000 	mov	r0, #0	; 0x0
  62d5e8:	eaffff87 	b	62d40c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x34>
  62d5ec:	e3e01000 	mvn	r1, #0	; 0x0
  62d5f0:	eaffffa9 	b	62d49c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0xc4>
  62d5f4:	e28d3010 	add	r3, sp, #16	; 0x10
  62d5f8:	e3a01000 	mov	r1, #0	; 0x0
  62d5fc:	e1a02006 	mov	r2, r6
  62d600:	e58d1000 	str	r1, [sp]
  62d604:	e1a00005 	mov	r0, r5
  62d608:	e5231004 	str	r1, [r3, #-4]!
  62d60c:	e1a01004 	mov	r1, r4
  62d610:	e595c000 	ldr	ip, [r5]
  62d614:	e1a0e00f 	mov	lr, pc
  62d618:	e59cf1c4 	ldr	pc, [ip, #452]
  62d61c:	e2507000 	subs	r7, r0, #0	; 0x0
  62d620:	13a00001 	movne	r0, #1	; 0x1
  62d624:	1affff78 	bne	62d40c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x34>
  62d628:	e5d537ef 	ldrb	r3, [r5, #2031]
  62d62c:	e3530000 	cmp	r3, #0	; 0x0
  62d630:	0affff74 	beq	62d408 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x30>
  62d634:	e59f0230 	ldr	r0, [pc, #560]	; 62d86c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x494>
  62d638:	e1a01004 	mov	r1, r4
  62d63c:	e08f0000 	add	r0, pc, r0
  62d640:	eb0b5e30 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d644:	e1a00007 	mov	r0, r7
  62d648:	eaffff6f 	b	62d40c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x34>
  62d64c:	e3130c01 	tst	r3, #256	; 0x100
  62d650:	1affff9f 	bne	62d4d4 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0xfc>
  62d654:	e5950050 	ldr	r0, [r5, #80]
  62d658:	ebfeb4e9 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  62d65c:	e3500000 	cmp	r0, #0	; 0x0
  62d660:	0a000002 	beq	62d670 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x298>
  62d664:	e5963670 	ldr	r3, [r6, #1648]
  62d668:	e3130010 	tst	r3, #16	; 0x10
  62d66c:	1affff98 	bne	62d4d4 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0xfc>
  62d670:	e3540000 	cmp	r4, #0	; 0x0
  62d674:	e5972708 	ldr	r2, [r7, #1800]
  62d678:	ba000011 	blt	62d6c4 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x2ec>
  62d67c:	e59537d4 	ldr	r3, [r5, #2004]
  62d680:	e1540003 	cmp	r4, r3
  62d684:	aa00000e 	bge	62d6c4 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x2ec>
  62d688:	e59537e8 	ldr	r3, [r5, #2024]
  62d68c:	e3a0102c 	mov	r1, #44	; 0x2c
  62d690:	e0233491 	mla	r3, r1, r4, r3
  62d694:	e5933014 	ldr	r3, [r3, #20]
  62d698:	e1520003 	cmp	r2, r3
  62d69c:	1affff8f 	bne	62d4e0 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x108>
  62d6a0:	e5d537ef 	ldrb	r3, [r5, #2031]
  62d6a4:	e3530000 	cmp	r3, #0	; 0x0
  62d6a8:	0affff56 	beq	62d408 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x30>
  62d6ac:	e59f01bc 	ldr	r0, [pc, #444]	; 62d870 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x498>
  62d6b0:	e1a01004 	mov	r1, r4
  62d6b4:	e08f0000 	add	r0, pc, r0
  62d6b8:	eb0b5e12 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d6bc:	e3a00000 	mov	r0, #0	; 0x0
  62d6c0:	eaffff51 	b	62d40c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x34>
  62d6c4:	e3e03000 	mvn	r3, #0	; 0x0
  62d6c8:	eafffff2 	b	62d698 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x2c0>
  62d6cc:	e1a00005 	mov	r0, r5
  62d6d0:	ebffeee7 	bl	629274 <_ZNK7Vehicle9isInWaterEv>
  62d6d4:	e3500000 	cmp	r0, #0	; 0x0
  62d6d8:	1affffba 	bne	62d5c8 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x1f0>
  62d6dc:	e1a00005 	mov	r0, r5
  62d6e0:	ebffeea2 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  62d6e4:	e3500000 	cmp	r0, #0	; 0x0
  62d6e8:	0affff64 	beq	62d480 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0xa8>
  62d6ec:	eaffffb5 	b	62d5c8 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x1f0>
  62d6f0:	e1a00005 	mov	r0, r5
  62d6f4:	e1a01004 	mov	r1, r4
  62d6f8:	ebffdcec 	bl	624ab0 <_ZNK7Vehicle13isDoorClosingEi>
  62d6fc:	e3500000 	cmp	r0, #0	; 0x0
  62d700:	1affff82 	bne	62d510 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x138>
  62d704:	e3540000 	cmp	r4, #0	; 0x0
  62d708:	1a000009 	bne	62d734 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x35c>
  62d70c:	e59537d0 	ldr	r3, [r5, #2000]
  62d710:	e3530000 	cmp	r3, #0	; 0x0
  62d714:	da000006 	ble	62d734 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x35c>
  62d718:	e59537dc 	ldr	r3, [r5, #2012]
  62d71c:	e5933000 	ldr	r3, [r3]
  62d720:	e3530000 	cmp	r3, #0	; 0x0
  62d724:	0a000002 	beq	62d734 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x35c>
  62d728:	e5d3361c 	ldrb	r3, [r3, #1564]
  62d72c:	e3530000 	cmp	r3, #0	; 0x0
  62d730:	1a000031 	bne	62d7fc <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x424>
  62d734:	e597383c 	ldr	r3, [r7, #2108]
  62d738:	e1550003 	cmp	r5, r3
  62d73c:	1affffac 	bne	62d5f4 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x21c>
  62d740:	e30038b8 	movw	r3, #2232	; 0x8b8
  62d744:	e3a08102 	mov	r8, #-2147483648	; 0x80000000
  62d748:	e3a09000 	mov	r9, #0	; 0x0
  62d74c:	e18700d3 	ldrd	r0, [r7, r3]
  62d750:	e0002008 	and	r2, r0, r8
  62d754:	e0013009 	and	r3, r1, r9
  62d758:	e3520102 	cmp	r2, #-2147483648	; 0x80000000
  62d75c:	0a00003a 	beq	62d84c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x474>
  62d760:	e3a08000 	mov	r8, #0	; 0x0
  62d764:	e3a09001 	mov	r9, #1	; 0x1
  62d768:	e0002008 	and	r2, r0, r8
  62d76c:	e0013009 	and	r3, r1, r9
  62d770:	e3520000 	cmp	r2, #0	; 0x0
  62d774:	1a000001 	bne	62d780 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x3a8>
  62d778:	e3530001 	cmp	r3, #1	; 0x1
  62d77c:	0a000006 	beq	62d79c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x3c4>
  62d780:	e5973670 	ldr	r3, [r7, #1648]
  62d784:	e3130002 	tst	r3, #2	; 0x2
  62d788:	0affff99 	beq	62d5f4 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x21c>
  62d78c:	e1a00007 	mov	r0, r7
  62d790:	ebf678a1 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  62d794:	e3500000 	cmp	r0, #0	; 0x0
  62d798:	0affff95 	beq	62d5f4 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x21c>
  62d79c:	e5d537ef 	ldrb	r3, [r5, #2031]
  62d7a0:	e3530000 	cmp	r3, #0	; 0x0
  62d7a4:	0affff17 	beq	62d408 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x30>
  62d7a8:	e59f00c4 	ldr	r0, [pc, #196]	; 62d874 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x49c>
  62d7ac:	e1a01004 	mov	r1, r4
  62d7b0:	e08f0000 	add	r0, pc, r0
  62d7b4:	eb0b5dd3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d7b8:	e3a00000 	mov	r0, #0	; 0x0
  62d7bc:	eaffff12 	b	62d40c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x34>
  62d7c0:	ebf58b43 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  62d7c4:	e59728d0 	ldr	r2, [r7, #2256]
  62d7c8:	e59618d0 	ldr	r1, [r6, #2256]
  62d7cc:	ebf97253 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  62d7d0:	e2507000 	subs	r7, r0, #0	; 0x0
  62d7d4:	1affff41 	bne	62d4e0 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x108>
  62d7d8:	e5d537ef 	ldrb	r3, [r5, #2031]
  62d7dc:	e3530000 	cmp	r3, #0	; 0x0
  62d7e0:	0affff08 	beq	62d408 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x30>
  62d7e4:	e59f008c 	ldr	r0, [pc, #140]	; 62d878 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x4a0>
  62d7e8:	e1a01004 	mov	r1, r4
  62d7ec:	e08f0000 	add	r0, pc, r0
  62d7f0:	eb0b5dc4 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d7f4:	e1a00007 	mov	r0, r7
  62d7f8:	eaffff03 	b	62d40c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x34>
  62d7fc:	ebf58b34 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  62d800:	e59537d0 	ldr	r3, [r5, #2000]
  62d804:	e59618d0 	ldr	r1, [r6, #2256]
  62d808:	e3530000 	cmp	r3, #0	; 0x0
  62d80c:	d1a03004 	movle	r3, r4
  62d810:	c59537dc 	ldrgt	r3, [r5, #2012]
  62d814:	c5933000 	ldrgt	r3, [r3]
  62d818:	e59328d0 	ldr	r2, [r3, #2256]
  62d81c:	ebf9723f 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  62d820:	e3500000 	cmp	r0, #0	; 0x0
  62d824:	0affffc2 	beq	62d734 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x35c>
  62d828:	e5d537ef 	ldrb	r3, [r5, #2031]
  62d82c:	e3530000 	cmp	r3, #0	; 0x0
  62d830:	0afffef4 	beq	62d408 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x30>
  62d834:	e59f0040 	ldr	r0, [pc, #64]	; 62d87c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x4a4>
  62d838:	e3a01000 	mov	r1, #0	; 0x0
  62d83c:	e08f0000 	add	r0, pc, r0
  62d840:	eb0b5db0 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  62d844:	e3a00000 	mov	r0, #0	; 0x0
  62d848:	eafffeef 	b	62d40c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x34>
  62d84c:	e3530000 	cmp	r3, #0	; 0x0
  62d850:	0affffd1 	beq	62d79c <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x3c4>
  62d854:	eaffffc1 	b	62d760 <_ZNK7Vehicle12isDoorUsableEPK9Characteri+0x388>
  62d858:	007282b4 	.word	0x007282b4
  62d85c:	00728268 	.word	0x00728268
  62d860:	00728194 	.word	0x00728194
  62d864:	00728154 	.word	0x00728154
  62d868:	00728148 	.word	0x00728148
  62d86c:	007281b0 	.word	0x007281b0
  62d870:	007280b8 	.word	0x007280b8
  62d874:	0072801c 	.word	0x0072801c
  62d878:	00727f5c 	.word	0x00727f5c
  62d87c:	00727f6c 	.word	0x00727f6c
