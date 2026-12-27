/* _ZN8SpawnMgrC1Ev
 * SpawnMgr::SpawnMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8803
 * Address: 0x004bc46c  Size: 0x22c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8803
 * Status: analysis listing
 */

004bc46c <_ZN8SpawnMgrC1Ev>:
  4bc46c:	e92d0ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp}
  4bc470:	e1a02000 	mov	r2, r0
  4bc474:	e24dd008 	sub	sp, sp, #8	; 0x8
  4bc478:	e2804060 	add	r4, r0, #96	; 0x60
  4bc47c:	e280900c 	add	r9, r0, #12	; 0xc
  4bc480:	e280a018 	add	sl, r0, #24	; 0x18
  4bc484:	e2808024 	add	r8, r0, #36	; 0x24
  4bc488:	e2807030 	add	r7, r0, #48	; 0x30
  4bc48c:	e280603c 	add	r6, r0, #60	; 0x3c
  4bc490:	e2805054 	add	r5, r0, #84	; 0x54
  4bc494:	e280b06c 	add	fp, r0, #108	; 0x6c
  4bc498:	e3a01000 	mov	r1, #0	; 0x0
  4bc49c:	e2803078 	add	r3, r0, #120	; 0x78
  4bc4a0:	e58d3004 	str	r3, [sp, #4]
  4bc4a4:	e2803084 	add	r3, r0, #132	; 0x84
  4bc4a8:	e58d3000 	str	r3, [sp]
  4bc4ac:	e5821000 	str	r1, [r2]
  4bc4b0:	e1a0c001 	mov	ip, r1
  4bc4b4:	e5821004 	str	r1, [r2, #4]
  4bc4b8:	e28000a0 	add	r0, r0, #160	; 0xa0
  4bc4bc:	e5821008 	str	r1, [r2, #8]
  4bc4c0:	e1a03001 	mov	r3, r1
  4bc4c4:	e582100c 	str	r1, [r2, #12]
  4bc4c8:	e5891008 	str	r1, [r9, #8]
  4bc4cc:	e5891004 	str	r1, [r9, #4]
  4bc4d0:	e5821018 	str	r1, [r2, #24]
  4bc4d4:	e58a1008 	str	r1, [sl, #8]
  4bc4d8:	e58a1004 	str	r1, [sl, #4]
  4bc4dc:	e5821024 	str	r1, [r2, #36]
  4bc4e0:	e5881008 	str	r1, [r8, #8]
  4bc4e4:	e5881004 	str	r1, [r8, #4]
  4bc4e8:	e5821030 	str	r1, [r2, #48]
  4bc4ec:	e5871008 	str	r1, [r7, #8]
  4bc4f0:	e5871004 	str	r1, [r7, #4]
  4bc4f4:	e582103c 	str	r1, [r2, #60]
  4bc4f8:	e5861008 	str	r1, [r6, #8]
  4bc4fc:	e5861004 	str	r1, [r6, #4]
  4bc500:	e5821048 	str	r1, [r2, #72]
  4bc504:	e582104c 	str	r1, [r2, #76]
  4bc508:	e5821050 	str	r1, [r2, #80]
  4bc50c:	e5821054 	str	r1, [r2, #84]
  4bc510:	e5851008 	str	r1, [r5, #8]
  4bc514:	e5851004 	str	r1, [r5, #4]
  4bc518:	e5821060 	str	r1, [r2, #96]
  4bc51c:	e5841008 	str	r1, [r4, #8]
  4bc520:	e5841004 	str	r1, [r4, #4]
  4bc524:	e582106c 	str	r1, [r2, #108]
  4bc528:	e58b1008 	str	r1, [fp, #8]
  4bc52c:	e58b1004 	str	r1, [fp, #4]
  4bc530:	e5821078 	str	r1, [r2, #120]
  4bc534:	e59d4004 	ldr	r4, [sp, #4]
  4bc538:	e5841008 	str	r1, [r4, #8]
  4bc53c:	e5841004 	str	r1, [r4, #4]
  4bc540:	e5821084 	str	r1, [r2, #132]
  4bc544:	e59d4000 	ldr	r4, [sp]
  4bc548:	e5841008 	str	r1, [r4, #8]
  4bc54c:	e5841004 	str	r1, [r4, #4]
  4bc550:	e3a04001 	mov	r4, #1	; 0x1
  4bc554:	e5821090 	str	r1, [r2, #144]
  4bc558:	e5c2409c 	strb	r4, [r2, #156]
  4bc55c:	e5821098 	str	r1, [r2, #152]
  4bc560:	e5c2109d 	strb	r1, [r2, #157]
  4bc564:	e28cc038 	add	ip, ip, #56	; 0x38
  4bc568:	e5803008 	str	r3, [r0, #8]
  4bc56c:	e35c0a0e 	cmp	ip, #57344	; 0xe000
  4bc570:	e580300c 	str	r3, [r0, #12]
  4bc574:	e5803010 	str	r3, [r0, #16]
  4bc578:	e5803014 	str	r3, [r0, #20]
  4bc57c:	e5803018 	str	r3, [r0, #24]
  4bc580:	e580301c 	str	r3, [r0, #28]
  4bc584:	e2800038 	add	r0, r0, #56	; 0x38
  4bc588:	1afffff5 	bne	4bc564 <_ZN8SpawnMgrC1Ev+0xf8>
  4bc58c:	e30e10a0 	movw	r1, #57504	; 0xe0a0
  4bc590:	e30ec10c 	movw	ip, #57612	; 0xe10c
  4bc594:	e1a00002 	mov	r0, r2
  4bc598:	e7823001 	str	r3, [r2, r1]
  4bc59c:	e30e10a4 	movw	r1, #57508	; 0xe0a4
  4bc5a0:	e7823001 	str	r3, [r2, r1]
  4bc5a4:	e30e1121 	movw	r1, #57633	; 0xe121
  4bc5a8:	e7c23001 	strb	r3, [r2, r1]
  4bc5ac:	e3e01000 	mvn	r1, #0	; 0x0
  4bc5b0:	e782100c 	str	r1, [r2, ip]
  4bc5b4:	e30ec0a8 	movw	ip, #57512	; 0xe0a8
  4bc5b8:	e782300c 	str	r3, [r2, ip]
  4bc5bc:	e30ec0ac 	movw	ip, #57516	; 0xe0ac
  4bc5c0:	e782300c 	str	r3, [r2, ip]
  4bc5c4:	e30ec0b0 	movw	ip, #57520	; 0xe0b0
  4bc5c8:	e782300c 	str	r3, [r2, ip]
  4bc5cc:	e30ec0b4 	movw	ip, #57524	; 0xe0b4
  4bc5d0:	e782300c 	str	r3, [r2, ip]
  4bc5d4:	e30ec0b8 	movw	ip, #57528	; 0xe0b8
  4bc5d8:	e782300c 	str	r3, [r2, ip]
  4bc5dc:	e30ec0bc 	movw	ip, #57532	; 0xe0bc
  4bc5e0:	e782300c 	str	r3, [r2, ip]
  4bc5e4:	e30ec0c0 	movw	ip, #57536	; 0xe0c0
  4bc5e8:	e782300c 	str	r3, [r2, ip]
  4bc5ec:	e30ec0c4 	movw	ip, #57540	; 0xe0c4
  4bc5f0:	e782300c 	str	r3, [r2, ip]
  4bc5f4:	e30ec0c8 	movw	ip, #57544	; 0xe0c8
  4bc5f8:	e782300c 	str	r3, [r2, ip]
  4bc5fc:	e30ec0cc 	movw	ip, #57548	; 0xe0cc
  4bc600:	e782300c 	str	r3, [r2, ip]
  4bc604:	e30ec0d0 	movw	ip, #57552	; 0xe0d0
  4bc608:	e782300c 	str	r3, [r2, ip]
  4bc60c:	e30ec0d4 	movw	ip, #57556	; 0xe0d4
  4bc610:	e782300c 	str	r3, [r2, ip]
  4bc614:	e30ec0d8 	movw	ip, #57560	; 0xe0d8
  4bc618:	e782300c 	str	r3, [r2, ip]
  4bc61c:	e30ec0dc 	movw	ip, #57564	; 0xe0dc
  4bc620:	e782300c 	str	r3, [r2, ip]
  4bc624:	e30ec0e0 	movw	ip, #57568	; 0xe0e0
  4bc628:	e782300c 	str	r3, [r2, ip]
  4bc62c:	e30ec0e4 	movw	ip, #57572	; 0xe0e4
  4bc630:	e782300c 	str	r3, [r2, ip]
  4bc634:	e30ec0e8 	movw	ip, #57576	; 0xe0e8
  4bc638:	e782300c 	str	r3, [r2, ip]
  4bc63c:	e30ec0ec 	movw	ip, #57580	; 0xe0ec
  4bc640:	e782300c 	str	r3, [r2, ip]
  4bc644:	e30ec0f0 	movw	ip, #57584	; 0xe0f0
  4bc648:	e782300c 	str	r3, [r2, ip]
  4bc64c:	e30ec0f4 	movw	ip, #57588	; 0xe0f4
  4bc650:	e782300c 	str	r3, [r2, ip]
  4bc654:	e30ec0f8 	movw	ip, #57592	; 0xe0f8
  4bc658:	e782300c 	str	r3, [r2, ip]
  4bc65c:	e30ec0fc 	movw	ip, #57596	; 0xe0fc
  4bc660:	e782300c 	str	r3, [r2, ip]
  4bc664:	e3a0cce1 	mov	ip, #57600	; 0xe100
  4bc668:	e7c2300c 	strb	r3, [r2, ip]
  4bc66c:	e30ec104 	movw	ip, #57604	; 0xe104
  4bc670:	e782100c 	str	r1, [r2, ip]
  4bc674:	e30e1108 	movw	r1, #57608	; 0xe108
  4bc678:	e7823001 	str	r3, [r2, r1]
  4bc67c:	e30e111c 	movw	r1, #57628	; 0xe11c
  4bc680:	e7823001 	str	r3, [r2, r1]
  4bc684:	e30e1120 	movw	r1, #57632	; 0xe120
  4bc688:	e7c23001 	strb	r3, [r2, r1]
  4bc68c:	e28dd008 	add	sp, sp, #8	; 0x8
  4bc690:	e8bd0ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp}
  4bc694:	e12fff1e 	bx	lr
