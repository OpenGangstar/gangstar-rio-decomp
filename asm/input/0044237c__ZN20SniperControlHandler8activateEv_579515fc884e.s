/* _ZN20SniperControlHandler8activateEv
 * SniperControlHandler::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9621
 * Address: 0x0044237c  Size: 0x224
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9621
 * Status: analysis listing
 */

0044237c <_ZN20SniperControlHandler8activateEv>:
  44237c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  442380:	e59f41e8 	ldr	r4, [pc, #488]	; 442570 <_ZN20SniperControlHandler8activateEv+0x1f4>
  442384:	e59f31e8 	ldr	r3, [pc, #488]	; 442574 <_ZN20SniperControlHandler8activateEv+0x1f8>
  442388:	e24dd040 	sub	sp, sp, #64	; 0x40
  44238c:	e08f4004 	add	r4, pc, r4
  442390:	e1a07000 	mov	r7, r0
  442394:	e7946003 	ldr	r6, [r4, r3]
  442398:	e5965000 	ldr	r5, [r6]
  44239c:	e3550000 	cmp	r5, #0	; 0x0
  4423a0:	0a000064 	beq	442538 <_ZN20SniperControlHandler8activateEv+0x1bc>
  4423a4:	eb0400cb 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  4423a8:	e2506000 	subs	r6, r0, #0	; 0x0
  4423ac:	1a000052 	bne	4424fc <_ZN20SniperControlHandler8activateEv+0x180>
  4423b0:	eef77a00 	fconsts	s15, #112
  4423b4:	e59f21bc 	ldr	r2, [pc, #444]	; 442578 <_ZN20SniperControlHandler8activateEv+0x1fc>
  4423b8:	e28d8018 	add	r8, sp, #24	; 0x18
  4423bc:	e3a0c001 	mov	ip, #1	; 0x1
  4423c0:	e08f2002 	add	r2, pc, r2
  4423c4:	e5c5c13c 	strb	ip, [r5, #316]
  4423c8:	e1a00008 	mov	r0, r8
  4423cc:	e1a01005 	mov	r1, r5
  4423d0:	e1a03006 	mov	r3, r6
  4423d4:	ed9f7a64 	flds	s14, [pc, #400]
  4423d8:	e58dc00c 	str	ip, [sp, #12]
  4423dc:	ed8d7a02 	fsts	s14, [sp, #8]
  4423e0:	e58d6000 	str	r6, [sp]
  4423e4:	e58d6014 	str	r6, [sp, #20]
  4423e8:	edcd7a04 	fsts	s15, [sp, #16]
  4423ec:	edcd7a01 	fsts	s15, [sp, #4]
  4423f0:	eb03fb11 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  4423f4:	e5c5613c 	strb	r6, [r5, #316]
  4423f8:	e1a00008 	mov	r0, r8
  4423fc:	eb1358fd 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  442400:	e59f3174 	ldr	r3, [pc, #372]	; 44257c <_ZN20SniperControlHandler8activateEv+0x200>
  442404:	e7946003 	ldr	r6, [r4, r3]
  442408:	e5963000 	ldr	r3, [r6]
  44240c:	e3130001 	tst	r3, #1	; 0x1
  442410:	0a000028 	beq	4424b8 <_ZN20SniperControlHandler8activateEv+0x13c>
  442414:	e59f5164 	ldr	r5, [pc, #356]	; 442580 <_ZN20SniperControlHandler8activateEv+0x204>
  442418:	e7940005 	ldr	r0, [r4, r5]
  44241c:	ebff7fd6 	bl	42237c <_ZN11CHudManager7snipingEv>
  442420:	e59f315c 	ldr	r3, [pc, #348]	; 442584 <_ZN20SniperControlHandler8activateEv+0x208>
  442424:	e7946003 	ldr	r6, [r4, r3]
  442428:	e5963000 	ldr	r3, [r6]
  44242c:	e3130001 	tst	r3, #1	; 0x1
  442430:	0a00000f 	beq	442474 <_ZN20SniperControlHandler8activateEv+0xf8>
  442434:	e59f514c 	ldr	r5, [pc, #332]	; 442588 <_ZN20SniperControlHandler8activateEv+0x20c>
  442438:	e7944005 	ldr	r4, [r4, r5]
  44243c:	e1a02007 	mov	r2, r7
  442440:	e3a01007 	mov	r1, #7	; 0x7
  442444:	e1a00004 	mov	r0, r4
  442448:	eb061a74 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  44244c:	e1a02007 	mov	r2, r7
  442450:	e1a00004 	mov	r0, r4
  442454:	e3a01008 	mov	r1, #8	; 0x8
  442458:	eb061a70 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  44245c:	e1a00004 	mov	r0, r4
  442460:	e1a02007 	mov	r2, r7
  442464:	e3a0100d 	mov	r1, #13	; 0xd
  442468:	eb061a6c 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  44246c:	e28dd040 	add	sp, sp, #64	; 0x40
  442470:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  442474:	e1a00006 	mov	r0, r6
  442478:	ebfcba8e 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  44247c:	e3500000 	cmp	r0, #0	; 0x0
  442480:	0affffeb 	beq	442434 <_ZN20SniperControlHandler8activateEv+0xb8>
  442484:	e59f50fc 	ldr	r5, [pc, #252]	; 442588 <_ZN20SniperControlHandler8activateEv+0x20c>
  442488:	e7948005 	ldr	r8, [r4, r5]
  44248c:	e1a00008 	mov	r0, r8
  442490:	eb061737 	bl	5c8174 <_ZN12EventManagerC1Ev>
  442494:	e1a00006 	mov	r0, r6
  442498:	ebfcbb34 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  44249c:	e59f30e8 	ldr	r3, [pc, #232]	; 44258c <_ZN20SniperControlHandler8activateEv+0x210>
  4424a0:	e1a00008 	mov	r0, r8
  4424a4:	e7941003 	ldr	r1, [r4, r3]
  4424a8:	e59f30e0 	ldr	r3, [pc, #224]	; 442590 <_ZN20SniperControlHandler8activateEv+0x214>
  4424ac:	e7942003 	ldr	r2, [r4, r3]
  4424b0:	ebfcb95a 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4424b4:	eaffffdf 	b	442438 <_ZN20SniperControlHandler8activateEv+0xbc>
  4424b8:	e1a00006 	mov	r0, r6
  4424bc:	ebfcba7d 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4424c0:	e3500000 	cmp	r0, #0	; 0x0
  4424c4:	0affffd2 	beq	442414 <_ZN20SniperControlHandler8activateEv+0x98>
  4424c8:	e59f50b0 	ldr	r5, [pc, #176]	; 442580 <_ZN20SniperControlHandler8activateEv+0x204>
  4424cc:	e7948005 	ldr	r8, [r4, r5]
  4424d0:	e1a00008 	mov	r0, r8
  4424d4:	ebff7787 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  4424d8:	e1a00006 	mov	r0, r6
  4424dc:	ebfcbb23 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4424e0:	e59f30ac 	ldr	r3, [pc, #172]	; 442594 <_ZN20SniperControlHandler8activateEv+0x218>
  4424e4:	e1a00008 	mov	r0, r8
  4424e8:	e7941003 	ldr	r1, [r4, r3]
  4424ec:	e59f309c 	ldr	r3, [pc, #156]	; 442590 <_ZN20SniperControlHandler8activateEv+0x214>
  4424f0:	e7942003 	ldr	r2, [r4, r3]
  4424f4:	ebfcb949 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4424f8:	eaffffc6 	b	442418 <_ZN20SniperControlHandler8activateEv+0x9c>
  4424fc:	e59f2094 	ldr	r2, [pc, #148]	; 442598 <_ZN20SniperControlHandler8activateEv+0x21c>
  442500:	e28d8040 	add	r8, sp, #64	; 0x40
  442504:	e3a03000 	mov	r3, #0	; 0x0
  442508:	e3e00000 	mvn	r0, #0	; 0x0
  44250c:	e3e01000 	mvn	r1, #0	; 0x0
  442510:	e58d3038 	str	r3, [sp, #56]
  442514:	e7942002 	ldr	r2, [r4, r2]
  442518:	e58d3028 	str	r3, [sp, #40]
  44251c:	e2822008 	add	r2, r2, #8	; 0x8
  442520:	e1cd02f0 	strd	r0, [sp, #32]
  442524:	e5282028 	str	r2, [r8, #-40]!
  442528:	e58d302c 	str	r3, [sp, #44]
  44252c:	e58d3030 	str	r3, [sp, #48]
  442530:	e58d3034 	str	r3, [sp, #52]
  442534:	eaffffaf 	b	4423f8 <_ZN20SniperControlHandler8activateEv+0x7c>
  442538:	eb133866 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  44253c:	e59f1058 	ldr	r1, [pc, #88]	; 44259c <_ZN20SniperControlHandler8activateEv+0x220>
  442540:	e30021df 	movw	r2, #479	; 0x1df
  442544:	e3a03001 	mov	r3, #1	; 0x1
  442548:	e08f1001 	add	r1, pc, r1
  44254c:	e1a08000 	mov	r8, r0
  442550:	e3a00f56 	mov	r0, #344	; 0x158
  442554:	ebfd2754 	bl	38c2ac <_Z11CustomAllocjPKcii>
  442558:	e1a01008 	mov	r1, r8
  44255c:	e1a05000 	mov	r5, r0
  442560:	eb03f82a 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  442564:	e5865000 	str	r5, [r6]
  442568:	eaffff8d 	b	4423a4 <_ZN20SniperControlHandler8activateEv+0x28>
  44256c:	00000000 	.word	0x00000000
  442570:	00a43118 	.word	0x00a43118
  442574:	00001ad4 	.word	0x00001ad4
  442578:	008f4414 	.word	0x008f4414
  44257c:	00002200 	.word	0x00002200
  442580:	00002558 	.word	0x00002558
  442584:	000045cc 	.word	0x000045cc
  442588:	000007b0 	.word	0x000007b0
  44258c:	000039e0 	.word	0x000039e0
  442590:	00001838 	.word	0x00001838
  442594:	00002714 	.word	0x00002714
  442598:	00002e28 	.word	0x00002e28
  44259c:	008e79f0 	.word	0x008e79f0
