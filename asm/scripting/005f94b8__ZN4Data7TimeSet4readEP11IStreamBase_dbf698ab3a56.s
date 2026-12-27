/* _ZN4Data7TimeSet4readEP11IStreamBase
 * Data::TimeSet::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28017
 * Address: 0x005f94b8  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::TimeSet
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28017
 * Status: analysis listing
 */

005f94b8 <_ZN4Data7TimeSet4readEP11IStreamBase>:
  5f94b8:	e92d4070 	push	{r4, r5, r6, lr}
  5f94bc:	e1a04001 	mov	r4, r1
  5f94c0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f94c4:	e2801004 	add	r1, r0, #4	; 0x4
  5f94c8:	e3a03000 	mov	r3, #0	; 0x0
  5f94cc:	e1a05000 	mov	r5, r0
  5f94d0:	e594c000 	ldr	ip, [r4]
  5f94d4:	e1a00004 	mov	r0, r4
  5f94d8:	e3a02004 	mov	r2, #4	; 0x4
  5f94dc:	e1a0e00f 	mov	lr, pc
  5f94e0:	e59cf014 	ldr	pc, [ip, #20]
  5f94e4:	e3a03001 	mov	r3, #1	; 0x1
  5f94e8:	e3530000 	cmp	r3, #0	; 0x0
  5f94ec:	e58d3004 	str	r3, [sp, #4]
  5f94f0:	1a00000f 	bne	5f9534 <_ZN4Data7TimeSet4readEP11IStreamBase+0x7c>
  5f94f4:	e2853005 	add	r3, r5, #5	; 0x5
  5f94f8:	e2852006 	add	r2, r5, #6	; 0x6
  5f94fc:	e5d20001 	ldrb	r0, [r2, #1]
  5f9500:	e1530002 	cmp	r3, r2
  5f9504:	e5531001 	ldrb	r1, [r3, #-1]
  5f9508:	e0201001 	eor	r1, r0, r1
  5f950c:	e5431001 	strb	r1, [r3, #-1]
  5f9510:	e5d20001 	ldrb	r0, [r2, #1]
  5f9514:	e0211000 	eor	r1, r1, r0
  5f9518:	e5c21001 	strb	r1, [r2, #1]
  5f951c:	e5530001 	ldrb	r0, [r3, #-1]
  5f9520:	e2422001 	sub	r2, r2, #1	; 0x1
  5f9524:	e0211000 	eor	r1, r1, r0
  5f9528:	e5431001 	strb	r1, [r3, #-1]
  5f952c:	e2833001 	add	r3, r3, #1	; 0x1
  5f9530:	3afffff1 	bcc	5f94fc <_ZN4Data7TimeSet4readEP11IStreamBase+0x44>
  5f9534:	e2856008 	add	r6, r5, #8	; 0x8
  5f9538:	e594c000 	ldr	ip, [r4]
  5f953c:	e3a02004 	mov	r2, #4	; 0x4
  5f9540:	e3a03000 	mov	r3, #0	; 0x0
  5f9544:	e1a00004 	mov	r0, r4
  5f9548:	e1a01006 	mov	r1, r6
  5f954c:	e1a0e00f 	mov	lr, pc
  5f9550:	e59cf014 	ldr	pc, [ip, #20]
  5f9554:	e285500c 	add	r5, r5, #12	; 0xc
  5f9558:	e1a00006 	mov	r0, r6
  5f955c:	ebfd3a99 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9560:	e1a00004 	mov	r0, r4
  5f9564:	e594c000 	ldr	ip, [r4]
  5f9568:	e1a01005 	mov	r1, r5
  5f956c:	e3a02004 	mov	r2, #4	; 0x4
  5f9570:	e3a03000 	mov	r3, #0	; 0x0
  5f9574:	e1a0e00f 	mov	lr, pc
  5f9578:	e59cf014 	ldr	pc, [ip, #20]
  5f957c:	e1a00005 	mov	r0, r5
  5f9580:	ebfd3a90 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9584:	e28dd008 	add	sp, sp, #8	; 0x8
  5f9588:	e8bd8070 	pop	{r4, r5, r6, pc}
