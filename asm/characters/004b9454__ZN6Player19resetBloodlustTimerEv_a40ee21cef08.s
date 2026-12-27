/* _ZN6Player19resetBloodlustTimerEv
 * Player::resetBloodlustTimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32505
 * Address: 0x004b9454  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 32505
 * Status: analysis listing
 */

004b9454 <_ZN6Player19resetBloodlustTimerEv>:
  4b9454:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4b9458:	e5903b40 	ldr	r3, [r0, #2880]
  4b945c:	e59f4168 	ldr	r4, [pc, #360]	; 4b95cc <_ZN6Player19resetBloodlustTimerEv+0x178>
  4b9460:	e24dd044 	sub	sp, sp, #68	; 0x44
  4b9464:	e3530ffa 	cmp	r3, #1000	; 0x3e8
  4b9468:	e1a05000 	mov	r5, r0
  4b946c:	e08f4004 	add	r4, pc, r4
  4b9470:	ba00001f 	blt	4b94f4 <_ZN6Player19resetBloodlustTimerEv+0xa0>
  4b9474:	e3013388 	movw	r3, #5000	; 0x1388
  4b9478:	e5853b40 	str	r3, [r5, #2880]
  4b947c:	e59f314c 	ldr	r3, [pc, #332]	; 4b95d0 <_ZN6Player19resetBloodlustTimerEv+0x17c>
  4b9480:	e7946003 	ldr	r6, [r4, r3]
  4b9484:	e5965000 	ldr	r5, [r6]
  4b9488:	e3550000 	cmp	r5, #0	; 0x0
  4b948c:	0a00002f 	beq	4b9550 <_ZN6Player19resetBloodlustTimerEv+0xfc>
  4b9490:	eb022490 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  4b9494:	e2506000 	subs	r6, r0, #0	; 0x0
  4b9498:	1a00003b 	bne	4b958c <_ZN6Player19resetBloodlustTimerEv+0x138>
  4b949c:	eef77a00 	fconsts	s15, #112
  4b94a0:	e59f212c 	ldr	r2, [pc, #300]	; 4b95d4 <_ZN6Player19resetBloodlustTimerEv+0x180>
  4b94a4:	e28d7018 	add	r7, sp, #24	; 0x18
  4b94a8:	e3a0c001 	mov	ip, #1	; 0x1
  4b94ac:	e08f2002 	add	r2, pc, r2
  4b94b0:	e5c5c13c 	strb	ip, [r5, #316]
  4b94b4:	e1a00007 	mov	r0, r7
  4b94b8:	e1a01005 	mov	r1, r5
  4b94bc:	e1a03006 	mov	r3, r6
  4b94c0:	ed9f7a40 	flds	s14, [pc, #256]
  4b94c4:	e58dc00c 	str	ip, [sp, #12]
  4b94c8:	ed8d7a02 	fsts	s14, [sp, #8]
  4b94cc:	e58d6000 	str	r6, [sp]
  4b94d0:	e58d6014 	str	r6, [sp, #20]
  4b94d4:	edcd7a04 	fsts	s15, [sp, #16]
  4b94d8:	edcd7a01 	fsts	s15, [sp, #4]
  4b94dc:	eb021ed6 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  4b94e0:	e5c5613c 	strb	r6, [r5, #316]
  4b94e4:	e1a00007 	mov	r0, r7
  4b94e8:	eb117cc2 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4b94ec:	e28dd044 	add	sp, sp, #68	; 0x44
  4b94f0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4b94f4:	e3a06000 	mov	r6, #0	; 0x0
  4b94f8:	e5c06b44 	strb	r6, [r0, #2884]
  4b94fc:	ebfb5d42 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b9500:	e590300c 	ldr	r3, [r0, #12]
  4b9504:	e1530006 	cmp	r3, r6
  4b9508:	0affffd9 	beq	4b9474 <_ZN6Player19resetBloodlustTimerEv+0x20>
  4b950c:	ebfb5d3e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4b9510:	e595cb40 	ldr	ip, [r5, #2880]
  4b9514:	e3063667 	movw	r3, #26215	; 0x6667
  4b9518:	e1a02006 	mov	r2, r6
  4b951c:	e3463666 	movt	r3, #26214	; 0x6666
  4b9520:	e1a01fcc 	asr	r1, ip, #31
  4b9524:	e0c3ec93 	smull	lr, r3, r3, ip
  4b9528:	e0611143 	rsb	r1, r1, r3, asr #2
  4b952c:	e590000c 	ldr	r0, [r0, #12]
  4b9530:	eb04195e 	bl	5bfab0 <_ZN14UnderlayLayout14enterBloodlustEib>
  4b9534:	e3013388 	movw	r3, #5000	; 0x1388
  4b9538:	e5853b40 	str	r3, [r5, #2880]
  4b953c:	e59f308c 	ldr	r3, [pc, #140]	; 4b95d0 <_ZN6Player19resetBloodlustTimerEv+0x17c>
  4b9540:	e7946003 	ldr	r6, [r4, r3]
  4b9544:	e5965000 	ldr	r5, [r6]
  4b9548:	e3550000 	cmp	r5, #0	; 0x0
  4b954c:	1affffcf 	bne	4b9490 <_ZN6Player19resetBloodlustTimerEv+0x3c>
  4b9550:	eb115c60 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4b9554:	e59f107c 	ldr	r1, [pc, #124]	; 4b95d8 <_ZN6Player19resetBloodlustTimerEv+0x184>
  4b9558:	e30021df 	movw	r2, #479	; 0x1df
  4b955c:	e3a03001 	mov	r3, #1	; 0x1
  4b9560:	e08f1001 	add	r1, pc, r1
  4b9564:	e1a07000 	mov	r7, r0
  4b9568:	e3a00f56 	mov	r0, #344	; 0x158
  4b956c:	ebfb4b4e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b9570:	e1a01007 	mov	r1, r7
  4b9574:	e1a05000 	mov	r5, r0
  4b9578:	eb021c24 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4b957c:	e5865000 	str	r5, [r6]
  4b9580:	eb022454 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  4b9584:	e2506000 	subs	r6, r0, #0	; 0x0
  4b9588:	0affffc3 	beq	4b949c <_ZN6Player19resetBloodlustTimerEv+0x48>
  4b958c:	e59f2048 	ldr	r2, [pc, #72]	; 4b95dc <_ZN6Player19resetBloodlustTimerEv+0x188>
  4b9590:	e28d7040 	add	r7, sp, #64	; 0x40
  4b9594:	e3a03000 	mov	r3, #0	; 0x0
  4b9598:	e3e00000 	mvn	r0, #0	; 0x0
  4b959c:	e3e01000 	mvn	r1, #0	; 0x0
  4b95a0:	e58d3038 	str	r3, [sp, #56]
  4b95a4:	e7942002 	ldr	r2, [r4, r2]
  4b95a8:	e58d3028 	str	r3, [sp, #40]
  4b95ac:	e2822008 	add	r2, r2, #8	; 0x8
  4b95b0:	e1cd02f0 	strd	r0, [sp, #32]
  4b95b4:	e5272028 	str	r2, [r7, #-40]!
  4b95b8:	e58d302c 	str	r3, [sp, #44]
  4b95bc:	e58d3030 	str	r3, [sp, #48]
  4b95c0:	e58d3034 	str	r3, [sp, #52]
  4b95c4:	eaffffc6 	b	4b94e4 <_ZN6Player19resetBloodlustTimerEv+0x90>
  4b95c8:	00000000 	.word	0x00000000
  4b95cc:	009cc038 	.word	0x009cc038
  4b95d0:	00001ad4 	.word	0x00001ad4
  4b95d4:	00881b94 	.word	0x00881b94
  4b95d8:	008709d8 	.word	0x008709d8
  4b95dc:	00002e28 	.word	0x00002e28
