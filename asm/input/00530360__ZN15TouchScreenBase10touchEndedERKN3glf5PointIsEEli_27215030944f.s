/* _ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli
 * TouchScreenBase::touchEnded(glf::Point<short> const&, long, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9488
 * Address: 0x00530360  Size: 0x2f8
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9488
 * Status: analysis listing
 */

00530360 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli>:
  530360:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  530364:	ed2d8b02 	vstmdb	sp!, {d8}
  530368:	e59f42a4 	ldr	r4, [pc, #676]	; 530614 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2b4>
  53036c:	e59f52a4 	ldr	r5, [pc, #676]	; 530618 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2b8>
  530370:	e1a07003 	mov	r7, r3
  530374:	e08f4004 	add	r4, pc, r4
  530378:	e1a08001 	mov	r8, r1
  53037c:	e59f1298 	ldr	r1, [pc, #664]	; 53061c <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2bc>
  530380:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  530384:	e7943005 	ldr	r3, [r4, r5]
  530388:	e1a0a002 	mov	sl, r2
  53038c:	e08f1001 	add	r1, pc, r1
  530390:	e1a06000 	mov	r6, r0
  530394:	e5933000 	ldr	r3, [r3]
  530398:	e58d3074 	str	r3, [sp, #116]
  53039c:	ebfffc7c 	bl	52f594 <_ZNK15TouchScreenBase6_traceEPKc>
  5303a0:	e2473001 	sub	r3, r7, #1	; 0x1
  5303a4:	e3530001 	cmp	r3, #1	; 0x1
  5303a8:	9a00000e 	bls	5303e8 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x88>
  5303ac:	e1a00006 	mov	r0, r6
  5303b0:	e1a01008 	mov	r1, r8
  5303b4:	e1a0200a 	mov	r2, sl
  5303b8:	e1a03007 	mov	r3, r7
  5303bc:	e596c000 	ldr	ip, [r6]
  5303c0:	e1a0e00f 	mov	lr, pc
  5303c4:	e59cf02c 	ldr	pc, [ip, #44]
  5303c8:	e7943005 	ldr	r3, [r4, r5]
  5303cc:	e59d2074 	ldr	r2, [sp, #116]
  5303d0:	e5933000 	ldr	r3, [r3]
  5303d4:	e1520003 	cmp	r2, r3
  5303d8:	1a00008b 	bne	53060c <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2ac>
  5303dc:	e28dd07c 	add	sp, sp, #124	; 0x7c
  5303e0:	ecbd8b02 	vldmia	sp!, {d8}
  5303e4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5303e8:	e3570001 	cmp	r7, #1	; 0x1
  5303ec:	1a000050 	bne	530534 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x1d4>
  5303f0:	e59f3228 	ldr	r3, [pc, #552]	; 530620 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2c0>
  5303f4:	e7943003 	ldr	r3, [r4, r3]
  5303f8:	e5d33000 	ldrb	r3, [r3]
  5303fc:	e3530000 	cmp	r3, #0	; 0x0
  530400:	1a000004 	bne	530418 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0xb8>
  530404:	e59f3218 	ldr	r3, [pc, #536]	; 530624 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2c4>
  530408:	e7943003 	ldr	r3, [r4, r3]
  53040c:	e5d36000 	ldrb	r6, [r3]
  530410:	e3560000 	cmp	r6, #0	; 0x0
  530414:	0a000020 	beq	53049c <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x13c>
  530418:	e1d830f2 	ldrsh	r3, [r8, #2]
  53041c:	e30f1da2 	movw	r1, #64930	; 0xfda2
  530420:	e28d6004 	add	r6, sp, #4	; 0x4
  530424:	e34f1fff 	movt	r1, #65535	; 0xffff
  530428:	e0631001 	rsb	r1, r3, r1
  53042c:	e1a00006 	mov	r0, r6
  530430:	ebffc6be 	bl	521f30 <_ZN7gameswf7ASValueC1Ei>
  530434:	e1d810f0 	ldrsh	r1, [r8]
  530438:	e286000c 	add	r0, r6, #12	; 0xc
  53043c:	ebffc6bb 	bl	521f30 <_ZN7gameswf7ASValueC1Ei>
  530440:	ebf98171 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  530444:	e5903018 	ldr	r3, [r0, #24]
  530448:	e3530000 	cmp	r3, #0	; 0x0
  53044c:	0a000045 	beq	530568 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x208>
  530450:	ebf9816d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  530454:	e28d7050 	add	r7, sp, #80	; 0x50
  530458:	e5903018 	ldr	r3, [r0, #24]
  53045c:	e1a00007 	mov	r0, r7
  530460:	e5931004 	ldr	r1, [r3, #4]
  530464:	eb13b7e7 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  530468:	e59f11b8 	ldr	r1, [pc, #440]	; 530628 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2c8>
  53046c:	e1a00007 	mov	r0, r7
  530470:	e1a02006 	mov	r2, r6
  530474:	e08f1001 	add	r1, pc, r1
  530478:	e3a03002 	mov	r3, #2	; 0x2
  53047c:	eb11a9aa 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  530480:	e1a00007 	mov	r0, r7
  530484:	eb11a557 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  530488:	e286000c 	add	r0, r6, #12	; 0xc
  53048c:	eb13a10d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  530490:	e1a00006 	mov	r0, r6
  530494:	eb13a10b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  530498:	eaffffca 	b	5303c8 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x68>
  53049c:	e59f3188 	ldr	r3, [pc, #392]	; 53062c <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2cc>
  5304a0:	e7947003 	ldr	r7, [r4, r3]
  5304a4:	e5973000 	ldr	r3, [r7]
  5304a8:	e1a00003 	mov	r0, r3
  5304ac:	e5933000 	ldr	r3, [r3]
  5304b0:	e1a0e00f 	mov	lr, pc
  5304b4:	e593f140 	ldr	pc, [r3, #320]
  5304b8:	e3500000 	cmp	r0, #0	; 0x0
  5304bc:	0a00003c 	beq	5305b4 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x254>
  5304c0:	e59f3168 	ldr	r3, [pc, #360]	; 530630 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2d0>
  5304c4:	ed9f8a51 	flds	s16, [pc, #324]
  5304c8:	e7940003 	ldr	r0, [r4, r3]
  5304cc:	e59f3160 	ldr	r3, [pc, #352]	; 530634 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2d4>
  5304d0:	e5806000 	str	r6, [r0]
  5304d4:	e7942003 	ldr	r2, [r4, r3]
  5304d8:	e59f3158 	ldr	r3, [pc, #344]	; 530638 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2d8>
  5304dc:	e5826000 	str	r6, [r2]
  5304e0:	e7941003 	ldr	r1, [r4, r3]
  5304e4:	e5973000 	ldr	r3, [r7]
  5304e8:	e5816000 	str	r6, [r1]
  5304ec:	e1a00003 	mov	r0, r3
  5304f0:	e5933000 	ldr	r3, [r3]
  5304f4:	e1a0e00f 	mov	lr, pc
  5304f8:	e593f140 	ldr	pc, [r3, #320]
  5304fc:	ed808a23 	fsts	s16, [r0, #140]
  530500:	e5973000 	ldr	r3, [r7]
  530504:	e1a00003 	mov	r0, r3
  530508:	e5933000 	ldr	r3, [r3]
  53050c:	e1a0e00f 	mov	lr, pc
  530510:	e593f140 	ldr	pc, [r3, #320]
  530514:	ed808a24 	fsts	s16, [r0, #144]
  530518:	e5973000 	ldr	r3, [r7]
  53051c:	e1a00003 	mov	r0, r3
  530520:	e5933000 	ldr	r3, [r3]
  530524:	e1a0e00f 	mov	lr, pc
  530528:	e593f140 	ldr	pc, [r3, #320]
  53052c:	ed808a25 	fsts	s16, [r0, #148]
  530530:	eaffffa4 	b	5303c8 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x68>
  530534:	ebf9696f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  530538:	e59f20fc 	ldr	r2, [pc, #252]	; 53063c <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2dc>
  53053c:	e3a03000 	mov	r3, #0	; 0x0
  530540:	e7941002 	ldr	r1, [r4, r2]
  530544:	e59f20f4 	ldr	r2, [pc, #244]	; 530640 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2e0>
  530548:	e7942002 	ldr	r2, [r4, r2]
  53054c:	e59000bc 	ldr	r0, [r0, #188]
  530550:	e5c0306a 	strb	r3, [r0, #106]
  530554:	e5823004 	str	r3, [r2, #4]
  530558:	e5813004 	str	r3, [r1, #4]
  53055c:	e5813000 	str	r3, [r1]
  530560:	e5823000 	str	r3, [r2]
  530564:	eaffff97 	b	5303c8 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x68>
  530568:	ebf98127 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  53056c:	e5903010 	ldr	r3, [r0, #16]
  530570:	e3530000 	cmp	r3, #0	; 0x0
  530574:	0affffc3 	beq	530488 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x128>
  530578:	ebf98123 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  53057c:	e28d702c 	add	r7, sp, #44	; 0x2c
  530580:	e5903010 	ldr	r3, [r0, #16]
  530584:	e1a00007 	mov	r0, r7
  530588:	e5931004 	ldr	r1, [r3, #4]
  53058c:	eb13b79d 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  530590:	e59f10ac 	ldr	r1, [pc, #172]	; 530644 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2e4>
  530594:	e1a00007 	mov	r0, r7
  530598:	e1a02006 	mov	r2, r6
  53059c:	e08f1001 	add	r1, pc, r1
  5305a0:	e3a03002 	mov	r3, #2	; 0x2
  5305a4:	eb11a960 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5305a8:	e1a00007 	mov	r0, r7
  5305ac:	eb11a50d 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5305b0:	eaffffb4 	b	530488 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x128>
  5305b4:	e59f308c 	ldr	r3, [pc, #140]	; 530648 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2e8>
  5305b8:	e3e02000 	mvn	r2, #0	; 0x0
  5305bc:	e7943003 	ldr	r3, [r4, r3]
  5305c0:	e5832000 	str	r2, [r3]
  5305c4:	ebf98138 	bl	390aac <_ZN12EventManager11getInstanceEv>
  5305c8:	e59f307c 	ldr	r3, [pc, #124]	; 53064c <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2ec>
  5305cc:	e3a02008 	mov	r2, #8	; 0x8
  5305d0:	e58d2020 	str	r2, [sp, #32]
  5305d4:	e59f2074 	ldr	r2, [pc, #116]	; 530650 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2f0>
  5305d8:	e28d101c 	add	r1, sp, #28	; 0x1c
  5305dc:	e7943003 	ldr	r3, [r4, r3]
  5305e0:	e2833008 	add	r3, r3, #8	; 0x8
  5305e4:	e58d301c 	str	r3, [sp, #28]
  5305e8:	e59f3064 	ldr	r3, [pc, #100]	; 530654 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x2f4>
  5305ec:	e7942002 	ldr	r2, [r4, r2]
  5305f0:	edd27a00 	flds	s15, [r2]
  5305f4:	edcd7a09 	fsts	s15, [sp, #36]
  5305f8:	e7943003 	ldr	r3, [r4, r3]
  5305fc:	edd37a00 	flds	s15, [r3]
  530600:	edcd7a0a 	fsts	s15, [sp, #40]
  530604:	eb02622b 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  530608:	eaffff6e 	b	5303c8 <_ZN15TouchScreenBase10touchEndedERKN3glf5PointIsEEli+0x68>
  53060c:	ebf90106 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  530610:	00000000 	.word	0x00000000
  530614:	00955130 	.word	0x00955130
  530618:	00004038 	.word	0x00004038
  53061c:	00815e3c 	.word	0x00815e3c
  530620:	00003ec8 	.word	0x00003ec8
  530624:	0000469c 	.word	0x0000469c
  530628:	00815d6c 	.word	0x00815d6c
  53062c:	00003748 	.word	0x00003748
  530630:	000010c0 	.word	0x000010c0
  530634:	00002154 	.word	0x00002154
  530638:	000015e8 	.word	0x000015e8
  53063c:	0000218c 	.word	0x0000218c
  530640:	000021c8 	.word	0x000021c8
  530644:	00815c44 	.word	0x00815c44
  530648:	000018a0 	.word	0x000018a0
  53064c:	000011b8 	.word	0x000011b8
  530650:	00002390 	.word	0x00002390
  530654:	0000271c 	.word	0x0000271c
