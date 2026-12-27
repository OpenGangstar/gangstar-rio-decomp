/* _ZN4Data19ObjectSetTargetable4readEP11IStreamBase
 * Data::ObjectSetTargetable::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11557
 * Address: 0x005f55a4  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSetTargetable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11557
 * Status: analysis listing
 */

005f55a4 <_ZN4Data19ObjectSetTargetable4readEP11IStreamBase>:
  5f55a4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f55a8:	e1a04001 	mov	r4, r1
  5f55ac:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f55b0:	e2801004 	add	r1, r0, #4	; 0x4
  5f55b4:	e3a03000 	mov	r3, #0	; 0x0
  5f55b8:	e1a05000 	mov	r5, r0
  5f55bc:	e594c000 	ldr	ip, [r4]
  5f55c0:	e1a00004 	mov	r0, r4
  5f55c4:	e3a02004 	mov	r2, #4	; 0x4
  5f55c8:	e1a0e00f 	mov	lr, pc
  5f55cc:	e59cf014 	ldr	pc, [ip, #20]
  5f55d0:	e3a03001 	mov	r3, #1	; 0x1
  5f55d4:	e3530000 	cmp	r3, #0	; 0x0
  5f55d8:	e58d3000 	str	r3, [sp]
  5f55dc:	1a00000f 	bne	5f5620 <_ZN4Data19ObjectSetTargetable4readEP11IStreamBase+0x7c>
  5f55e0:	e2853005 	add	r3, r5, #5	; 0x5
  5f55e4:	e2852006 	add	r2, r5, #6	; 0x6
  5f55e8:	e5d20001 	ldrb	r0, [r2, #1]
  5f55ec:	e1520003 	cmp	r2, r3
  5f55f0:	e5531001 	ldrb	r1, [r3, #-1]
  5f55f4:	e0201001 	eor	r1, r0, r1
  5f55f8:	e5431001 	strb	r1, [r3, #-1]
  5f55fc:	e5d20001 	ldrb	r0, [r2, #1]
  5f5600:	e0211000 	eor	r1, r1, r0
  5f5604:	e5c21001 	strb	r1, [r2, #1]
  5f5608:	e5530001 	ldrb	r0, [r3, #-1]
  5f560c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f5610:	e0211000 	eor	r1, r1, r0
  5f5614:	e5431001 	strb	r1, [r3, #-1]
  5f5618:	e2833001 	add	r3, r3, #1	; 0x1
  5f561c:	8afffff1 	bhi	5f55e8 <_ZN4Data19ObjectSetTargetable4readEP11IStreamBase+0x44>
  5f5620:	e28d7004 	add	r7, sp, #4	; 0x4
  5f5624:	e594c000 	ldr	ip, [r4]
  5f5628:	e3a02004 	mov	r2, #4	; 0x4
  5f562c:	e3a03000 	mov	r3, #0	; 0x0
  5f5630:	e1a00004 	mov	r0, r4
  5f5634:	e1a01007 	mov	r1, r7
  5f5638:	e1a0e00f 	mov	lr, pc
  5f563c:	e59cf014 	ldr	pc, [ip, #20]
  5f5640:	e2856008 	add	r6, r5, #8	; 0x8
  5f5644:	e1a00007 	mov	r0, r7
  5f5648:	eb0082d4 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f564c:	e59d1004 	ldr	r1, [sp, #4]
  5f5650:	e1a00006 	mov	r0, r6
  5f5654:	ebfd4cb3 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f5658:	e1a00006 	mov	r0, r6
  5f565c:	eb008a20 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f5660:	e59d2004 	ldr	r2, [sp, #4]
  5f5664:	e3a03000 	mov	r3, #0	; 0x0
  5f5668:	e1a01000 	mov	r1, r0
  5f566c:	e1a00004 	mov	r0, r4
  5f5670:	ebf6676a 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f5674:	e1a00004 	mov	r0, r4
  5f5678:	e285100c 	add	r1, r5, #12	; 0xc
  5f567c:	e594c000 	ldr	ip, [r4]
  5f5680:	e3a02001 	mov	r2, #1	; 0x1
  5f5684:	e3a03000 	mov	r3, #0	; 0x0
  5f5688:	e1a0e00f 	mov	lr, pc
  5f568c:	e59cf014 	ldr	pc, [ip, #20]
  5f5690:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f5694:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
