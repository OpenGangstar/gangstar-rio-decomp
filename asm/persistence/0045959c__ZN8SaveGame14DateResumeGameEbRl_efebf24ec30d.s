/* _ZN8SaveGame14DateResumeGameEbRl
 * SaveGame::DateResumeGame(bool, long&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13947
 * Address: 0x0045959c  Size: 0x1f4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13947
 * Status: analysis listing
 */

0045959c <_ZN8SaveGame14DateResumeGameEbRl>:
  45959c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4595a0:	e59f41cc 	ldr	r4, [pc, #460]	; 459774 <_ZN8SaveGame14DateResumeGameEbRl+0x1d8>
  4595a4:	e59f51cc 	ldr	r5, [pc, #460]	; 459778 <_ZN8SaveGame14DateResumeGameEbRl+0x1dc>
  4595a8:	e24dde5a 	sub	sp, sp, #1440	; 0x5a0
  4595ac:	e08f4004 	add	r4, pc, r4
  4595b0:	e2519000 	subs	r9, r1, #0	; 0x0
  4595b4:	e1a07000 	mov	r7, r0
  4595b8:	e1a08002 	mov	r8, r2
  4595bc:	e7943005 	ldr	r3, [r4, r5]
  4595c0:	e5933000 	ldr	r3, [r3]
  4595c4:	e58d359c 	str	r3, [sp, #1436]
  4595c8:	0a00002c 	beq	459680 <_ZN8SaveGame14DateResumeGameEbRl+0xe4>
  4595cc:	e59f11a8 	ldr	r1, [pc, #424]	; 45977c <_ZN8SaveGame14DateResumeGameEbRl+0x1e0>
  4595d0:	e28d6020 	add	r6, sp, #32	; 0x20
  4595d4:	e3a020b0 	mov	r2, #176	; 0xb0
  4595d8:	e1a00006 	mov	r0, r6
  4595dc:	e08f1001 	add	r1, pc, r1
  4595e0:	eb037156 	bl	535b40 <_ZN10FileStreamC1EPKci>
  4595e4:	e1a00006 	mov	r0, r6
  4595e8:	eb03722d 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  4595ec:	e250a000 	subs	sl, r0, #0	; 0x0
  4595f0:	0a00005a 	beq	459760 <_ZN8SaveGame14DateResumeGameEbRl+0x1c4>
  4595f4:	e3a02000 	mov	r2, #0	; 0x0
  4595f8:	e1a01006 	mov	r1, r6
  4595fc:	e1a0000d 	mov	r0, sp
  459600:	e3a0a001 	mov	sl, #1	; 0x1
  459604:	eb036f18 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  459608:	e1a00007 	mov	r0, r7
  45960c:	e1a0100d 	mov	r1, sp
  459610:	ebffe3aa 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  459614:	e59f3164 	ldr	r3, [pc, #356]	; 459780 <_ZN8SaveGame14DateResumeGameEbRl+0x1e4>
  459618:	e5982000 	ldr	r2, [r8]
  45961c:	e28d1010 	add	r1, sp, #16	; 0x10
  459620:	e1a00007 	mov	r0, r7
  459624:	e58da014 	str	sl, [sp, #20]
  459628:	e7943003 	ldr	r3, [r4, r3]
  45962c:	e58d201c 	str	r2, [sp, #28]
  459630:	e2833008 	add	r3, r3, #8	; 0x8
  459634:	e58d3010 	str	r3, [sp, #16]
  459638:	ebffe3a2 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45963c:	e3a01000 	mov	r1, #0	; 0x0
  459640:	e1a00007 	mov	r0, r7
  459644:	ebffe39d 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  459648:	e1a00006 	mov	r0, r6
  45964c:	eb0371d1 	bl	535d98 <_ZN10FileStream5CloseEv>
  459650:	e59f212c 	ldr	r2, [pc, #300]	; 459784 <_ZN8SaveGame14DateResumeGameEbRl+0x1e8>
  459654:	e59f312c 	ldr	r3, [pc, #300]	; 459788 <_ZN8SaveGame14DateResumeGameEbRl+0x1ec>
  459658:	e1a00006 	mov	r0, r6
  45965c:	e7942002 	ldr	r2, [r4, r2]
  459660:	e7943003 	ldr	r3, [r4, r3]
  459664:	e2822008 	add	r2, r2, #8	; 0x8
  459668:	e58d2010 	str	r2, [sp, #16]
  45966c:	e2833008 	add	r3, r3, #8	; 0x8
  459670:	e58d3000 	str	r3, [sp]
  459674:	eb03715b 	bl	535be8 <_ZN10FileStreamD1Ev>
  459678:	e1a0000a 	mov	r0, sl
  45967c:	ea000030 	b	459744 <_ZN8SaveGame14DateResumeGameEbRl+0x1a8>
  459680:	e59f1104 	ldr	r1, [pc, #260]	; 45978c <_ZN8SaveGame14DateResumeGameEbRl+0x1f0>
  459684:	e28d6020 	add	r6, sp, #32	; 0x20
  459688:	e3a02081 	mov	r2, #129	; 0x81
  45968c:	e1a00006 	mov	r0, r6
  459690:	e08f1001 	add	r1, pc, r1
  459694:	eb037129 	bl	535b40 <_ZN10FileStreamC1EPKci>
  459698:	e1a00006 	mov	r0, r6
  45969c:	eb037200 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  4596a0:	e250a000 	subs	sl, r0, #0	; 0x0
  4596a4:	0a00002d 	beq	459760 <_ZN8SaveGame14DateResumeGameEbRl+0x1c4>
  4596a8:	e28da010 	add	sl, sp, #16	; 0x10
  4596ac:	e1a02009 	mov	r2, r9
  4596b0:	e1a01006 	mov	r1, r6
  4596b4:	e1a0000a 	mov	r0, sl
  4596b8:	eb036eeb 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  4596bc:	e1a00007 	mov	r0, r7
  4596c0:	e1a0100a 	mov	r1, sl
  4596c4:	ebffe37d 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  4596c8:	e5889000 	str	r9, [r8]
  4596cc:	e1a00006 	mov	r0, r6
  4596d0:	eb03723e 	bl	535fd0 <_ZN10FileStream4SizeEv>
  4596d4:	e3500000 	cmp	r0, #0	; 0x0
  4596d8:	da00000d 	ble	459714 <_ZN8SaveGame14DateResumeGameEbRl+0x178>
  4596dc:	e59f309c 	ldr	r3, [pc, #156]	; 459780 <_ZN8SaveGame14DateResumeGameEbRl+0x1e4>
  4596e0:	e28d1e5a 	add	r1, sp, #1440	; 0x5a0
  4596e4:	e1a00007 	mov	r0, r7
  4596e8:	e7943003 	ldr	r3, [r4, r3]
  4596ec:	e2833008 	add	r3, r3, #8	; 0x8
  4596f0:	e52135a0 	str	r3, [r1, #-1440]!
  4596f4:	e1a0100d 	mov	r1, sp
  4596f8:	ebffe3c1 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  4596fc:	e59f3080 	ldr	r3, [pc, #128]	; 459784 <_ZN8SaveGame14DateResumeGameEbRl+0x1e8>
  459700:	e59d200c 	ldr	r2, [sp, #12]
  459704:	e7943003 	ldr	r3, [r4, r3]
  459708:	e5882000 	str	r2, [r8]
  45970c:	e2833008 	add	r3, r3, #8	; 0x8
  459710:	e58d3000 	str	r3, [sp]
  459714:	e3a01000 	mov	r1, #0	; 0x0
  459718:	e1a00007 	mov	r0, r7
  45971c:	ebffe367 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  459720:	e1a00006 	mov	r0, r6
  459724:	eb03719b 	bl	535d98 <_ZN10FileStream5CloseEv>
  459728:	e59f3058 	ldr	r3, [pc, #88]	; 459788 <_ZN8SaveGame14DateResumeGameEbRl+0x1ec>
  45972c:	e1a00006 	mov	r0, r6
  459730:	e7943003 	ldr	r3, [r4, r3]
  459734:	e2833008 	add	r3, r3, #8	; 0x8
  459738:	e58d3010 	str	r3, [sp, #16]
  45973c:	eb037129 	bl	535be8 <_ZN10FileStreamD1Ev>
  459740:	e3a00001 	mov	r0, #1	; 0x1
  459744:	e7943005 	ldr	r3, [r4, r5]
  459748:	e59d259c 	ldr	r2, [sp, #1436]
  45974c:	e5933000 	ldr	r3, [r3]
  459750:	e1520003 	cmp	r2, r3
  459754:	1a000005 	bne	459770 <_ZN8SaveGame14DateResumeGameEbRl+0x1d4>
  459758:	e28dde5a 	add	sp, sp, #1440	; 0x5a0
  45975c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  459760:	e1a00006 	mov	r0, r6
  459764:	eb03711f 	bl	535be8 <_ZN10FileStreamD1Ev>
  459768:	e1a0000a 	mov	r0, sl
  45976c:	eafffff4 	b	459744 <_ZN8SaveGame14DateResumeGameEbRl+0x1a8>
  459770:	ebfc5cad 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  459774:	00a2bef8 	.word	0x00a2bef8
  459778:	00004038 	.word	0x00004038
  45977c:	008de2e8 	.word	0x008de2e8
  459780:	00002d9c 	.word	0x00002d9c
  459784:	00003e40 	.word	0x00003e40
  459788:	00003058 	.word	0x00003058
  45978c:	008de234 	.word	0x008de234
