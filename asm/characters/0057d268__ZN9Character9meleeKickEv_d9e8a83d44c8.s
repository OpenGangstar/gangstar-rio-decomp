/* _ZN9Character9meleeKickEv
 * Character::meleeKick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 307
 * Address: 0x0057d268  Size: 0x2ac
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 307
 * Status: analysis listing
 */

0057d268 <_ZN9Character9meleeKickEv>:
  57d268:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  57d26c:	e24dd008 	sub	sp, sp, #8	; 0x8
  57d270:	e5903000 	ldr	r3, [r0]
  57d274:	e1a05000 	mov	r5, r0
  57d278:	e1a0e00f 	mov	lr, pc
  57d27c:	e593f144 	ldr	pc, [r3, #324]
  57d280:	e59f4274 	ldr	r4, [pc, #628]	; 57d4fc <_ZN9Character9meleeKickEv+0x294>
  57d284:	e08f4004 	add	r4, pc, r4
  57d288:	e3500000 	cmp	r0, #0	; 0x0
  57d28c:	0a000006 	beq	57d2ac <_ZN9Character9meleeKickEv+0x44>
  57d290:	e3a03000 	mov	r3, #0	; 0x0
  57d294:	e5c535ec 	strb	r3, [r5, #1516]
  57d298:	e58535f0 	str	r3, [r5, #1520]
  57d29c:	e3e03000 	mvn	r3, #0	; 0x0
  57d2a0:	e58535f4 	str	r3, [r5, #1524]
  57d2a4:	e28dd008 	add	sp, sp, #8	; 0x8
  57d2a8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  57d2ac:	e1a00005 	mov	r0, r5
  57d2b0:	ebffb693 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57d2b4:	e3500000 	cmp	r0, #0	; 0x0
  57d2b8:	1a00006b 	bne	57d46c <_ZN9Character9meleeKickEv+0x204>
  57d2bc:	e285006c 	add	r0, r5, #108	; 0x6c
  57d2c0:	e3a01077 	mov	r1, #119	; 0x77
  57d2c4:	ebfd402d 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57d2c8:	e3500000 	cmp	r0, #0	; 0x0
  57d2cc:	0a000002 	beq	57d2dc <_ZN9Character9meleeKickEv+0x74>
  57d2d0:	e5d5347e 	ldrb	r3, [r5, #1150]
  57d2d4:	e3530000 	cmp	r3, #0	; 0x0
  57d2d8:	0afffff1 	beq	57d2a4 <_ZN9Character9meleeKickEv+0x3c>
  57d2dc:	e59525f0 	ldr	r2, [r5, #1520]
  57d2e0:	e3520000 	cmp	r2, #0	; 0x0
  57d2e4:	da000003 	ble	57d2f8 <_ZN9Character9meleeKickEv+0x90>
  57d2e8:	e59535f4 	ldr	r3, [r5, #1524]
  57d2ec:	e3730001 	cmn	r3, #1	; 0x1
  57d2f0:	02422001 	subeq	r2, r2, #1	; 0x1
  57d2f4:	058525f0 	streq	r2, [r5, #1520]
  57d2f8:	e59f8200 	ldr	r8, [pc, #512]	; 57d500 <_ZN9Character9meleeKickEv+0x298>
  57d2fc:	e3a03000 	mov	r3, #0	; 0x0
  57d300:	e58535f4 	str	r3, [r5, #1524]
  57d304:	e7946008 	ldr	r6, [r4, r8]
  57d308:	e5967000 	ldr	r7, [r6]
  57d30c:	e1570003 	cmp	r7, r3
  57d310:	0a00006c 	beq	57d4c8 <_ZN9Character9meleeKickEv+0x260>
  57d314:	ebf7d073 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  57d318:	e2856070 	add	r6, r5, #112	; 0x70
  57d31c:	e1a01006 	mov	r1, r6
  57d320:	e3a02077 	mov	r2, #119	; 0x77
  57d324:	e1a03006 	mov	r3, r6
  57d328:	e080cfa0 	add	ip, r0, r0, lsr #31
  57d32c:	e20cc001 	and	ip, ip, #1	; 0x1
  57d330:	e04ccfa0 	sub	ip, ip, r0, lsr #31
  57d334:	e1a00007 	mov	r0, r7
  57d338:	e28cc084 	add	ip, ip, #132	; 0x84
  57d33c:	e58dc000 	str	ip, [sp]
  57d340:	eb01a1f2 	bl	5e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  57d344:	e7947008 	ldr	r7, [r4, r8]
  57d348:	e5970000 	ldr	r0, [r7]
  57d34c:	e3500000 	cmp	r0, #0	; 0x0
  57d350:	0a00004f 	beq	57d494 <_ZN9Character9meleeKickEv+0x22c>
  57d354:	e1a01006 	mov	r1, r6
  57d358:	e3a02077 	mov	r2, #119	; 0x77
  57d35c:	eb01a6bc 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57d360:	e3500000 	cmp	r0, #0	; 0x0
  57d364:	daffffce 	ble	57d2a4 <_ZN9Character9meleeKickEv+0x3c>
  57d368:	e59fc194 	ldr	ip, [pc, #404]	; 57d504 <_ZN9Character9meleeKickEv+0x29c>
  57d36c:	e3a03001 	mov	r3, #1	; 0x1
  57d370:	e1a00005 	mov	r0, r5
  57d374:	e3a01077 	mov	r1, #119	; 0x77
  57d378:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57d37c:	e3a06000 	mov	r6, #0	; 0x0
  57d380:	e794c00c 	ldr	ip, [r4, ip]
  57d384:	e58d6004 	str	r6, [sp, #4]
  57d388:	e58dc000 	str	ip, [sp]
  57d38c:	ebffe7bb 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57d390:	e5953960 	ldr	r3, [r5, #2400]
  57d394:	e1530006 	cmp	r3, r6
  57d398:	0affffc1 	beq	57d2a4 <_ZN9Character9meleeKickEv+0x3c>
  57d39c:	e1a01006 	mov	r1, r6
  57d3a0:	e1a00005 	mov	r0, r5
  57d3a4:	ebffb064 	bl	56953c <_ZNK9Character14isInMeleeRangeEP11LevelObject>
  57d3a8:	e1500006 	cmp	r0, r6
  57d3ac:	0affffbc 	beq	57d2a4 <_ZN9Character9meleeKickEv+0x3c>
  57d3b0:	e5953000 	ldr	r3, [r5]
  57d3b4:	e1a00005 	mov	r0, r5
  57d3b8:	e1a0e00f 	mov	lr, pc
  57d3bc:	e593f188 	ldr	pc, [r3, #392]
  57d3c0:	e5954960 	ldr	r4, [r5, #2400]
  57d3c4:	e3a01000 	mov	r1, #0	; 0x0
  57d3c8:	e3a00002 	mov	r0, #2	; 0x2
  57d3cc:	e594304c 	ldr	r3, [r4, #76]
  57d3d0:	e1c361d8 	ldrd	r6, [r3, #24]
  57d3d4:	e0062000 	and	r2, r6, r0
  57d3d8:	e0073001 	and	r3, r7, r1
  57d3dc:	e1921003 	orrs	r1, r2, r3
  57d3e0:	0a000005 	beq	57d3fc <_ZN9Character9meleeKickEv+0x194>
  57d3e4:	e5d4377d 	ldrb	r3, [r4, #1917]
  57d3e8:	e3530000 	cmp	r3, #0	; 0x0
  57d3ec:	1affffac 	bne	57d2a4 <_ZN9Character9meleeKickEv+0x3c>
  57d3f0:	e5d4377c 	ldrb	r3, [r4, #1916]
  57d3f4:	e3530000 	cmp	r3, #0	; 0x0
  57d3f8:	1affffa9 	bne	57d2a4 <_ZN9Character9meleeKickEv+0x3c>
  57d3fc:	e5942000 	ldr	r2, [r4]
  57d400:	e1a00005 	mov	r0, r5
  57d404:	e5953000 	ldr	r3, [r5]
  57d408:	e59260d0 	ldr	r6, [r2, #208]
  57d40c:	e1a0e00f 	mov	lr, pc
  57d410:	e593f164 	ldr	pc, [r3, #356]
  57d414:	e5953000 	ldr	r3, [r5]
  57d418:	e1a02000 	mov	r2, r0
  57d41c:	e1a00005 	mov	r0, r5
  57d420:	e59210e4 	ldr	r1, [r2, #228]
  57d424:	e59280e8 	ldr	r8, [r2, #232]
  57d428:	e0888001 	add	r8, r8, r1
  57d42c:	e1a0e00f 	mov	lr, pc
  57d430:	e593f164 	ldr	pc, [r3, #356]
  57d434:	e5953000 	ldr	r3, [r5]
  57d438:	e2688000 	rsb	r8, r8, #0	; 0x0
  57d43c:	e59070e0 	ldr	r7, [r0, #224]
  57d440:	e1a00005 	mov	r0, r5
  57d444:	e1a0e00f 	mov	lr, pc
  57d448:	e593f164 	ldr	pc, [r3, #356]
  57d44c:	e1a01008 	mov	r1, r8
  57d450:	e1a02007 	mov	r2, r7
  57d454:	e1a03005 	mov	r3, r5
  57d458:	e590c050 	ldr	ip, [r0, #80]
  57d45c:	e1a00004 	mov	r0, r4
  57d460:	e58dc000 	str	ip, [sp]
  57d464:	e12fff36 	blx	r6
  57d468:	eaffff8d 	b	57d2a4 <_ZN9Character9meleeKickEv+0x3c>
  57d46c:	e59f2094 	ldr	r2, [pc, #148]	; 57d508 <_ZN9Character9meleeKickEv+0x2a0>
  57d470:	e3073af4 	movw	r3, #31476	; 0x7af4
  57d474:	e3403001 	movt	r3, #1	; 0x1
  57d478:	e7942002 	ldr	r2, [r4, r2]
  57d47c:	e5922000 	ldr	r2, [r2]
  57d480:	e7920003 	ldr	r0, [r2, r3]
  57d484:	ebfb04b8 	bl	43e76c <_ZNK15CControlManager8isLockedEv>
  57d488:	e3500000 	cmp	r0, #0	; 0x0
  57d48c:	0affff8a 	beq	57d2bc <_ZN9Character9meleeKickEv+0x54>
  57d490:	eaffff7e 	b	57d290 <_ZN9Character9meleeKickEv+0x28>
  57d494:	e59f1070 	ldr	r1, [pc, #112]	; 57d50c <_ZN9Character9meleeKickEv+0x2a4>
  57d498:	e3a020c0 	mov	r2, #192	; 0xc0
  57d49c:	e3a03001 	mov	r3, #1	; 0x1
  57d4a0:	e3a0004c 	mov	r0, #76	; 0x4c
  57d4a4:	e08f1001 	add	r1, pc, r1
  57d4a8:	ebf83b7f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57d4ac:	e1a08000 	mov	r8, r0
  57d4b0:	eb01a100 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57d4b4:	e1a00008 	mov	r0, r8
  57d4b8:	e5878000 	str	r8, [r7]
  57d4bc:	eb01a14e 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57d4c0:	e5970000 	ldr	r0, [r7]
  57d4c4:	eaffffa2 	b	57d354 <_ZN9Character9meleeKickEv+0xec>
  57d4c8:	e59f1040 	ldr	r1, [pc, #64]	; 57d510 <_ZN9Character9meleeKickEv+0x2a8>
  57d4cc:	e3a020c0 	mov	r2, #192	; 0xc0
  57d4d0:	e3a03001 	mov	r3, #1	; 0x1
  57d4d4:	e3a0004c 	mov	r0, #76	; 0x4c
  57d4d8:	e08f1001 	add	r1, pc, r1
  57d4dc:	ebf83b72 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57d4e0:	e1a07000 	mov	r7, r0
  57d4e4:	eb01a0f3 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57d4e8:	e1a00007 	mov	r0, r7
  57d4ec:	e5867000 	str	r7, [r6]
  57d4f0:	eb01a141 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57d4f4:	e5967000 	ldr	r7, [r6]
  57d4f8:	eaffff85 	b	57d314 <_ZN9Character9meleeKickEv+0xac>
  57d4fc:	00908220 	.word	0x00908220
  57d500:	00004638 	.word	0x00004638
  57d504:	0000274c 	.word	0x0000274c
  57d508:	000047e0 	.word	0x000047e0
  57d50c:	007b9554 	.word	0x007b9554
  57d510:	007b9520 	.word	0x007b9520
