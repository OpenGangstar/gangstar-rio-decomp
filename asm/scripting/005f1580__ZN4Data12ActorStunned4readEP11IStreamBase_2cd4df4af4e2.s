/* _ZN4Data12ActorStunned4readEP11IStreamBase
 * Data::ActorStunned::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14514
 * Address: 0x005f1580  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorStunned
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14514
 * Status: analysis listing
 */

005f1580 <_ZN4Data12ActorStunned4readEP11IStreamBase>:
  5f1580:	e92d4070 	push	{r4, r5, r6, lr}
  5f1584:	e1a04001 	mov	r4, r1
  5f1588:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f158c:	e2801004 	add	r1, r0, #4	; 0x4
  5f1590:	e3a03000 	mov	r3, #0	; 0x0
  5f1594:	e1a05000 	mov	r5, r0
  5f1598:	e594c000 	ldr	ip, [r4]
  5f159c:	e1a00004 	mov	r0, r4
  5f15a0:	e3a02004 	mov	r2, #4	; 0x4
  5f15a4:	e1a0e00f 	mov	lr, pc
  5f15a8:	e59cf014 	ldr	pc, [ip, #20]
  5f15ac:	e3a03001 	mov	r3, #1	; 0x1
  5f15b0:	e3530000 	cmp	r3, #0	; 0x0
  5f15b4:	e58d3000 	str	r3, [sp]
  5f15b8:	1a00000f 	bne	5f15fc <_ZN4Data12ActorStunned4readEP11IStreamBase+0x7c>
  5f15bc:	e2853005 	add	r3, r5, #5	; 0x5
  5f15c0:	e2852006 	add	r2, r5, #6	; 0x6
  5f15c4:	e5d20001 	ldrb	r0, [r2, #1]
  5f15c8:	e1530002 	cmp	r3, r2
  5f15cc:	e5531001 	ldrb	r1, [r3, #-1]
  5f15d0:	e0201001 	eor	r1, r0, r1
  5f15d4:	e5431001 	strb	r1, [r3, #-1]
  5f15d8:	e5d20001 	ldrb	r0, [r2, #1]
  5f15dc:	e0211000 	eor	r1, r1, r0
  5f15e0:	e5c21001 	strb	r1, [r2, #1]
  5f15e4:	e5530001 	ldrb	r0, [r3, #-1]
  5f15e8:	e2422001 	sub	r2, r2, #1	; 0x1
  5f15ec:	e0211000 	eor	r1, r1, r0
  5f15f0:	e5431001 	strb	r1, [r3, #-1]
  5f15f4:	e2833001 	add	r3, r3, #1	; 0x1
  5f15f8:	3afffff1 	bcc	5f15c4 <_ZN4Data12ActorStunned4readEP11IStreamBase+0x44>
  5f15fc:	e28d6004 	add	r6, sp, #4	; 0x4
  5f1600:	e3a02004 	mov	r2, #4	; 0x4
  5f1604:	e3a03000 	mov	r3, #0	; 0x0
  5f1608:	e594c000 	ldr	ip, [r4]
  5f160c:	e1a00004 	mov	r0, r4
  5f1610:	e1a01006 	mov	r1, r6
  5f1614:	e1a0e00f 	mov	lr, pc
  5f1618:	e59cf014 	ldr	pc, [ip, #20]
  5f161c:	e2855008 	add	r5, r5, #8	; 0x8
  5f1620:	e1a00006 	mov	r0, r6
  5f1624:	eb0092dd 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1628:	e59d1004 	ldr	r1, [sp, #4]
  5f162c:	e1a00005 	mov	r0, r5
  5f1630:	ebfd5cbc 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1634:	e1a00005 	mov	r0, r5
  5f1638:	eb009a29 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f163c:	e59d2004 	ldr	r2, [sp, #4]
  5f1640:	e3a03000 	mov	r3, #0	; 0x0
  5f1644:	e1a01000 	mov	r1, r0
  5f1648:	e1a00004 	mov	r0, r4
  5f164c:	ebf67773 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f1650:	e28dd008 	add	sp, sp, #8	; 0x8
  5f1654:	e8bd8070 	pop	{r4, r5, r6, pc}
