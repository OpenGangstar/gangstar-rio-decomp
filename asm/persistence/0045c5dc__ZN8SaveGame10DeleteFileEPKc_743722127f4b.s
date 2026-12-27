/* _ZN8SaveGame10DeleteFileEPKc
 * SaveGame::DeleteFile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25559
 * Address: 0x0045c5dc  Size: 0x230
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25559
 * Status: analysis listing
 */

0045c5dc <_ZN8SaveGame10DeleteFileEPKc>:
  45c5dc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  45c5e0:	e59f4210 	ldr	r4, [pc, #528]	; 45c7f8 <_ZN8SaveGame10DeleteFileEPKc+0x21c>
  45c5e4:	e59fa210 	ldr	sl, [pc, #528]	; 45c7fc <_ZN8SaveGame10DeleteFileEPKc+0x220>
  45c5e8:	e24dde5d 	sub	sp, sp, #1488	; 0x5d0
  45c5ec:	e08f4004 	add	r4, pc, r4
  45c5f0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  45c5f4:	e28d6038 	add	r6, sp, #56	; 0x38
  45c5f8:	e1a09000 	mov	r9, r0
  45c5fc:	e794300a 	ldr	r3, [r4, sl]
  45c600:	e2466008 	sub	r6, r6, #8	; 0x8
  45c604:	e28d7048 	add	r7, sp, #72	; 0x48
  45c608:	e1a00006 	mov	r0, r6
  45c60c:	e2472004 	sub	r2, r7, #4	; 0x4
  45c610:	e1a08001 	mov	r8, r1
  45c614:	e5933000 	ldr	r3, [r3]
  45c618:	e28d5058 	add	r5, sp, #88	; 0x58
  45c61c:	e58d2008 	str	r2, [sp, #8]
  45c620:	e58d35d4 	str	r3, [sp, #1492]
  45c624:	ebffd6df 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  45c628:	e1a01006 	mov	r1, r6
  45c62c:	e1a00009 	mov	r0, r9
  45c630:	eb000220 	bl	45ceb8 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE>
  45c634:	e1a01008 	mov	r1, r8
  45c638:	e2452004 	sub	r2, r5, #4	; 0x4
  45c63c:	e58d000c 	str	r0, [sp, #12]
  45c640:	e59d0008 	ldr	r0, [sp, #8]
  45c644:	eb2048b4 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  45c648:	ebffff5f 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  45c64c:	e2452008 	sub	r2, r5, #8	; 0x8
  45c650:	e1a01000 	mov	r1, r0
  45c654:	e2470008 	sub	r0, r7, #8	; 0x8
  45c658:	eb2048af 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  45c65c:	e59d1040 	ldr	r1, [sp, #64]
  45c660:	e59d0044 	ldr	r0, [sp, #68]
  45c664:	e241300c 	sub	r3, r1, #12	; 0xc
  45c668:	e511c00c 	ldr	ip, [r1, #-12]
  45c66c:	e510200c 	ldr	r2, [r0, #-12]
  45c670:	e152000c 	cmp	r2, ip
  45c674:	13a0b000 	movne	fp, #0	; 0x0
  45c678:	0a000050 	beq	45c7c0 <_ZN8SaveGame10DeleteFileEPKc+0x1e4>
  45c67c:	e1a00003 	mov	r0, r3
  45c680:	e245100c 	sub	r1, r5, #12	; 0xc
  45c684:	eb20463b 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  45c688:	e35b0000 	cmp	fp, #0	; 0x0
  45c68c:	0a000013 	beq	45c6e0 <_ZN8SaveGame10DeleteFileEPKc+0x104>
  45c690:	e1a00008 	mov	r0, r8
  45c694:	e3a01080 	mov	r1, #128	; 0x80
  45c698:	eb036608 	bl	535ec0 <_ZN10FileStream6DeleteEPKci>
  45c69c:	e59d300c 	ldr	r3, [sp, #12]
  45c6a0:	e3530000 	cmp	r3, #0	; 0x0
  45c6a4:	1a000011 	bne	45c6f0 <_ZN8SaveGame10DeleteFileEPKc+0x114>
  45c6a8:	e59d0044 	ldr	r0, [sp, #68]
  45c6ac:	e1a01007 	mov	r1, r7
  45c6b0:	e240000c 	sub	r0, r0, #12	; 0xc
  45c6b4:	eb20462f 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  45c6b8:	e1a00006 	mov	r0, r6
  45c6bc:	ebffd6e3 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  45c6c0:	e794300a 	ldr	r3, [r4, sl]
  45c6c4:	e59d25d4 	ldr	r2, [sp, #1492]
  45c6c8:	e5933000 	ldr	r3, [r3]
  45c6cc:	e1520003 	cmp	r2, r3
  45c6d0:	1a000047 	bne	45c7f4 <_ZN8SaveGame10DeleteFileEPKc+0x218>
  45c6d4:	e28ddf77 	add	sp, sp, #476	; 0x1dc
  45c6d8:	e28ddb01 	add	sp, sp, #1024	; 0x400
  45c6dc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  45c6e0:	e1a00008 	mov	r0, r8
  45c6e4:	e3a01080 	mov	r1, #128	; 0x80
  45c6e8:	eb0365f4 	bl	535ec0 <_ZN10FileStream6DeleteEPKci>
  45c6ec:	eaffffed 	b	45c6a8 <_ZN8SaveGame10DeleteFileEPKc+0xcc>
  45c6f0:	e1a01008 	mov	r1, r8
  45c6f4:	e3a020b0 	mov	r2, #176	; 0xb0
  45c6f8:	e1a00005 	mov	r0, r5
  45c6fc:	eb03650f 	bl	535b40 <_ZN10FileStreamC1EPKci>
  45c700:	e1a00005 	mov	r0, r5
  45c704:	eb0365e6 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  45c708:	e3500000 	cmp	r0, #0	; 0x0
  45c70c:	0a000031 	beq	45c7d8 <_ZN8SaveGame10DeleteFileEPKc+0x1fc>
  45c710:	e28d8028 	add	r8, sp, #40	; 0x28
  45c714:	e3a02000 	mov	r2, #0	; 0x0
  45c718:	e2488008 	sub	r8, r8, #8	; 0x8
  45c71c:	e1a01005 	mov	r1, r5
  45c720:	e1a00008 	mov	r0, r8
  45c724:	eb0362d0 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  45c728:	e1a00009 	mov	r0, r9
  45c72c:	e1a01008 	mov	r1, r8
  45c730:	ebffd762 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45c734:	e1a01006 	mov	r1, r6
  45c738:	e1a00009 	mov	r0, r9
  45c73c:	e3053620 	movw	r3, #22048	; 0x5620
  45c740:	e3443446 	movt	r3, #17478	; 0x4446
  45c744:	e58d3034 	str	r3, [sp, #52]
  45c748:	ebffd75e 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45c74c:	e59f30ac 	ldr	r3, [pc, #172]	; 45c800 <_ZN8SaveGame10DeleteFileEPKc+0x224>
  45c750:	e28d1018 	add	r1, sp, #24	; 0x18
  45c754:	e1a00009 	mov	r0, r9
  45c758:	e2411008 	sub	r1, r1, #8	; 0x8
  45c75c:	e3042458 	movw	r2, #17496	; 0x4458
  45c760:	e7943003 	ldr	r3, [r4, r3]
  45c764:	e344254e 	movt	r2, #17742	; 0x454e
  45c768:	e58d2014 	str	r2, [sp, #20]
  45c76c:	e3e02000 	mvn	r2, #0	; 0x0
  45c770:	e2833008 	add	r3, r3, #8	; 0x8
  45c774:	e58d201c 	str	r2, [sp, #28]
  45c778:	e58d3010 	str	r3, [sp, #16]
  45c77c:	ebffd751 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45c780:	e1a00009 	mov	r0, r9
  45c784:	e3a01000 	mov	r1, #0	; 0x0
  45c788:	ebffd74c 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45c78c:	e1a00005 	mov	r0, r5
  45c790:	eb036580 	bl	535d98 <_ZN10FileStream5CloseEv>
  45c794:	e59f2068 	ldr	r2, [pc, #104]	; 45c804 <_ZN8SaveGame10DeleteFileEPKc+0x228>
  45c798:	e59f3068 	ldr	r3, [pc, #104]	; 45c808 <_ZN8SaveGame10DeleteFileEPKc+0x22c>
  45c79c:	e1a00005 	mov	r0, r5
  45c7a0:	e7942002 	ldr	r2, [r4, r2]
  45c7a4:	e7943003 	ldr	r3, [r4, r3]
  45c7a8:	e2822008 	add	r2, r2, #8	; 0x8
  45c7ac:	e58d2010 	str	r2, [sp, #16]
  45c7b0:	e2833008 	add	r3, r3, #8	; 0x8
  45c7b4:	e58d3020 	str	r3, [sp, #32]
  45c7b8:	eb03650a 	bl	535be8 <_ZN10FileStreamD1Ev>
  45c7bc:	eaffffb9 	b	45c6a8 <_ZN8SaveGame10DeleteFileEPKc+0xcc>
  45c7c0:	e58d3004 	str	r3, [sp, #4]
  45c7c4:	ebfc5152 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  45c7c8:	e59d3004 	ldr	r3, [sp, #4]
  45c7cc:	e270b001 	rsbs	fp, r0, #1	; 0x1
  45c7d0:	33a0b000 	movcc	fp, #0	; 0x0
  45c7d4:	eaffffa8 	b	45c67c <_ZN8SaveGame10DeleteFileEPKc+0xa0>
  45c7d8:	e1a00005 	mov	r0, r5
  45c7dc:	eb036501 	bl	535be8 <_ZN10FileStreamD1Ev>
  45c7e0:	e59d0008 	ldr	r0, [sp, #8]
  45c7e4:	eb204922 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  45c7e8:	e1a00006 	mov	r0, r6
  45c7ec:	ebffd697 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  45c7f0:	eaffffb2 	b	45c6c0 <_ZN8SaveGame10DeleteFileEPKc+0xe4>
  45c7f4:	ebfc508c 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  45c7f8:	00a28eb8 	.word	0x00a28eb8
  45c7fc:	00004038 	.word	0x00004038
  45c800:	000009d8 	.word	0x000009d8
  45c804:	00003e40 	.word	0x00003e40
  45c808:	00003058 	.word	0x00003058
