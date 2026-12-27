/* _ZN13LightsManager15renameLightZoneEiSs
 * LightsManager::renameLightZone(int, std::basic_string<char, std::char_traits<char>, std::allocator<char> >)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3867
 * Address: 0x00512368  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightsManager; source candidate from embedded path
 * Source file candidate: LightsManager.cpp
 * Section: .text
 * Alias symbol indices: 3867
 * Status: analysis listing
 */

00512368 <_ZN13LightsManager15renameLightZoneEiSs>:
  512368:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  51236c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  512370:	e1a04000 	mov	r4, r0
  512374:	e1a0b001 	mov	fp, r1
  512378:	e28d0004 	add	r0, sp, #4	; 0x4
  51237c:	e5921000 	ldr	r1, [r2]
  512380:	e28d2014 	add	r2, sp, #20	; 0x14
  512384:	ebfb8b2f 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  512388:	e59d7004 	ldr	r7, [sp, #4]
  51238c:	e247900c 	sub	r9, r7, #12	; 0xc
  512390:	e517600c 	ldr	r6, [r7, #-12]
  512394:	e3560000 	cmp	r6, #0	; 0x0
  512398:	0a00003f 	beq	51249c <_ZN13LightsManager15renameLightZoneEiSs+0x134>
  51239c:	e5943004 	ldr	r3, [r4, #4]
  5123a0:	e5948000 	ldr	r8, [r4]
  5123a4:	e0683003 	rsb	r3, r8, r3
  5123a8:	e1a031c3 	asr	r3, r3, #3
  5123ac:	e083a083 	add	sl, r3, r3, lsl #1
  5123b0:	e08aa20a 	add	sl, sl, sl, lsl #4
  5123b4:	e08aa40a 	add	sl, sl, sl, lsl #8
  5123b8:	e08aa80a 	add	sl, sl, sl, lsl #16
  5123bc:	e093a10a 	adds	sl, r3, sl, lsl #2
  5123c0:	13a03000 	movne	r3, #0	; 0x0
  5123c4:	11a04003 	movne	r4, r3
  5123c8:	1a000002 	bne	5123d8 <_ZN13LightsManager15renameLightZoneEiSs+0x70>
  5123cc:	ea00001c 	b	512444 <_ZN13LightsManager15renameLightZoneEiSs+0xdc>
  5123d0:	e15a0004 	cmp	sl, r4
  5123d4:	9a00001a 	bls	512444 <_ZN13LightsManager15renameLightZoneEiSs+0xdc>
  5123d8:	e0833103 	add	r3, r3, r3, lsl #2
  5123dc:	e1a01007 	mov	r1, r7
  5123e0:	e2844001 	add	r4, r4, #1	; 0x1
  5123e4:	e0883183 	add	r3, r8, r3, lsl #3
  5123e8:	e5933004 	ldr	r3, [r3, #4]
  5123ec:	e1a00003 	mov	r0, r3
  5123f0:	e513500c 	ldr	r5, [r3, #-12]
  5123f4:	e1560005 	cmp	r6, r5
  5123f8:	31a02006 	movcc	r2, r6
  5123fc:	21a02005 	movcs	r2, r5
  512400:	ebf97a43 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  512404:	e1a03004 	mov	r3, r4
  512408:	e3500000 	cmp	r0, #0	; 0x0
  51240c:	1affffef 	bne	5123d0 <_ZN13LightsManager15renameLightZoneEiSs+0x68>
  512410:	e1560005 	cmp	r6, r5
  512414:	1affffed 	bne	5123d0 <_ZN13LightsManager15renameLightZoneEiSs+0x68>
  512418:	e59f00b0 	ldr	r0, [pc, #176]	; 5124d0 <_ZN13LightsManager15renameLightZoneEiSs+0x168>
  51241c:	e08f0000 	add	r0, pc, r0
  512420:	eb0fcab8 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  512424:	e59d4004 	ldr	r4, [sp, #4]
  512428:	e59f30a4 	ldr	r3, [pc, #164]	; 5124d4 <_ZN13LightsManager15renameLightZoneEiSs+0x16c>
  51242c:	e244400c 	sub	r4, r4, #12	; 0xc
  512430:	e79f3003 	ldr	r3, [pc, r3]
  512434:	e1540003 	cmp	r4, r3
  512438:	1a00001b 	bne	5124ac <_ZN13LightsManager15renameLightZoneEiSs+0x144>
  51243c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  512440:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  512444:	e08bb10b 	add	fp, fp, fp, lsl #2
  512448:	e088818b 	add	r8, r8, fp, lsl #3
  51244c:	e5983004 	ldr	r3, [r8, #4]
  512450:	e1570003 	cmp	r7, r3
  512454:	0a00000c 	beq	51248c <_ZN13LightsManager15renameLightZoneEiSs+0x124>
  512458:	e28d400c 	add	r4, sp, #12	; 0xc
  51245c:	e1a00009 	mov	r0, r9
  512460:	e1a01004 	mov	r1, r4
  512464:	e28d2008 	add	r2, sp, #8	; 0x8
  512468:	ebfbcb0c 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  51246c:	e1a01004 	mov	r1, r4
  512470:	e1a05000 	mov	r5, r0
  512474:	e5980004 	ldr	r0, [r8, #4]
  512478:	e240000c 	sub	r0, r0, #12	; 0xc
  51247c:	ebfbcaf7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  512480:	e5885004 	str	r5, [r8, #4]
  512484:	e59d9004 	ldr	r9, [sp, #4]
  512488:	e249900c 	sub	r9, r9, #12	; 0xc
  51248c:	e1a00009 	mov	r0, r9
  512490:	e28d1010 	add	r1, sp, #16	; 0x10
  512494:	ebfbcaf1 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  512498:	eaffffe7 	b	51243c <_ZN13LightsManager15renameLightZoneEiSs+0xd4>
  51249c:	e59f0034 	ldr	r0, [pc, #52]	; 5124d8 <_ZN13LightsManager15renameLightZoneEiSs+0x170>
  5124a0:	e08f0000 	add	r0, pc, r0
  5124a4:	eb0fca97 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5124a8:	eaffffdd 	b	512424 <_ZN13LightsManager15renameLightZoneEiSs+0xbc>
  5124ac:	e2840008 	add	r0, r4, #8	; 0x8
  5124b0:	e3e01000 	mvn	r1, #0	; 0x0
  5124b4:	eb1dc689 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5124b8:	e3500000 	cmp	r0, #0	; 0x0
  5124bc:	caffffde 	bgt	51243c <_ZN13LightsManager15renameLightZoneEiSs+0xd4>
  5124c0:	e1a00004 	mov	r0, r4
  5124c4:	e3a01000 	mov	r1, #0	; 0x0
  5124c8:	ebf9e7ac 	bl	38c380 <_Z10CustomFreePvi>
  5124cc:	eaffffda 	b	51243c <_ZN13LightsManager15renameLightZoneEiSs+0xd4>
  5124d0:	00832008 	.word	0x00832008
  5124d4:	0097722c 	.word	0x0097722c
  5124d8:	00831f20 	.word	0x00831f20
