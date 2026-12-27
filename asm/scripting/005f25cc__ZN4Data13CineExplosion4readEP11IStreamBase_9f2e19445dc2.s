/* _ZN4Data13CineExplosion4readEP11IStreamBase
 * Data::CineExplosion::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20273
 * Address: 0x005f25cc  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::CineExplosion
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20273
 * Status: analysis listing
 */

005f25cc <_ZN4Data13CineExplosion4readEP11IStreamBase>:
  5f25cc:	e92d4070 	push	{r4, r5, r6, lr}
  5f25d0:	e1a04001 	mov	r4, r1
  5f25d4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f25d8:	e2801004 	add	r1, r0, #4	; 0x4
  5f25dc:	e3a03000 	mov	r3, #0	; 0x0
  5f25e0:	e1a05000 	mov	r5, r0
  5f25e4:	e594c000 	ldr	ip, [r4]
  5f25e8:	e1a00004 	mov	r0, r4
  5f25ec:	e3a02004 	mov	r2, #4	; 0x4
  5f25f0:	e1a0e00f 	mov	lr, pc
  5f25f4:	e59cf014 	ldr	pc, [ip, #20]
  5f25f8:	e3a03001 	mov	r3, #1	; 0x1
  5f25fc:	e3530000 	cmp	r3, #0	; 0x0
  5f2600:	e58d3000 	str	r3, [sp]
  5f2604:	1a00000f 	bne	5f2648 <_ZN4Data13CineExplosion4readEP11IStreamBase+0x7c>
  5f2608:	e2853005 	add	r3, r5, #5	; 0x5
  5f260c:	e2852006 	add	r2, r5, #6	; 0x6
  5f2610:	e5d20001 	ldrb	r0, [r2, #1]
  5f2614:	e1530002 	cmp	r3, r2
  5f2618:	e5531001 	ldrb	r1, [r3, #-1]
  5f261c:	e0201001 	eor	r1, r0, r1
  5f2620:	e5431001 	strb	r1, [r3, #-1]
  5f2624:	e5d20001 	ldrb	r0, [r2, #1]
  5f2628:	e0211000 	eor	r1, r1, r0
  5f262c:	e5c21001 	strb	r1, [r2, #1]
  5f2630:	e5530001 	ldrb	r0, [r3, #-1]
  5f2634:	e2422001 	sub	r2, r2, #1	; 0x1
  5f2638:	e0211000 	eor	r1, r1, r0
  5f263c:	e5431001 	strb	r1, [r3, #-1]
  5f2640:	e2833001 	add	r3, r3, #1	; 0x1
  5f2644:	3afffff1 	bcc	5f2610 <_ZN4Data13CineExplosion4readEP11IStreamBase+0x44>
  5f2648:	e28d6004 	add	r6, sp, #4	; 0x4
  5f264c:	e3a02004 	mov	r2, #4	; 0x4
  5f2650:	e3a03000 	mov	r3, #0	; 0x0
  5f2654:	e594c000 	ldr	ip, [r4]
  5f2658:	e1a00004 	mov	r0, r4
  5f265c:	e1a01006 	mov	r1, r6
  5f2660:	e1a0e00f 	mov	lr, pc
  5f2664:	e59cf014 	ldr	pc, [ip, #20]
  5f2668:	e2855008 	add	r5, r5, #8	; 0x8
  5f266c:	e1a00006 	mov	r0, r6
  5f2670:	eb008eca 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f2674:	e59d1004 	ldr	r1, [sp, #4]
  5f2678:	e1a00005 	mov	r0, r5
  5f267c:	ebfd58a9 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f2680:	e1a00005 	mov	r0, r5
  5f2684:	eb009616 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f2688:	e59d2004 	ldr	r2, [sp, #4]
  5f268c:	e3a03000 	mov	r3, #0	; 0x0
  5f2690:	e1a01000 	mov	r1, r0
  5f2694:	e1a00004 	mov	r0, r4
  5f2698:	ebf67360 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f269c:	e28dd008 	add	sp, sp, #8	; 0x8
  5f26a0:	e8bd8070 	pop	{r4, r5, r6, pc}
