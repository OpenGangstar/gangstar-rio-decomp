/* _ZN8SaveGame14DateLaunchGameEbRl
 * SaveGame::DateLaunchGame(bool, long&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28790
 * Address: 0x004593a8  Size: 0x1f4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28790
 * Status: analysis listing
 */

004593a8 <_ZN8SaveGame14DateLaunchGameEbRl>:
  4593a8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4593ac:	e59f41cc 	ldr	r4, [pc, #460]	; 459580 <_ZN8SaveGame14DateLaunchGameEbRl+0x1d8>
  4593b0:	e59f51cc 	ldr	r5, [pc, #460]	; 459584 <_ZN8SaveGame14DateLaunchGameEbRl+0x1dc>
  4593b4:	e24dde5a 	sub	sp, sp, #1440	; 0x5a0
  4593b8:	e08f4004 	add	r4, pc, r4
  4593bc:	e2519000 	subs	r9, r1, #0	; 0x0
  4593c0:	e1a07000 	mov	r7, r0
  4593c4:	e1a08002 	mov	r8, r2
  4593c8:	e7943005 	ldr	r3, [r4, r5]
  4593cc:	e5933000 	ldr	r3, [r3]
  4593d0:	e58d359c 	str	r3, [sp, #1436]
  4593d4:	0a00002c 	beq	45948c <_ZN8SaveGame14DateLaunchGameEbRl+0xe4>
  4593d8:	e59f11a8 	ldr	r1, [pc, #424]	; 459588 <_ZN8SaveGame14DateLaunchGameEbRl+0x1e0>
  4593dc:	e28d6020 	add	r6, sp, #32	; 0x20
  4593e0:	e3a020b0 	mov	r2, #176	; 0xb0
  4593e4:	e1a00006 	mov	r0, r6
  4593e8:	e08f1001 	add	r1, pc, r1
  4593ec:	eb0371d3 	bl	535b40 <_ZN10FileStreamC1EPKci>
  4593f0:	e1a00006 	mov	r0, r6
  4593f4:	eb0372aa 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  4593f8:	e250a000 	subs	sl, r0, #0	; 0x0
  4593fc:	0a00005a 	beq	45956c <_ZN8SaveGame14DateLaunchGameEbRl+0x1c4>
  459400:	e3a02000 	mov	r2, #0	; 0x0
  459404:	e1a01006 	mov	r1, r6
  459408:	e1a0000d 	mov	r0, sp
  45940c:	e3a0a001 	mov	sl, #1	; 0x1
  459410:	eb036f95 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  459414:	e1a00007 	mov	r0, r7
  459418:	e1a0100d 	mov	r1, sp
  45941c:	ebffe427 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  459420:	e59f3164 	ldr	r3, [pc, #356]	; 45958c <_ZN8SaveGame14DateLaunchGameEbRl+0x1e4>
  459424:	e5982000 	ldr	r2, [r8]
  459428:	e28d1010 	add	r1, sp, #16	; 0x10
  45942c:	e1a00007 	mov	r0, r7
  459430:	e58da014 	str	sl, [sp, #20]
  459434:	e7943003 	ldr	r3, [r4, r3]
  459438:	e58d201c 	str	r2, [sp, #28]
  45943c:	e2833008 	add	r3, r3, #8	; 0x8
  459440:	e58d3010 	str	r3, [sp, #16]
  459444:	ebffe41f 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  459448:	e3a01000 	mov	r1, #0	; 0x0
  45944c:	e1a00007 	mov	r0, r7
  459450:	ebffe41a 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  459454:	e1a00006 	mov	r0, r6
  459458:	eb03724e 	bl	535d98 <_ZN10FileStream5CloseEv>
  45945c:	e59f212c 	ldr	r2, [pc, #300]	; 459590 <_ZN8SaveGame14DateLaunchGameEbRl+0x1e8>
  459460:	e59f312c 	ldr	r3, [pc, #300]	; 459594 <_ZN8SaveGame14DateLaunchGameEbRl+0x1ec>
  459464:	e1a00006 	mov	r0, r6
  459468:	e7942002 	ldr	r2, [r4, r2]
  45946c:	e7943003 	ldr	r3, [r4, r3]
  459470:	e2822008 	add	r2, r2, #8	; 0x8
  459474:	e58d2010 	str	r2, [sp, #16]
  459478:	e2833008 	add	r3, r3, #8	; 0x8
  45947c:	e58d3000 	str	r3, [sp]
  459480:	eb0371d8 	bl	535be8 <_ZN10FileStreamD1Ev>
  459484:	e1a0000a 	mov	r0, sl
  459488:	ea000030 	b	459550 <_ZN8SaveGame14DateLaunchGameEbRl+0x1a8>
  45948c:	e59f1104 	ldr	r1, [pc, #260]	; 459598 <_ZN8SaveGame14DateLaunchGameEbRl+0x1f0>
  459490:	e28d6020 	add	r6, sp, #32	; 0x20
  459494:	e3a02081 	mov	r2, #129	; 0x81
  459498:	e1a00006 	mov	r0, r6
  45949c:	e08f1001 	add	r1, pc, r1
  4594a0:	eb0371a6 	bl	535b40 <_ZN10FileStreamC1EPKci>
  4594a4:	e1a00006 	mov	r0, r6
  4594a8:	eb03727d 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  4594ac:	e250a000 	subs	sl, r0, #0	; 0x0
  4594b0:	0a00002d 	beq	45956c <_ZN8SaveGame14DateLaunchGameEbRl+0x1c4>
  4594b4:	e28da010 	add	sl, sp, #16	; 0x10
  4594b8:	e1a02009 	mov	r2, r9
  4594bc:	e1a01006 	mov	r1, r6
  4594c0:	e1a0000a 	mov	r0, sl
  4594c4:	eb036f68 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  4594c8:	e1a00007 	mov	r0, r7
  4594cc:	e1a0100a 	mov	r1, sl
  4594d0:	ebffe3fa 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  4594d4:	e5889000 	str	r9, [r8]
  4594d8:	e1a00006 	mov	r0, r6
  4594dc:	eb0372bb 	bl	535fd0 <_ZN10FileStream4SizeEv>
  4594e0:	e3500000 	cmp	r0, #0	; 0x0
  4594e4:	da00000d 	ble	459520 <_ZN8SaveGame14DateLaunchGameEbRl+0x178>
  4594e8:	e59f309c 	ldr	r3, [pc, #156]	; 45958c <_ZN8SaveGame14DateLaunchGameEbRl+0x1e4>
  4594ec:	e28d1e5a 	add	r1, sp, #1440	; 0x5a0
  4594f0:	e1a00007 	mov	r0, r7
  4594f4:	e7943003 	ldr	r3, [r4, r3]
  4594f8:	e2833008 	add	r3, r3, #8	; 0x8
  4594fc:	e52135a0 	str	r3, [r1, #-1440]!
  459500:	e1a0100d 	mov	r1, sp
  459504:	ebffe43e 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459508:	e59f3080 	ldr	r3, [pc, #128]	; 459590 <_ZN8SaveGame14DateLaunchGameEbRl+0x1e8>
  45950c:	e59d200c 	ldr	r2, [sp, #12]
  459510:	e7943003 	ldr	r3, [r4, r3]
  459514:	e5882000 	str	r2, [r8]
  459518:	e2833008 	add	r3, r3, #8	; 0x8
  45951c:	e58d3000 	str	r3, [sp]
  459520:	e3a01000 	mov	r1, #0	; 0x0
  459524:	e1a00007 	mov	r0, r7
  459528:	ebffe3e4 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45952c:	e1a00006 	mov	r0, r6
  459530:	eb037218 	bl	535d98 <_ZN10FileStream5CloseEv>
  459534:	e59f3058 	ldr	r3, [pc, #88]	; 459594 <_ZN8SaveGame14DateLaunchGameEbRl+0x1ec>
  459538:	e1a00006 	mov	r0, r6
  45953c:	e7943003 	ldr	r3, [r4, r3]
  459540:	e2833008 	add	r3, r3, #8	; 0x8
  459544:	e58d3010 	str	r3, [sp, #16]
  459548:	eb0371a6 	bl	535be8 <_ZN10FileStreamD1Ev>
  45954c:	e3a00001 	mov	r0, #1	; 0x1
  459550:	e7943005 	ldr	r3, [r4, r5]
  459554:	e59d259c 	ldr	r2, [sp, #1436]
  459558:	e5933000 	ldr	r3, [r3]
  45955c:	e1520003 	cmp	r2, r3
  459560:	1a000005 	bne	45957c <_ZN8SaveGame14DateLaunchGameEbRl+0x1d4>
  459564:	e28dde5a 	add	sp, sp, #1440	; 0x5a0
  459568:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  45956c:	e1a00006 	mov	r0, r6
  459570:	eb03719c 	bl	535be8 <_ZN10FileStreamD1Ev>
  459574:	e1a0000a 	mov	r0, sl
  459578:	eafffff4 	b	459550 <_ZN8SaveGame14DateLaunchGameEbRl+0x1a8>
  45957c:	ebfc5d2a 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  459580:	00a2c0ec 	.word	0x00a2c0ec
  459584:	00004038 	.word	0x00004038
  459588:	008de4d0 	.word	0x008de4d0
  45958c:	00002d9c 	.word	0x00002d9c
  459590:	00003e40 	.word	0x00003e40
  459594:	00003058 	.word	0x00003058
  459598:	008de41c 	.word	0x008de41c
