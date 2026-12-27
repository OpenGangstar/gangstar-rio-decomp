/* _ZN8Tracking12loadAndApplyEv
 * Tracking::loadAndApply()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9452
 * Address: 0x0045d4ec  Size: 0x384
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Tracking
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9452
 * Status: analysis listing
 */

0045d4ec <_ZN8Tracking12loadAndApplyEv>:
  45d4ec:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  45d4f0:	e59f4348 	ldr	r4, [pc, #840]	; 45d840 <_ZN8Tracking12loadAndApplyEv+0x354>
  45d4f4:	e59f1348 	ldr	r1, [pc, #840]	; 45d844 <_ZN8Tracking12loadAndApplyEv+0x358>
  45d4f8:	e24dde5f 	sub	sp, sp, #1520	; 0x5f0
  45d4fc:	e08f4004 	add	r4, pc, r4
  45d500:	e24dd00c 	sub	sp, sp, #12	; 0xc
  45d504:	e28d6078 	add	r6, sp, #120	; 0x78
  45d508:	e3a02081 	mov	r2, #129	; 0x81
  45d50c:	e7943001 	ldr	r3, [r4, r1]
  45d510:	e1a05000 	mov	r5, r0
  45d514:	e58d1004 	str	r1, [sp, #4]
  45d518:	e1a00006 	mov	r0, r6
  45d51c:	e59f1324 	ldr	r1, [pc, #804]	; 45d848 <_ZN8Tracking12loadAndApplyEv+0x35c>
  45d520:	e5933000 	ldr	r3, [r3]
  45d524:	e08f1001 	add	r1, pc, r1
  45d528:	e58d35f4 	str	r3, [sp, #1524]
  45d52c:	eb036183 	bl	535b40 <_ZN10FileStreamC1EPKci>
  45d530:	e1a00006 	mov	r0, r6
  45d534:	eb03625a 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  45d538:	e2507000 	subs	r7, r0, #0	; 0x0
  45d53c:	1a00000b 	bne	45d570 <_ZN8Tracking12loadAndApplyEv+0x84>
  45d540:	e1a00006 	mov	r0, r6
  45d544:	eb0361a7 	bl	535be8 <_ZN10FileStreamD1Ev>
  45d548:	e59d1004 	ldr	r1, [sp, #4]
  45d54c:	e59d25f4 	ldr	r2, [sp, #1524]
  45d550:	e1a00007 	mov	r0, r7
  45d554:	e7943001 	ldr	r3, [r4, r1]
  45d558:	e5933000 	ldr	r3, [r3]
  45d55c:	e1520003 	cmp	r2, r3
  45d560:	1a0000b5 	bne	45d83c <_ZN8Tracking12loadAndApplyEv+0x350>
  45d564:	e28ddf7f 	add	sp, sp, #508	; 0x1fc
  45d568:	e28ddb01 	add	sp, sp, #1024	; 0x400
  45d56c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  45d570:	e28d7068 	add	r7, sp, #104	; 0x68
  45d574:	e3a02000 	mov	r2, #0	; 0x0
  45d578:	e247700c 	sub	r7, r7, #12	; 0xc
  45d57c:	e1a01006 	mov	r1, r6
  45d580:	e1a00007 	mov	r0, r7
  45d584:	eb035f38 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  45d588:	e1a01007 	mov	r1, r7
  45d58c:	e1a00005 	mov	r0, r5
  45d590:	ebffd3ca 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45d594:	e1a00006 	mov	r0, r6
  45d598:	eb03628c 	bl	535fd0 <_ZN10FileStream4SizeEv>
  45d59c:	e3500000 	cmp	r0, #0	; 0x0
  45d5a0:	d3a07000 	movle	r7, #0	; 0x0
  45d5a4:	da000042 	ble	45d6b4 <_ZN8Tracking12loadAndApplyEv+0x1c8>
  45d5a8:	e28d2078 	add	r2, sp, #120	; 0x78
  45d5ac:	e59f8298 	ldr	r8, [pc, #664]	; 45d84c <_ZN8Tracking12loadAndApplyEv+0x360>
  45d5b0:	e58d2008 	str	r2, [sp, #8]
  45d5b4:	e28da048 	add	sl, sp, #72	; 0x48
  45d5b8:	e59fb290 	ldr	fp, [pc, #656]	; 45d850 <_ZN8Tracking12loadAndApplyEv+0x364>
  45d5bc:	e24aa00c 	sub	sl, sl, #12	; 0xc
  45d5c0:	e59d3008 	ldr	r3, [sp, #8]
  45d5c4:	e1a0000a 	mov	r0, sl
  45d5c8:	e7942008 	ldr	r2, [r4, r8]
  45d5cc:	e28d9028 	add	r9, sp, #40	; 0x28
  45d5d0:	e243300c 	sub	r3, r3, #12	; 0xc
  45d5d4:	e58d3008 	str	r3, [sp, #8]
  45d5d8:	e794300b 	ldr	r3, [r4, fp]
  45d5dc:	e2822008 	add	r2, r2, #8	; 0x8
  45d5e0:	e58d206c 	str	r2, [sp, #108]
  45d5e4:	e3a07001 	mov	r7, #1	; 0x1
  45d5e8:	e2833008 	add	r3, r3, #8	; 0x8
  45d5ec:	e58d304c 	str	r3, [sp, #76]
  45d5f0:	ebffd2ec 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  45d5f4:	e59f1258 	ldr	r1, [pc, #600]	; 45d854 <_ZN8Tracking12loadAndApplyEv+0x368>
  45d5f8:	e59f2258 	ldr	r2, [pc, #600]	; 45d858 <_ZN8Tracking12loadAndApplyEv+0x36c>
  45d5fc:	e28d3058 	add	r3, sp, #88	; 0x58
  45d600:	e243300c 	sub	r3, r3, #12	; 0xc
  45d604:	e58d300c 	str	r3, [sp, #12]
  45d608:	e58d1000 	str	r1, [sp]
  45d60c:	e2499008 	sub	r9, r9, #8	; 0x8
  45d610:	e58d2010 	str	r2, [sp, #16]
  45d614:	e59f3240 	ldr	r3, [pc, #576]	; 45d85c <_ZN8Tracking12loadAndApplyEv+0x370>
  45d618:	e59f1240 	ldr	r1, [pc, #576]	; 45d860 <_ZN8Tracking12loadAndApplyEv+0x374>
  45d61c:	e59f2240 	ldr	r2, [pc, #576]	; 45d864 <_ZN8Tracking12loadAndApplyEv+0x378>
  45d620:	e58d3014 	str	r3, [sp, #20]
  45d624:	e58d1018 	str	r1, [sp, #24]
  45d628:	e58d201c 	str	r2, [sp, #28]
  45d62c:	e1a00005 	mov	r0, r5
  45d630:	e59d1008 	ldr	r1, [sp, #8]
  45d634:	ebffd3c7 	bl	452558 <_ZN11Persistence9PeekBlockERNS_5BlockE>
  45d638:	e3500000 	cmp	r0, #0	; 0x0
  45d63c:	0a000016 	beq	45d69c <_ZN8Tracking12loadAndApplyEv+0x1b0>
  45d640:	e59d3070 	ldr	r3, [sp, #112]
  45d644:	e3530003 	cmp	r3, #3	; 0x3
  45d648:	0a00002f 	beq	45d70c <_ZN8Tracking12loadAndApplyEv+0x220>
  45d64c:	ca000041 	bgt	45d758 <_ZN8Tracking12loadAndApplyEv+0x26c>
  45d650:	e3530001 	cmp	r3, #1	; 0x1
  45d654:	0a000020 	beq	45d6dc <_ZN8Tracking12loadAndApplyEv+0x1f0>
  45d658:	da00006a 	ble	45d808 <_ZN8Tracking12loadAndApplyEv+0x31c>
  45d65c:	e794300b 	ldr	r3, [r4, fp]
  45d660:	e1a00005 	mov	r0, r5
  45d664:	e1a01009 	mov	r1, r9
  45d668:	e2833008 	add	r3, r3, #8	; 0x8
  45d66c:	e58d3020 	str	r3, [sp, #32]
  45d670:	ebffd3e3 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45d674:	e2507000 	subs	r7, r0, #0	; 0x0
  45d678:	159d1018 	ldrne	r1, [sp, #24]
  45d67c:	159d202c 	ldrne	r2, [sp, #44]
  45d680:	17943001 	ldrne	r3, [r4, r1]
  45d684:	15832000 	strne	r2, [r3]
  45d688:	e7943008 	ldr	r3, [r4, r8]
  45d68c:	e2833008 	add	r3, r3, #8	; 0x8
  45d690:	e58d3020 	str	r3, [sp, #32]
  45d694:	e3570000 	cmp	r7, #0	; 0x0
  45d698:	1affffe3 	bne	45d62c <_ZN8Tracking12loadAndApplyEv+0x140>
  45d69c:	e1a0000a 	mov	r0, sl
  45d6a0:	ebffd2ea 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  45d6a4:	e7943008 	ldr	r3, [r4, r8]
  45d6a8:	e2833008 	add	r3, r3, #8	; 0x8
  45d6ac:	e58d306c 	str	r3, [sp, #108]
  45d6b0:	e58d304c 	str	r3, [sp, #76]
  45d6b4:	e1a00005 	mov	r0, r5
  45d6b8:	e3a01000 	mov	r1, #0	; 0x0
  45d6bc:	ebffd37f 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45d6c0:	e1a00006 	mov	r0, r6
  45d6c4:	eb0361b3 	bl	535d98 <_ZN10FileStream5CloseEv>
  45d6c8:	e59f3198 	ldr	r3, [pc, #408]	; 45d868 <_ZN8Tracking12loadAndApplyEv+0x37c>
  45d6cc:	e7943003 	ldr	r3, [r4, r3]
  45d6d0:	e2833008 	add	r3, r3, #8	; 0x8
  45d6d4:	e58d305c 	str	r3, [sp, #92]
  45d6d8:	eaffff98 	b	45d540 <_ZN8Tracking12loadAndApplyEv+0x54>
  45d6dc:	e794300b 	ldr	r3, [r4, fp]
  45d6e0:	e1a00005 	mov	r0, r5
  45d6e4:	e1a01009 	mov	r1, r9
  45d6e8:	e2833008 	add	r3, r3, #8	; 0x8
  45d6ec:	e58d3020 	str	r3, [sp, #32]
  45d6f0:	ebffd3c3 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45d6f4:	e2507000 	subs	r7, r0, #0	; 0x0
  45d6f8:	159d201c 	ldrne	r2, [sp, #28]
  45d6fc:	17943002 	ldrne	r3, [r4, r2]
  45d700:	159d202c 	ldrne	r2, [sp, #44]
  45d704:	15832000 	strne	r2, [r3]
  45d708:	eaffffde 	b	45d688 <_ZN8Tracking12loadAndApplyEv+0x19c>
  45d70c:	e59d2000 	ldr	r2, [sp]
  45d710:	e1a00005 	mov	r0, r5
  45d714:	e1a01009 	mov	r1, r9
  45d718:	e7943002 	ldr	r3, [r4, r2]
  45d71c:	e2833008 	add	r3, r3, #8	; 0x8
  45d720:	e58d3020 	str	r3, [sp, #32]
  45d724:	ebffd3b6 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45d728:	e2507000 	subs	r7, r0, #0	; 0x0
  45d72c:	0affffd5 	beq	45d688 <_ZN8Tracking12loadAndApplyEv+0x19c>
  45d730:	e30f3a38 	movw	r3, #64056	; 0xfa38
  45d734:	e28d1e5f 	add	r1, sp, #1520	; 0x5f0
  45d738:	e34f3fff 	movt	r3, #65535	; 0xffff
  45d73c:	e2811008 	add	r1, r1, #8	; 0x8
  45d740:	e0811003 	add	r1, r1, r3
  45d744:	e59f3120 	ldr	r3, [pc, #288]	; 45d86c <_ZN8Tracking12loadAndApplyEv+0x380>
  45d748:	ed917b00 	vldr	d7, [r1]
  45d74c:	e7943003 	ldr	r3, [r4, r3]
  45d750:	ed837b00 	vstr	d7, [r3]
  45d754:	eaffffcb 	b	45d688 <_ZN8Tracking12loadAndApplyEv+0x19c>
  45d758:	e3530005 	cmp	r3, #5	; 0x5
  45d75c:	0a000013 	beq	45d7b0 <_ZN8Tracking12loadAndApplyEv+0x2c4>
  45d760:	aa00001e 	bge	45d7e0 <_ZN8Tracking12loadAndApplyEv+0x2f4>
  45d764:	e59d1000 	ldr	r1, [sp]
  45d768:	e1a00005 	mov	r0, r5
  45d76c:	e7943001 	ldr	r3, [r4, r1]
  45d770:	e1a01009 	mov	r1, r9
  45d774:	e2833008 	add	r3, r3, #8	; 0x8
  45d778:	e58d3020 	str	r3, [sp, #32]
  45d77c:	ebffd3a0 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45d780:	e2507000 	subs	r7, r0, #0	; 0x0
  45d784:	0affffbf 	beq	45d688 <_ZN8Tracking12loadAndApplyEv+0x19c>
  45d788:	e59d1010 	ldr	r1, [sp, #16]
  45d78c:	e30f3a38 	movw	r3, #64056	; 0xfa38
  45d790:	e34f3fff 	movt	r3, #65535	; 0xffff
  45d794:	e7942001 	ldr	r2, [r4, r1]
  45d798:	e28d1e5f 	add	r1, sp, #1520	; 0x5f0
  45d79c:	e2811008 	add	r1, r1, #8	; 0x8
  45d7a0:	e0811003 	add	r1, r1, r3
  45d7a4:	ed917b00 	vldr	d7, [r1]
  45d7a8:	ed827b00 	vstr	d7, [r2]
  45d7ac:	eaffffb5 	b	45d688 <_ZN8Tracking12loadAndApplyEv+0x19c>
  45d7b0:	e794300b 	ldr	r3, [r4, fp]
  45d7b4:	e1a00005 	mov	r0, r5
  45d7b8:	e1a01009 	mov	r1, r9
  45d7bc:	e2833008 	add	r3, r3, #8	; 0x8
  45d7c0:	e58d3020 	str	r3, [sp, #32]
  45d7c4:	ebffd38e 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45d7c8:	e2507000 	subs	r7, r0, #0	; 0x0
  45d7cc:	159d2014 	ldrne	r2, [sp, #20]
  45d7d0:	17943002 	ldrne	r3, [r4, r2]
  45d7d4:	159d202c 	ldrne	r2, [sp, #44]
  45d7d8:	15832000 	strne	r2, [r3]
  45d7dc:	eaffffa9 	b	45d688 <_ZN8Tracking12loadAndApplyEv+0x19c>
  45d7e0:	e3002bad 	movw	r2, #2989	; 0xbad
  45d7e4:	e1530002 	cmp	r3, r2
  45d7e8:	0a000004 	beq	45d800 <_ZN8Tracking12loadAndApplyEv+0x314>
  45d7ec:	e1a00005 	mov	r0, r5
  45d7f0:	e59d100c 	ldr	r1, [sp, #12]
  45d7f4:	ebffd382 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45d7f8:	e1a07000 	mov	r7, r0
  45d7fc:	eaffffa4 	b	45d694 <_ZN8Tracking12loadAndApplyEv+0x1a8>
  45d800:	e3a07001 	mov	r7, #1	; 0x1
  45d804:	eaffffa4 	b	45d69c <_ZN8Tracking12loadAndApplyEv+0x1b0>
  45d808:	e3530000 	cmp	r3, #0	; 0x0
  45d80c:	1afffff6 	bne	45d7ec <_ZN8Tracking12loadAndApplyEv+0x300>
  45d810:	e794300b 	ldr	r3, [r4, fp]
  45d814:	e1a00005 	mov	r0, r5
  45d818:	e1a01009 	mov	r1, r9
  45d81c:	e2833008 	add	r3, r3, #8	; 0x8
  45d820:	e58d3020 	str	r3, [sp, #32]
  45d824:	ebffd376 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  45d828:	e7943008 	ldr	r3, [r4, r8]
  45d82c:	e2833008 	add	r3, r3, #8	; 0x8
  45d830:	e58d3020 	str	r3, [sp, #32]
  45d834:	e1a07000 	mov	r7, r0
  45d838:	eaffff95 	b	45d694 <_ZN8Tracking12loadAndApplyEv+0x1a8>
  45d83c:	ebfc4c7a 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  45d840:	00a27fa8 	.word	0x00a27fa8
  45d844:	00004038 	.word	0x00004038
  45d848:	008da42c 	.word	0x008da42c
  45d84c:	00003e40 	.word	0x00003e40
  45d850:	000009d8 	.word	0x000009d8
  45d854:	000033b8 	.word	0x000033b8
  45d858:	0000220c 	.word	0x0000220c
  45d85c:	00002c18 	.word	0x00002c18
  45d860:	00001304 	.word	0x00001304
  45d864:	000036dc 	.word	0x000036dc
  45d868:	00003058 	.word	0x00003058
  45d86c:	00003ea4 	.word	0x00003ea4
