/* _ZN4Data15StoryWaitStolen4readEP11IStreamBase
 * Data::StoryWaitStolen::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18466
 * Address: 0x005f854c  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWaitStolen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18466
 * Status: analysis listing
 */

005f854c <_ZN4Data15StoryWaitStolen4readEP11IStreamBase>:
  5f854c:	e92d4070 	push	{r4, r5, r6, lr}
  5f8550:	e1a04001 	mov	r4, r1
  5f8554:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f8558:	e2801004 	add	r1, r0, #4	; 0x4
  5f855c:	e3a03000 	mov	r3, #0	; 0x0
  5f8560:	e1a05000 	mov	r5, r0
  5f8564:	e594c000 	ldr	ip, [r4]
  5f8568:	e1a00004 	mov	r0, r4
  5f856c:	e3a02004 	mov	r2, #4	; 0x4
  5f8570:	e1a0e00f 	mov	lr, pc
  5f8574:	e59cf014 	ldr	pc, [ip, #20]
  5f8578:	e3a03001 	mov	r3, #1	; 0x1
  5f857c:	e3530000 	cmp	r3, #0	; 0x0
  5f8580:	e58d3000 	str	r3, [sp]
  5f8584:	1a00000f 	bne	5f85c8 <_ZN4Data15StoryWaitStolen4readEP11IStreamBase+0x7c>
  5f8588:	e2853005 	add	r3, r5, #5	; 0x5
  5f858c:	e2852006 	add	r2, r5, #6	; 0x6
  5f8590:	e5d20001 	ldrb	r0, [r2, #1]
  5f8594:	e1520003 	cmp	r2, r3
  5f8598:	e5531001 	ldrb	r1, [r3, #-1]
  5f859c:	e0201001 	eor	r1, r0, r1
  5f85a0:	e5431001 	strb	r1, [r3, #-1]
  5f85a4:	e5d20001 	ldrb	r0, [r2, #1]
  5f85a8:	e0211000 	eor	r1, r1, r0
  5f85ac:	e5c21001 	strb	r1, [r2, #1]
  5f85b0:	e5530001 	ldrb	r0, [r3, #-1]
  5f85b4:	e2422001 	sub	r2, r2, #1	; 0x1
  5f85b8:	e0211000 	eor	r1, r1, r0
  5f85bc:	e5431001 	strb	r1, [r3, #-1]
  5f85c0:	e2833001 	add	r3, r3, #1	; 0x1
  5f85c4:	8afffff1 	bhi	5f8590 <_ZN4Data15StoryWaitStolen4readEP11IStreamBase+0x44>
  5f85c8:	e28d6004 	add	r6, sp, #4	; 0x4
  5f85cc:	e594c000 	ldr	ip, [r4]
  5f85d0:	e3a02001 	mov	r2, #1	; 0x1
  5f85d4:	e3a03000 	mov	r3, #0	; 0x0
  5f85d8:	e1a00004 	mov	r0, r4
  5f85dc:	e2851008 	add	r1, r5, #8	; 0x8
  5f85e0:	e1a0e00f 	mov	lr, pc
  5f85e4:	e59cf014 	ldr	pc, [ip, #20]
  5f85e8:	e3a02004 	mov	r2, #4	; 0x4
  5f85ec:	e3a03000 	mov	r3, #0	; 0x0
  5f85f0:	e594c000 	ldr	ip, [r4]
  5f85f4:	e1a00004 	mov	r0, r4
  5f85f8:	e1a01006 	mov	r1, r6
  5f85fc:	e1a0e00f 	mov	lr, pc
  5f8600:	e59cf014 	ldr	pc, [ip, #20]
  5f8604:	e285500c 	add	r5, r5, #12	; 0xc
  5f8608:	e1a00006 	mov	r0, r6
  5f860c:	eb0076e3 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f8610:	e59d1004 	ldr	r1, [sp, #4]
  5f8614:	e1a00005 	mov	r0, r5
  5f8618:	ebfd40c2 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f861c:	e1a00005 	mov	r0, r5
  5f8620:	eb007e2f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8624:	e59d2004 	ldr	r2, [sp, #4]
  5f8628:	e3a03000 	mov	r3, #0	; 0x0
  5f862c:	e1a01000 	mov	r1, r0
  5f8630:	e1a00004 	mov	r0, r4
  5f8634:	ebf65b79 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f8638:	e28dd008 	add	sp, sp, #8	; 0x8
  5f863c:	e8bd8070 	pop	{r4, r5, r6, pc}
