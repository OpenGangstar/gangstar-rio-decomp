/* _ZN16InGameTextLayout10showSniperEbi
 * InGameTextLayout::showSniper(bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35272
 * Address: 0x005be4bc  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35272
 * Status: analysis listing
 */

005be4bc <_ZN16InGameTextLayout10showSniperEbi>:
  5be4bc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5be4c0:	e59f414c 	ldr	r4, [pc, #332]	; 5be614 <_ZN16InGameTextLayout10showSniperEbi+0x158>
  5be4c4:	e59fa14c 	ldr	sl, [pc, #332]	; 5be618 <_ZN16InGameTextLayout10showSniperEbi+0x15c>
  5be4c8:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5be4cc:	e08f4004 	add	r4, pc, r4
  5be4d0:	e59f8144 	ldr	r8, [pc, #324]	; 5be61c <_ZN16InGameTextLayout10showSniperEbi+0x160>
  5be4d4:	e1a09001 	mov	r9, r1
  5be4d8:	e3520001 	cmp	r2, #1	; 0x1
  5be4dc:	e794300a 	ldr	r3, [r4, sl]
  5be4e0:	e1a0b000 	mov	fp, r0
  5be4e4:	e7941008 	ldr	r1, [r4, r8]
  5be4e8:	e5933000 	ldr	r3, [r3]
  5be4ec:	e281100c 	add	r1, r1, #12	; 0xc
  5be4f0:	e58d101c 	str	r1, [sp, #28]
  5be4f4:	e58d3044 	str	r3, [sp, #68]
  5be4f8:	0a000035 	beq	5be5d4 <_ZN16InGameTextLayout10showSniperEbi+0x118>
  5be4fc:	e3520002 	cmp	r2, #2	; 0x2
  5be500:	0a00002d 	beq	5be5bc <_ZN16InGameTextLayout10showSniperEbi+0x100>
  5be504:	e3520000 	cmp	r2, #0	; 0x0
  5be508:	0a000025 	beq	5be5a4 <_ZN16InGameTextLayout10showSniperEbi+0xe8>
  5be50c:	e28d5004 	add	r5, sp, #4	; 0x4
  5be510:	e28d7020 	add	r7, sp, #32	; 0x20
  5be514:	e1a00005 	mov	r0, r5
  5be518:	e3a06000 	mov	r6, #0	; 0x0
  5be51c:	e5cd6004 	strb	r6, [sp, #4]
  5be520:	e5cd6005 	strb	r6, [sp, #5]
  5be524:	eb116b60 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5be528:	e59b1004 	ldr	r1, [fp, #4]
  5be52c:	e1a00007 	mov	r0, r7
  5be530:	e3a03001 	mov	r3, #1	; 0x1
  5be534:	e5cd9014 	strb	r9, [sp, #20]
  5be538:	e5cd3010 	strb	r3, [sp, #16]
  5be53c:	e5cd6011 	strb	r6, [sp, #17]
  5be540:	eb117fb0 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5be544:	e59f10d4 	ldr	r1, [pc, #212]	; 5be620 <_ZN16InGameTextLayout10showSniperEbi+0x164>
  5be548:	e1a02005 	mov	r2, r5
  5be54c:	e3a03002 	mov	r3, #2	; 0x2
  5be550:	e1a00007 	mov	r0, r7
  5be554:	e08f1001 	add	r1, pc, r1
  5be558:	eb0f7173 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5be55c:	e1a00007 	mov	r0, r7
  5be560:	eb0f6d20 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5be564:	e285000c 	add	r0, r5, #12	; 0xc
  5be568:	eb1168d6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be56c:	e1a00005 	mov	r0, r5
  5be570:	eb1168d4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be574:	e59d501c 	ldr	r5, [sp, #28]
  5be578:	e7943008 	ldr	r3, [r4, r8]
  5be57c:	e245500c 	sub	r5, r5, #12	; 0xc
  5be580:	e1550003 	cmp	r5, r3
  5be584:	1a000019 	bne	5be5f0 <_ZN16InGameTextLayout10showSniperEbi+0x134>
  5be588:	e794300a 	ldr	r3, [r4, sl]
  5be58c:	e59d2044 	ldr	r2, [sp, #68]
  5be590:	e5933000 	ldr	r3, [r3]
  5be594:	e1520003 	cmp	r2, r3
  5be598:	1a000013 	bne	5be5ec <_ZN16InGameTextLayout10showSniperEbi+0x130>
  5be59c:	e28dd04c 	add	sp, sp, #76	; 0x4c
  5be5a0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5be5a4:	e59f1078 	ldr	r1, [pc, #120]	; 5be624 <_ZN16InGameTextLayout10showSniperEbi+0x168>
  5be5a8:	e28d001c 	add	r0, sp, #28	; 0x1c
  5be5ac:	e08f1001 	add	r1, pc, r1
  5be5b0:	ebf8deb0 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  5be5b4:	e59d101c 	ldr	r1, [sp, #28]
  5be5b8:	eaffffd3 	b	5be50c <_ZN16InGameTextLayout10showSniperEbi+0x50>
  5be5bc:	e59f1064 	ldr	r1, [pc, #100]	; 5be628 <_ZN16InGameTextLayout10showSniperEbi+0x16c>
  5be5c0:	e28d001c 	add	r0, sp, #28	; 0x1c
  5be5c4:	e08f1001 	add	r1, pc, r1
  5be5c8:	ebf8deaa 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  5be5cc:	e59d101c 	ldr	r1, [sp, #28]
  5be5d0:	eaffffcd 	b	5be50c <_ZN16InGameTextLayout10showSniperEbi+0x50>
  5be5d4:	e59f1050 	ldr	r1, [pc, #80]	; 5be62c <_ZN16InGameTextLayout10showSniperEbi+0x170>
  5be5d8:	e28d001c 	add	r0, sp, #28	; 0x1c
  5be5dc:	e08f1001 	add	r1, pc, r1
  5be5e0:	ebf8dea4 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  5be5e4:	e59d101c 	ldr	r1, [sp, #28]
  5be5e8:	eaffffc7 	b	5be50c <_ZN16InGameTextLayout10showSniperEbi+0x50>
  5be5ec:	ebf6c90e 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5be5f0:	e2850008 	add	r0, r5, #8	; 0x8
  5be5f4:	e3e01000 	mvn	r1, #0	; 0x0
  5be5f8:	eb1b1638 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5be5fc:	e1500006 	cmp	r0, r6
  5be600:	caffffe0 	bgt	5be588 <_ZN16InGameTextLayout10showSniperEbi+0xcc>
  5be604:	e1a00005 	mov	r0, r5
  5be608:	e1a01006 	mov	r1, r6
  5be60c:	ebf7375b 	bl	38c380 <_Z10CustomFreePvi>
  5be610:	eaffffdc 	b	5be588 <_ZN16InGameTextLayout10showSniperEbi+0xcc>
  5be614:	008c6fd8 	.word	0x008c6fd8
  5be618:	00004038 	.word	0x00004038
  5be61c:	000041b8 	.word	0x000041b8
  5be620:	00793480 	.word	0x00793480
  5be624:	0079340c 	.word	0x0079340c
  5be628:	00793404 	.word	0x00793404
  5be62c:	007933e4 	.word	0x007933e4
