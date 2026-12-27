/* _Z9GetTokensPKcSsb
 * GetTokens(char const*, std::basic_string<char, std::char_traits<char>, std::allocator<char> >, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1019
 * Address: 0x0038f45c  Size: 0x434
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GetTokens
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1019
 * Status: analysis listing
 */

0038f45c <_Z9GetTokensPKcSsb>:
  38f45c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  38f460:	e1a05000 	mov	r5, r0
  38f464:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  38f468:	e59f0414 	ldr	r0, [pc, #1044]	; 38f884 <_Z9GetTokensPKcSsb+0x428>
  38f46c:	e1a09001 	mov	r9, r1
  38f470:	e1a0b003 	mov	fp, r3
  38f474:	e59f340c 	ldr	r3, [pc, #1036]	; 38f888 <_Z9GetTokensPKcSsb+0x42c>
  38f478:	e3a01000 	mov	r1, #0	; 0x0
  38f47c:	e08f0000 	add	r0, pc, r0
  38f480:	e1a08009 	mov	r8, r9
  38f484:	e58d0010 	str	r0, [sp, #16]
  38f488:	e28d003c 	add	r0, sp, #60	; 0x3c
  38f48c:	e5851000 	str	r1, [r5]
  38f490:	e1a04002 	mov	r4, r2
  38f494:	e5851004 	str	r1, [r5, #4]
  38f498:	e1a0a001 	mov	sl, r1
  38f49c:	e5851008 	str	r1, [r5, #8]
  38f4a0:	e28d2044 	add	r2, sp, #68	; 0x44
  38f4a4:	e58d0020 	str	r0, [sp, #32]
  38f4a8:	e1a00009 	mov	r0, r9
  38f4ac:	e28d1030 	add	r1, sp, #48	; 0x30
  38f4b0:	e58d2014 	str	r2, [sp, #20]
  38f4b4:	e58d100c 	str	r1, [sp, #12]
  38f4b8:	e58d3018 	str	r3, [sp, #24]
  38f4bc:	e5d89000 	ldrb	r9, [r8]
  38f4c0:	e3590000 	cmp	r9, #0	; 0x0
  38f4c4:	0a000059 	beq	38f630 <_Z9GetTokensPKcSsb+0x1d4>
  38f4c8:	e5943000 	ldr	r3, [r4]
  38f4cc:	e243200c 	sub	r2, r3, #12	; 0xc
  38f4d0:	e513100c 	ldr	r1, [r3, #-12]
  38f4d4:	e3510000 	cmp	r1, #0	; 0x0
  38f4d8:	0a00004f 	beq	38f61c <_Z9GetTokensPKcSsb+0x1c0>
  38f4dc:	e3a07000 	mov	r7, #0	; 0x0
  38f4e0:	e28d1038 	add	r1, sp, #56	; 0x38
  38f4e4:	e1a06007 	mov	r6, r7
  38f4e8:	e58d101c 	str	r1, [sp, #28]
  38f4ec:	e58d7008 	str	r7, [sp, #8]
  38f4f0:	e1a01009 	mov	r1, r9
  38f4f4:	e1a09000 	mov	r9, r0
  38f4f8:	ea000006 	b	38f518 <_Z9GetTokensPKcSsb+0xbc>
  38f4fc:	e513100c 	ldr	r1, [r3, #-12]
  38f500:	e2866001 	add	r6, r6, #1	; 0x1
  38f504:	e1a07006 	mov	r7, r6
  38f508:	e243200c 	sub	r2, r3, #12	; 0xc
  38f50c:	e1510006 	cmp	r1, r6
  38f510:	9a00003d 	bls	38f60c <_Z9GetTokensPKcSsb+0x1b0>
  38f514:	e5d81000 	ldrb	r1, [r8]
  38f518:	e5922008 	ldr	r2, [r2, #8]
  38f51c:	e3520000 	cmp	r2, #0	; 0x0
  38f520:	ba000004 	blt	38f538 <_Z9GetTokensPKcSsb+0xdc>
  38f524:	e1a00004 	mov	r0, r4
  38f528:	e58d1004 	str	r1, [sp, #4]
  38f52c:	eb238190 	bl	c6fb74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37a38>
  38f530:	e5943000 	ldr	r3, [r4]
  38f534:	e59d1004 	ldr	r1, [sp, #4]
  38f538:	e7d32007 	ldrb	r2, [r3, r7]
  38f53c:	e1510002 	cmp	r1, r2
  38f540:	1affffed 	bne	38f4fc <_Z9GetTokensPKcSsb+0xa0>
  38f544:	e35b0000 	cmp	fp, #0	; 0x0
  38f548:	0a000001 	beq	38f554 <_Z9GetTokensPKcSsb+0xf8>
  38f54c:	e35a0000 	cmp	sl, #0	; 0x0
  38f550:	0a000022 	beq	38f5e0 <_Z9GetTokensPKcSsb+0x184>
  38f554:	e28a0001 	add	r0, sl, #1	; 0x1
  38f558:	ebfff440 	bl	38c660 <_Znaj>
  38f55c:	e1a01009 	mov	r1, r9
  38f560:	e1a0200a 	mov	r2, sl
  38f564:	e1a07000 	mov	r7, r0
  38f568:	ebff8691 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  38f56c:	e3a01000 	mov	r1, #0	; 0x0
  38f570:	e7c7100a 	strb	r1, [r7, sl]
  38f574:	e1a01007 	mov	r1, r7
  38f578:	e59d000c 	ldr	r0, [sp, #12]
  38f57c:	e59d2014 	ldr	r2, [sp, #20]
  38f580:	eb237ce5 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  38f584:	e3570000 	cmp	r7, #0	; 0x0
  38f588:	0a000001 	beq	38f594 <_Z9GetTokensPKcSsb+0x138>
  38f58c:	e1a00007 	mov	r0, r7
  38f590:	ebfff435 	bl	38c66c <_ZdaPv>
  38f594:	e9950480 	ldmib	r5, {r7, sl}
  38f598:	e157000a 	cmp	r7, sl
  38f59c:	0a000041 	beq	38f6a8 <_Z9GetTokensPKcSsb+0x24c>
  38f5a0:	e3570000 	cmp	r7, #0	; 0x0
  38f5a4:	0a000003 	beq	38f5b8 <_Z9GetTokensPKcSsb+0x15c>
  38f5a8:	e1a00007 	mov	r0, r7
  38f5ac:	e59d100c 	ldr	r1, [sp, #12]
  38f5b0:	eb238001 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  38f5b4:	e5957004 	ldr	r7, [r5, #4]
  38f5b8:	e2877004 	add	r7, r7, #4	; 0x4
  38f5bc:	e5857004 	str	r7, [r5, #4]
  38f5c0:	e59d3010 	ldr	r3, [sp, #16]
  38f5c4:	e59d2018 	ldr	r2, [sp, #24]
  38f5c8:	e7937002 	ldr	r7, [r3, r2]
  38f5cc:	e59da030 	ldr	sl, [sp, #48]
  38f5d0:	e24aa00c 	sub	sl, sl, #12	; 0xc
  38f5d4:	e15a0007 	cmp	sl, r7
  38f5d8:	1a000094 	bne	38f830 <_Z9GetTokensPKcSsb+0x3d4>
  38f5dc:	e5943000 	ldr	r3, [r4]
  38f5e0:	e3a02001 	mov	r2, #1	; 0x1
  38f5e4:	e58d2008 	str	r2, [sp, #8]
  38f5e8:	e513100c 	ldr	r1, [r3, #-12]
  38f5ec:	e2866001 	add	r6, r6, #1	; 0x1
  38f5f0:	e2888001 	add	r8, r8, #1	; 0x1
  38f5f4:	e3a0a000 	mov	sl, #0	; 0x0
  38f5f8:	e1510006 	cmp	r1, r6
  38f5fc:	e1a09008 	mov	r9, r8
  38f600:	e1a07006 	mov	r7, r6
  38f604:	e243200c 	sub	r2, r3, #12	; 0xc
  38f608:	8affffc1 	bhi	38f514 <_Z9GetTokensPKcSsb+0xb8>
  38f60c:	e59d3008 	ldr	r3, [sp, #8]
  38f610:	e1a00009 	mov	r0, r9
  38f614:	e3530000 	cmp	r3, #0	; 0x0
  38f618:	1affffa7 	bne	38f4bc <_Z9GetTokensPKcSsb+0x60>
  38f61c:	e2888001 	add	r8, r8, #1	; 0x1
  38f620:	e28aa001 	add	sl, sl, #1	; 0x1
  38f624:	e5d89000 	ldrb	r9, [r8]
  38f628:	e3590000 	cmp	r9, #0	; 0x0
  38f62c:	1affffa5 	bne	38f4c8 <_Z9GetTokensPKcSsb+0x6c>
  38f630:	e35a0000 	cmp	sl, #0	; 0x0
  38f634:	e1a07009 	mov	r7, r9
  38f638:	e1a09000 	mov	r9, r0
  38f63c:	0a000016 	beq	38f69c <_Z9GetTokensPKcSsb+0x240>
  38f640:	e28a0001 	add	r0, sl, #1	; 0x1
  38f644:	e28d6030 	add	r6, sp, #48	; 0x30
  38f648:	ebfff404 	bl	38c660 <_Znaj>
  38f64c:	e1a01009 	mov	r1, r9
  38f650:	e1a0200a 	mov	r2, sl
  38f654:	e1a04000 	mov	r4, r0
  38f658:	ebff8655 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  38f65c:	e1a00006 	mov	r0, r6
  38f660:	e1a01004 	mov	r1, r4
  38f664:	e7c4700a 	strb	r7, [r4, sl]
  38f668:	e28d2040 	add	r2, sp, #64	; 0x40
  38f66c:	eb237caa 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  38f670:	e3540000 	cmp	r4, #0	; 0x0
  38f674:	0a000001 	beq	38f680 <_Z9GetTokensPKcSsb+0x224>
  38f678:	e1a00004 	mov	r0, r4
  38f67c:	ebfff3fa 	bl	38c66c <_ZdaPv>
  38f680:	e1a01006 	mov	r1, r6
  38f684:	e1a00005 	mov	r0, r5
  38f688:	eb019782 	bl	3f5498 <_ZNSt6vectorISsSaISsEE9push_backERKSs>
  38f68c:	e59d0030 	ldr	r0, [sp, #48]
  38f690:	e28d1034 	add	r1, sp, #52	; 0x34
  38f694:	e240000c 	sub	r0, r0, #12	; 0xc
  38f698:	eb237a36 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  38f69c:	e1a00005 	mov	r0, r5
  38f6a0:	e28dd04c 	add	sp, sp, #76	; 0x4c
  38f6a4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  38f6a8:	e1a00005 	mov	r0, r5
  38f6ac:	eb019774 	bl	3f5484 <_ZNKSt6vectorISsSaISsEE4sizeEv>
  38f6b0:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  38f6b4:	0a00006f 	beq	38f878 <_Z9GetTokensPKcSsb+0x41c>
  38f6b8:	e1a00005 	mov	r0, r5
  38f6bc:	eb019770 	bl	3f5484 <_ZNKSt6vectorISsSaISsEE4sizeEv>
  38f6c0:	e1a09000 	mov	r9, r0
  38f6c4:	e1a00005 	mov	r0, r5
  38f6c8:	eb01976d 	bl	3f5484 <_ZNKSt6vectorISsSaISsEE4sizeEv>
  38f6cc:	e3500001 	cmp	r0, #1	; 0x1
  38f6d0:	20899000 	addcs	r9, r9, r0
  38f6d4:	32899001 	addcc	r9, r9, #1	; 0x1
  38f6d8:	e1a00005 	mov	r0, r5
  38f6dc:	eb019768 	bl	3f5484 <_ZNKSt6vectorISsSaISsEE4sizeEv>
  38f6e0:	e1590000 	cmp	r9, r0
  38f6e4:	33e00103 	mvncc	r0, #-1073741824	; 0xc0000000
  38f6e8:	358d0024 	strcc	r0, [sp, #36]
  38f6ec:	31a01000 	movcc	r1, r0
  38f6f0:	2a000049 	bcs	38f81c <_Z9GetTokensPKcSsb+0x3c0>
  38f6f4:	e1a00005 	mov	r0, r5
  38f6f8:	e5959000 	ldr	r9, [r5]
  38f6fc:	eb01eadd 	bl	40a278 <_ZNSt12_Vector_baseISsSaISsEE11_M_allocateEj>
  38f700:	e0693007 	rsb	r3, r9, r7
  38f704:	e3c33003 	bic	r3, r3, #3	; 0x3
  38f708:	e58d0008 	str	r0, [sp, #8]
  38f70c:	e0900003 	adds	r0, r0, r3
  38f710:	0a000001 	beq	38f71c <_Z9GetTokensPKcSsb+0x2c0>
  38f714:	e59d100c 	ldr	r1, [sp, #12]
  38f718:	eb237fa7 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  38f71c:	e5959000 	ldr	r9, [r5]
  38f720:	e1570009 	cmp	r7, r9
  38f724:	059d3008 	ldreq	r3, [sp, #8]
  38f728:	0a00000d 	beq	38f764 <_Z9GetTokensPKcSsb+0x308>
  38f72c:	e59d3008 	ldr	r3, [sp, #8]
  38f730:	e58d7028 	str	r7, [sp, #40]
  38f734:	e1a07003 	mov	r7, r3
  38f738:	e3570000 	cmp	r7, #0	; 0x0
  38f73c:	0a000002 	beq	38f74c <_Z9GetTokensPKcSsb+0x2f0>
  38f740:	e1a00007 	mov	r0, r7
  38f744:	e1a01009 	mov	r1, r9
  38f748:	eb237f9b 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  38f74c:	e2899004 	add	r9, r9, #4	; 0x4
  38f750:	e2877004 	add	r7, r7, #4	; 0x4
  38f754:	e15a0009 	cmp	sl, r9
  38f758:	1afffff6 	bne	38f738 <_Z9GetTokensPKcSsb+0x2dc>
  38f75c:	e1a03007 	mov	r3, r7
  38f760:	e59d7028 	ldr	r7, [sp, #40]
  38f764:	e5952004 	ldr	r2, [r5, #4]
  38f768:	e283a004 	add	sl, r3, #4	; 0x4
  38f76c:	e1570002 	cmp	r7, r2
  38f770:	0a00000a 	beq	38f7a0 <_Z9GetTokensPKcSsb+0x344>
  38f774:	e1a09002 	mov	r9, r2
  38f778:	e35a0000 	cmp	sl, #0	; 0x0
  38f77c:	0a000002 	beq	38f78c <_Z9GetTokensPKcSsb+0x330>
  38f780:	e1a0000a 	mov	r0, sl
  38f784:	e1a01007 	mov	r1, r7
  38f788:	eb237f8b 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  38f78c:	e2877004 	add	r7, r7, #4	; 0x4
  38f790:	e28aa004 	add	sl, sl, #4	; 0x4
  38f794:	e1590007 	cmp	r9, r7
  38f798:	1afffff6 	bne	38f778 <_Z9GetTokensPKcSsb+0x31c>
  38f79c:	e5952004 	ldr	r2, [r5, #4]
  38f7a0:	e5950000 	ldr	r0, [r5]
  38f7a4:	e1500002 	cmp	r0, r2
  38f7a8:	059d3010 	ldreq	r3, [sp, #16]
  38f7ac:	059d2018 	ldreq	r2, [sp, #24]
  38f7b0:	07937002 	ldreq	r7, [r3, r2]
  38f7b4:	0a00000f 	beq	38f7f8 <_Z9GetTokensPKcSsb+0x39c>
  38f7b8:	e59d3010 	ldr	r3, [sp, #16]
  38f7bc:	e1a09002 	mov	r9, r2
  38f7c0:	e59d1018 	ldr	r1, [sp, #24]
  38f7c4:	e58d602c 	str	r6, [sp, #44]
  38f7c8:	e1a06000 	mov	r6, r0
  38f7cc:	e58da028 	str	sl, [sp, #40]
  38f7d0:	e7937001 	ldr	r7, [r3, r1]
  38f7d4:	e496a004 	ldr	sl, [r6], #4
  38f7d8:	e24aa00c 	sub	sl, sl, #12	; 0xc
  38f7dc:	e15a0007 	cmp	sl, r7
  38f7e0:	1a00001b 	bne	38f854 <_Z9GetTokensPKcSsb+0x3f8>
  38f7e4:	e1590006 	cmp	r9, r6
  38f7e8:	1afffff9 	bne	38f7d4 <_Z9GetTokensPKcSsb+0x378>
  38f7ec:	e59da028 	ldr	sl, [sp, #40]
  38f7f0:	e59d602c 	ldr	r6, [sp, #44]
  38f7f4:	e5950000 	ldr	r0, [r5]
  38f7f8:	e3500000 	cmp	r0, #0	; 0x0
  38f7fc:	0a000000 	beq	38f804 <_Z9GetTokensPKcSsb+0x3a8>
  38f800:	ebfff397 	bl	38c664 <_ZdlPv>
  38f804:	e59d0008 	ldr	r0, [sp, #8]
  38f808:	e59d1024 	ldr	r1, [sp, #36]
  38f80c:	e8850401 	stm	r5, {r0, sl}
  38f810:	e0803101 	add	r3, r0, r1, lsl #2
  38f814:	e5853008 	str	r3, [r5, #8]
  38f818:	eaffff6b 	b	38f5cc <_Z9GetTokensPKcSsb+0x170>
  38f81c:	e3e01103 	mvn	r1, #-1073741824	; 0xc0000000
  38f820:	e1590001 	cmp	r9, r1
  38f824:	31a01009 	movcc	r1, r9
  38f828:	e58d1024 	str	r1, [sp, #36]
  38f82c:	eaffffb0 	b	38f6f4 <_Z9GetTokensPKcSsb+0x298>
  38f830:	e28a0008 	add	r0, sl, #8	; 0x8
  38f834:	e3e01000 	mvn	r1, #0	; 0x0
  38f838:	eb23d1a8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  38f83c:	e3500000 	cmp	r0, #0	; 0x0
  38f840:	caffff65 	bgt	38f5dc <_Z9GetTokensPKcSsb+0x180>
  38f844:	e1a0000a 	mov	r0, sl
  38f848:	e59d101c 	ldr	r1, [sp, #28]
  38f84c:	eb2379c8 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  38f850:	eaffff61 	b	38f5dc <_Z9GetTokensPKcSsb+0x180>
  38f854:	e28a0008 	add	r0, sl, #8	; 0x8
  38f858:	e3e01000 	mvn	r1, #0	; 0x0
  38f85c:	eb23d19f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  38f860:	e3500000 	cmp	r0, #0	; 0x0
  38f864:	caffffde 	bgt	38f7e4 <_Z9GetTokensPKcSsb+0x388>
  38f868:	e1a0000a 	mov	r0, sl
  38f86c:	e59d1020 	ldr	r1, [sp, #32]
  38f870:	eb2379bf 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  38f874:	eaffffda 	b	38f7e4 <_Z9GetTokensPKcSsb+0x388>
  38f878:	e59f000c 	ldr	r0, [pc, #12]	; 38f88c <_Z9GetTokensPKcSsb+0x430>
  38f87c:	e08f0000 	add	r0, pc, r0
  38f880:	eb22a72a 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  38f884:	00af6028 	.word	0x00af6028
  38f888:	00004b4c 	.word	0x00004b4c
  38f88c:	0099a620 	.word	0x0099a620
