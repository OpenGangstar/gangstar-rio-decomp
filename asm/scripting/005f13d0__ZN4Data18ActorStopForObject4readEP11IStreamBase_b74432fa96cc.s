/* _ZN4Data18ActorStopForObject4readEP11IStreamBase
 * Data::ActorStopForObject::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17248
 * Address: 0x005f13d0  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorStopForObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17248
 * Status: analysis listing
 */

005f13d0 <_ZN4Data18ActorStopForObject4readEP11IStreamBase>:
  5f13d0:	e92d4070 	push	{r4, r5, r6, lr}
  5f13d4:	e1a04001 	mov	r4, r1
  5f13d8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f13dc:	e2801004 	add	r1, r0, #4	; 0x4
  5f13e0:	e3a03000 	mov	r3, #0	; 0x0
  5f13e4:	e1a05000 	mov	r5, r0
  5f13e8:	e594c000 	ldr	ip, [r4]
  5f13ec:	e1a00004 	mov	r0, r4
  5f13f0:	e3a02004 	mov	r2, #4	; 0x4
  5f13f4:	e1a0e00f 	mov	lr, pc
  5f13f8:	e59cf014 	ldr	pc, [ip, #20]
  5f13fc:	e3a03001 	mov	r3, #1	; 0x1
  5f1400:	e3530000 	cmp	r3, #0	; 0x0
  5f1404:	e58d3000 	str	r3, [sp]
  5f1408:	1a00000f 	bne	5f144c <_ZN4Data18ActorStopForObject4readEP11IStreamBase+0x7c>
  5f140c:	e2853005 	add	r3, r5, #5	; 0x5
  5f1410:	e2852006 	add	r2, r5, #6	; 0x6
  5f1414:	e5d20001 	ldrb	r0, [r2, #1]
  5f1418:	e1530002 	cmp	r3, r2
  5f141c:	e5531001 	ldrb	r1, [r3, #-1]
  5f1420:	e0201001 	eor	r1, r0, r1
  5f1424:	e5431001 	strb	r1, [r3, #-1]
  5f1428:	e5d20001 	ldrb	r0, [r2, #1]
  5f142c:	e0211000 	eor	r1, r1, r0
  5f1430:	e5c21001 	strb	r1, [r2, #1]
  5f1434:	e5530001 	ldrb	r0, [r3, #-1]
  5f1438:	e2422001 	sub	r2, r2, #1	; 0x1
  5f143c:	e0211000 	eor	r1, r1, r0
  5f1440:	e5431001 	strb	r1, [r3, #-1]
  5f1444:	e2833001 	add	r3, r3, #1	; 0x1
  5f1448:	3afffff1 	bcc	5f1414 <_ZN4Data18ActorStopForObject4readEP11IStreamBase+0x44>
  5f144c:	e28d6004 	add	r6, sp, #4	; 0x4
  5f1450:	e3a02004 	mov	r2, #4	; 0x4
  5f1454:	e3a03000 	mov	r3, #0	; 0x0
  5f1458:	e594c000 	ldr	ip, [r4]
  5f145c:	e1a00004 	mov	r0, r4
  5f1460:	e1a01006 	mov	r1, r6
  5f1464:	e1a0e00f 	mov	lr, pc
  5f1468:	e59cf014 	ldr	pc, [ip, #20]
  5f146c:	e2855008 	add	r5, r5, #8	; 0x8
  5f1470:	e1a00006 	mov	r0, r6
  5f1474:	eb009349 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1478:	e59d1004 	ldr	r1, [sp, #4]
  5f147c:	e1a00005 	mov	r0, r5
  5f1480:	ebfd5d28 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1484:	e1a00005 	mov	r0, r5
  5f1488:	eb009a95 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f148c:	e59d2004 	ldr	r2, [sp, #4]
  5f1490:	e3a03000 	mov	r3, #0	; 0x0
  5f1494:	e1a01000 	mov	r1, r0
  5f1498:	e1a00004 	mov	r0, r4
  5f149c:	ebf677df 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f14a0:	e28dd008 	add	sp, sp, #8	; 0x8
  5f14a4:	e8bd8070 	pop	{r4, r5, r6, pc}
