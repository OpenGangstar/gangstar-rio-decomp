/* _ZN4Data17ActorStopShooting4readEP11IStreamBase
 * Data::ActorStopShooting::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2659
 * Address: 0x005f14a8  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorStopShooting
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2659
 * Status: analysis listing
 */

005f14a8 <_ZN4Data17ActorStopShooting4readEP11IStreamBase>:
  5f14a8:	e92d4070 	push	{r4, r5, r6, lr}
  5f14ac:	e1a04001 	mov	r4, r1
  5f14b0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f14b4:	e2801004 	add	r1, r0, #4	; 0x4
  5f14b8:	e3a03000 	mov	r3, #0	; 0x0
  5f14bc:	e1a05000 	mov	r5, r0
  5f14c0:	e594c000 	ldr	ip, [r4]
  5f14c4:	e1a00004 	mov	r0, r4
  5f14c8:	e3a02004 	mov	r2, #4	; 0x4
  5f14cc:	e1a0e00f 	mov	lr, pc
  5f14d0:	e59cf014 	ldr	pc, [ip, #20]
  5f14d4:	e3a03001 	mov	r3, #1	; 0x1
  5f14d8:	e3530000 	cmp	r3, #0	; 0x0
  5f14dc:	e58d3000 	str	r3, [sp]
  5f14e0:	1a00000f 	bne	5f1524 <_ZN4Data17ActorStopShooting4readEP11IStreamBase+0x7c>
  5f14e4:	e2853005 	add	r3, r5, #5	; 0x5
  5f14e8:	e2852006 	add	r2, r5, #6	; 0x6
  5f14ec:	e5d20001 	ldrb	r0, [r2, #1]
  5f14f0:	e1530002 	cmp	r3, r2
  5f14f4:	e5531001 	ldrb	r1, [r3, #-1]
  5f14f8:	e0201001 	eor	r1, r0, r1
  5f14fc:	e5431001 	strb	r1, [r3, #-1]
  5f1500:	e5d20001 	ldrb	r0, [r2, #1]
  5f1504:	e0211000 	eor	r1, r1, r0
  5f1508:	e5c21001 	strb	r1, [r2, #1]
  5f150c:	e5530001 	ldrb	r0, [r3, #-1]
  5f1510:	e2422001 	sub	r2, r2, #1	; 0x1
  5f1514:	e0211000 	eor	r1, r1, r0
  5f1518:	e5431001 	strb	r1, [r3, #-1]
  5f151c:	e2833001 	add	r3, r3, #1	; 0x1
  5f1520:	3afffff1 	bcc	5f14ec <_ZN4Data17ActorStopShooting4readEP11IStreamBase+0x44>
  5f1524:	e28d6004 	add	r6, sp, #4	; 0x4
  5f1528:	e3a02004 	mov	r2, #4	; 0x4
  5f152c:	e3a03000 	mov	r3, #0	; 0x0
  5f1530:	e594c000 	ldr	ip, [r4]
  5f1534:	e1a00004 	mov	r0, r4
  5f1538:	e1a01006 	mov	r1, r6
  5f153c:	e1a0e00f 	mov	lr, pc
  5f1540:	e59cf014 	ldr	pc, [ip, #20]
  5f1544:	e2855008 	add	r5, r5, #8	; 0x8
  5f1548:	e1a00006 	mov	r0, r6
  5f154c:	eb009313 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1550:	e59d1004 	ldr	r1, [sp, #4]
  5f1554:	e1a00005 	mov	r0, r5
  5f1558:	ebfd5cf2 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f155c:	e1a00005 	mov	r0, r5
  5f1560:	eb009a5f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f1564:	e59d2004 	ldr	r2, [sp, #4]
  5f1568:	e3a03000 	mov	r3, #0	; 0x0
  5f156c:	e1a01000 	mov	r1, r0
  5f1570:	e1a00004 	mov	r0, r4
  5f1574:	ebf677a9 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f1578:	e28dd008 	add	sp, sp, #8	; 0x8
  5f157c:	e8bd8070 	pop	{r4, r5, r6, pc}
