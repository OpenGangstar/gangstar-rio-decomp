/* _ZN15WorldDescriptorC1EPKc
 * WorldDescriptor::WorldDescriptor(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30237
 * Address: 0x003f1420  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30237
 * Status: analysis listing
 */

003f1420 <_ZN15WorldDescriptorC1EPKc>:
  3f1420:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3f1424:	e59f60e8 	ldr	r6, [pc, #232]	; 3f1514 <_ZN15WorldDescriptorC1EPKc+0xf4>
  3f1428:	e1a04000 	mov	r4, r0
  3f142c:	e59f00e4 	ldr	r0, [pc, #228]	; 3f1518 <_ZN15WorldDescriptorC1EPKc+0xf8>
  3f1430:	e08f6006 	add	r6, pc, r6
  3f1434:	e59f30e0 	ldr	r3, [pc, #224]	; 3f151c <_ZN15WorldDescriptorC1EPKc+0xfc>
  3f1438:	e24dde43 	sub	sp, sp, #1072	; 0x430
  3f143c:	e3a02001 	mov	r2, #1	; 0x1
  3f1440:	e7968000 	ldr	r8, [r6, r0]
  3f1444:	e24dd008 	sub	sp, sp, #8	; 0x8
  3f1448:	e7963003 	ldr	r3, [r6, r3]
  3f144c:	e28d7018 	add	r7, sp, #24	; 0x18
  3f1450:	e2477004 	sub	r7, r7, #4	; 0x4
  3f1454:	e28d5008 	add	r5, sp, #8	; 0x8
  3f1458:	e598c000 	ldr	ip, [r8]
  3f145c:	e283300c 	add	r3, r3, #12	; 0xc
  3f1460:	e2455004 	sub	r5, r5, #4	; 0x4
  3f1464:	e5843014 	str	r3, [r4, #20]
  3f1468:	e5843004 	str	r3, [r4, #4]
  3f146c:	e1a00007 	mov	r0, r7
  3f1470:	e5843008 	str	r3, [r4, #8]
  3f1474:	e584300c 	str	r3, [r4, #12]
  3f1478:	e58dc434 	str	ip, [sp, #1076]
  3f147c:	eb05136d 	bl	536238 <_ZN9ResStreamC1EPKci>
  3f1480:	e3a02001 	mov	r2, #1	; 0x1
  3f1484:	e1a01007 	mov	r1, r7
  3f1488:	e1a00005 	mov	r0, r5
  3f148c:	eb050f76 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  3f1490:	e1a00005 	mov	r0, r5
  3f1494:	eb050fd3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3f1498:	e1a01004 	mov	r1, r4
  3f149c:	e4810004 	str	r0, [r1], #4
  3f14a0:	e1a00005 	mov	r0, r5
  3f14a4:	eb05106a 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f14a8:	e1a00005 	mov	r0, r5
  3f14ac:	e2841008 	add	r1, r4, #8	; 0x8
  3f14b0:	eb051067 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f14b4:	e284100c 	add	r1, r4, #12	; 0xc
  3f14b8:	e1a00005 	mov	r0, r5
  3f14bc:	eb051064 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f14c0:	e1a00005 	mov	r0, r5
  3f14c4:	eb050fc7 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3f14c8:	e2841014 	add	r1, r4, #20	; 0x14
  3f14cc:	e5840010 	str	r0, [r4, #16]
  3f14d0:	e1a00005 	mov	r0, r5
  3f14d4:	eb05105e 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3f14d8:	e59f3040 	ldr	r3, [pc, #64]	; 3f1520 <_ZN15WorldDescriptorC1EPKc+0x100>
  3f14dc:	e1a00007 	mov	r0, r7
  3f14e0:	e7963003 	ldr	r3, [r6, r3]
  3f14e4:	e2833008 	add	r3, r3, #8	; 0x8
  3f14e8:	e58d3004 	str	r3, [sp, #4]
  3f14ec:	eb051384 	bl	536304 <_ZN9ResStreamD1Ev>
  3f14f0:	e59d2434 	ldr	r2, [sp, #1076]
  3f14f4:	e5983000 	ldr	r3, [r8]
  3f14f8:	e1a00004 	mov	r0, r4
  3f14fc:	e1520003 	cmp	r2, r3
  3f1500:	1a000002 	bne	3f1510 <_ZN15WorldDescriptorC1EPKc+0xf0>
  3f1504:	e28dd038 	add	sp, sp, #56	; 0x38
  3f1508:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3f150c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3f1510:	ebfdfd45 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3f1514:	00a94074 	.word	0x00a94074
  3f1518:	00004038 	.word	0x00004038
  3f151c:	000041b8 	.word	0x000041b8
  3f1520:	00003058 	.word	0x00003058
