/* _ZN4Data15ObjectHighlight4readEP11IStreamBase
 * Data::ObjectHighlight::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 670
 * Address: 0x005f4498  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectHighlight
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 670
 * Status: analysis listing
 */

005f4498 <_ZN4Data15ObjectHighlight4readEP11IStreamBase>:
  5f4498:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f449c:	e1a04001 	mov	r4, r1
  5f44a0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f44a4:	e2801004 	add	r1, r0, #4	; 0x4
  5f44a8:	e3a03000 	mov	r3, #0	; 0x0
  5f44ac:	e1a05000 	mov	r5, r0
  5f44b0:	e594c000 	ldr	ip, [r4]
  5f44b4:	e1a00004 	mov	r0, r4
  5f44b8:	e3a02004 	mov	r2, #4	; 0x4
  5f44bc:	e1a0e00f 	mov	lr, pc
  5f44c0:	e59cf014 	ldr	pc, [ip, #20]
  5f44c4:	e3a03001 	mov	r3, #1	; 0x1
  5f44c8:	e3530000 	cmp	r3, #0	; 0x0
  5f44cc:	e58d3000 	str	r3, [sp]
  5f44d0:	1a00000f 	bne	5f4514 <_ZN4Data15ObjectHighlight4readEP11IStreamBase+0x7c>
  5f44d4:	e2853005 	add	r3, r5, #5	; 0x5
  5f44d8:	e2852006 	add	r2, r5, #6	; 0x6
  5f44dc:	e5d20001 	ldrb	r0, [r2, #1]
  5f44e0:	e1530002 	cmp	r3, r2
  5f44e4:	e5531001 	ldrb	r1, [r3, #-1]
  5f44e8:	e0201001 	eor	r1, r0, r1
  5f44ec:	e5431001 	strb	r1, [r3, #-1]
  5f44f0:	e5d20001 	ldrb	r0, [r2, #1]
  5f44f4:	e0211000 	eor	r1, r1, r0
  5f44f8:	e5c21001 	strb	r1, [r2, #1]
  5f44fc:	e5530001 	ldrb	r0, [r3, #-1]
  5f4500:	e2422001 	sub	r2, r2, #1	; 0x1
  5f4504:	e0211000 	eor	r1, r1, r0
  5f4508:	e5431001 	strb	r1, [r3, #-1]
  5f450c:	e2833001 	add	r3, r3, #1	; 0x1
  5f4510:	3afffff1 	bcc	5f44dc <_ZN4Data15ObjectHighlight4readEP11IStreamBase+0x44>
  5f4514:	e2857008 	add	r7, r5, #8	; 0x8
  5f4518:	e594c000 	ldr	ip, [r4]
  5f451c:	e3a02004 	mov	r2, #4	; 0x4
  5f4520:	e3a03000 	mov	r3, #0	; 0x0
  5f4524:	e1a00004 	mov	r0, r4
  5f4528:	e1a01007 	mov	r1, r7
  5f452c:	e1a0e00f 	mov	lr, pc
  5f4530:	e59cf014 	ldr	pc, [ip, #20]
  5f4534:	e28d6004 	add	r6, sp, #4	; 0x4
  5f4538:	e1a00007 	mov	r0, r7
  5f453c:	e285500c 	add	r5, r5, #12	; 0xc
  5f4540:	ebfd4ea0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4544:	e3a02004 	mov	r2, #4	; 0x4
  5f4548:	e3a03000 	mov	r3, #0	; 0x0
  5f454c:	e594c000 	ldr	ip, [r4]
  5f4550:	e1a00004 	mov	r0, r4
  5f4554:	e1a01006 	mov	r1, r6
  5f4558:	e1a0e00f 	mov	lr, pc
  5f455c:	e59cf014 	ldr	pc, [ip, #20]
  5f4560:	e1a00006 	mov	r0, r6
  5f4564:	eb00870d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4568:	e59d1004 	ldr	r1, [sp, #4]
  5f456c:	e1a00005 	mov	r0, r5
  5f4570:	ebfd50ec 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4574:	e1a00005 	mov	r0, r5
  5f4578:	eb008e59 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f457c:	e59d2004 	ldr	r2, [sp, #4]
  5f4580:	e3a03000 	mov	r3, #0	; 0x0
  5f4584:	e1a01000 	mov	r1, r0
  5f4588:	e1a00004 	mov	r0, r4
  5f458c:	ebf66ba3 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4590:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f4594:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
