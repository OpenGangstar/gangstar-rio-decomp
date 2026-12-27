/* _ZN4Data11ActorReload4readEP11IStreamBase
 * Data::ActorReload::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35646
 * Address: 0x005ef538  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorReload
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35646
 * Status: analysis listing
 */

005ef538 <_ZN4Data11ActorReload4readEP11IStreamBase>:
  5ef538:	e92d4070 	push	{r4, r5, r6, lr}
  5ef53c:	e1a04001 	mov	r4, r1
  5ef540:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ef544:	e2801004 	add	r1, r0, #4	; 0x4
  5ef548:	e3a03000 	mov	r3, #0	; 0x0
  5ef54c:	e1a05000 	mov	r5, r0
  5ef550:	e594c000 	ldr	ip, [r4]
  5ef554:	e1a00004 	mov	r0, r4
  5ef558:	e3a02004 	mov	r2, #4	; 0x4
  5ef55c:	e1a0e00f 	mov	lr, pc
  5ef560:	e59cf014 	ldr	pc, [ip, #20]
  5ef564:	e3a03001 	mov	r3, #1	; 0x1
  5ef568:	e3530000 	cmp	r3, #0	; 0x0
  5ef56c:	e58d3000 	str	r3, [sp]
  5ef570:	1a00000f 	bne	5ef5b4 <_ZN4Data11ActorReload4readEP11IStreamBase+0x7c>
  5ef574:	e2853005 	add	r3, r5, #5	; 0x5
  5ef578:	e2852006 	add	r2, r5, #6	; 0x6
  5ef57c:	e5d20001 	ldrb	r0, [r2, #1]
  5ef580:	e1530002 	cmp	r3, r2
  5ef584:	e5531001 	ldrb	r1, [r3, #-1]
  5ef588:	e0201001 	eor	r1, r0, r1
  5ef58c:	e5431001 	strb	r1, [r3, #-1]
  5ef590:	e5d20001 	ldrb	r0, [r2, #1]
  5ef594:	e0211000 	eor	r1, r1, r0
  5ef598:	e5c21001 	strb	r1, [r2, #1]
  5ef59c:	e5530001 	ldrb	r0, [r3, #-1]
  5ef5a0:	e2422001 	sub	r2, r2, #1	; 0x1
  5ef5a4:	e0211000 	eor	r1, r1, r0
  5ef5a8:	e5431001 	strb	r1, [r3, #-1]
  5ef5ac:	e2833001 	add	r3, r3, #1	; 0x1
  5ef5b0:	3afffff1 	bcc	5ef57c <_ZN4Data11ActorReload4readEP11IStreamBase+0x44>
  5ef5b4:	e28d6004 	add	r6, sp, #4	; 0x4
  5ef5b8:	e3a02004 	mov	r2, #4	; 0x4
  5ef5bc:	e3a03000 	mov	r3, #0	; 0x0
  5ef5c0:	e594c000 	ldr	ip, [r4]
  5ef5c4:	e1a00004 	mov	r0, r4
  5ef5c8:	e1a01006 	mov	r1, r6
  5ef5cc:	e1a0e00f 	mov	lr, pc
  5ef5d0:	e59cf014 	ldr	pc, [ip, #20]
  5ef5d4:	e2855008 	add	r5, r5, #8	; 0x8
  5ef5d8:	e1a00006 	mov	r0, r6
  5ef5dc:	eb009aef 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ef5e0:	e59d1004 	ldr	r1, [sp, #4]
  5ef5e4:	e1a00005 	mov	r0, r5
  5ef5e8:	ebfd64ce 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ef5ec:	e1a00005 	mov	r0, r5
  5ef5f0:	eb00a23b 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ef5f4:	e59d2004 	ldr	r2, [sp, #4]
  5ef5f8:	e3a03000 	mov	r3, #0	; 0x0
  5ef5fc:	e1a01000 	mov	r1, r0
  5ef600:	e1a00004 	mov	r0, r4
  5ef604:	ebf67f85 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ef608:	e28dd008 	add	sp, sp, #8	; 0x8
  5ef60c:	e8bd8070 	pop	{r4, r5, r6, pc}
