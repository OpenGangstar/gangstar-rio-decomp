/* _ZN4Data15ActorFollowPath4readEP11IStreamBase
 * Data::ActorFollowPath::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4785
 * Address: 0x005ee480  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorFollowPath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4785
 * Status: analysis listing
 */

005ee480 <_ZN4Data15ActorFollowPath4readEP11IStreamBase>:
  5ee480:	e92d4070 	push	{r4, r5, r6, lr}
  5ee484:	e1a04001 	mov	r4, r1
  5ee488:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ee48c:	e2801004 	add	r1, r0, #4	; 0x4
  5ee490:	e3a03000 	mov	r3, #0	; 0x0
  5ee494:	e1a05000 	mov	r5, r0
  5ee498:	e594c000 	ldr	ip, [r4]
  5ee49c:	e1a00004 	mov	r0, r4
  5ee4a0:	e3a02004 	mov	r2, #4	; 0x4
  5ee4a4:	e1a0e00f 	mov	lr, pc
  5ee4a8:	e59cf014 	ldr	pc, [ip, #20]
  5ee4ac:	e3a03001 	mov	r3, #1	; 0x1
  5ee4b0:	e3530000 	cmp	r3, #0	; 0x0
  5ee4b4:	e58d3000 	str	r3, [sp]
  5ee4b8:	1a00000f 	bne	5ee4fc <_ZN4Data15ActorFollowPath4readEP11IStreamBase+0x7c>
  5ee4bc:	e2853005 	add	r3, r5, #5	; 0x5
  5ee4c0:	e2852006 	add	r2, r5, #6	; 0x6
  5ee4c4:	e5d20001 	ldrb	r0, [r2, #1]
  5ee4c8:	e1530002 	cmp	r3, r2
  5ee4cc:	e5531001 	ldrb	r1, [r3, #-1]
  5ee4d0:	e0201001 	eor	r1, r0, r1
  5ee4d4:	e5431001 	strb	r1, [r3, #-1]
  5ee4d8:	e5d20001 	ldrb	r0, [r2, #1]
  5ee4dc:	e0211000 	eor	r1, r1, r0
  5ee4e0:	e5c21001 	strb	r1, [r2, #1]
  5ee4e4:	e5530001 	ldrb	r0, [r3, #-1]
  5ee4e8:	e2422001 	sub	r2, r2, #1	; 0x1
  5ee4ec:	e0211000 	eor	r1, r1, r0
  5ee4f0:	e5431001 	strb	r1, [r3, #-1]
  5ee4f4:	e2833001 	add	r3, r3, #1	; 0x1
  5ee4f8:	3afffff1 	bcc	5ee4c4 <_ZN4Data15ActorFollowPath4readEP11IStreamBase+0x44>
  5ee4fc:	e28d6004 	add	r6, sp, #4	; 0x4
  5ee500:	e3a02004 	mov	r2, #4	; 0x4
  5ee504:	e3a03000 	mov	r3, #0	; 0x0
  5ee508:	e594c000 	ldr	ip, [r4]
  5ee50c:	e1a00004 	mov	r0, r4
  5ee510:	e1a01006 	mov	r1, r6
  5ee514:	e1a0e00f 	mov	lr, pc
  5ee518:	e59cf014 	ldr	pc, [ip, #20]
  5ee51c:	e2855008 	add	r5, r5, #8	; 0x8
  5ee520:	e1a00006 	mov	r0, r6
  5ee524:	eb009f1d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee528:	e59d1004 	ldr	r1, [sp, #4]
  5ee52c:	e1a00005 	mov	r0, r5
  5ee530:	ebfd68fc 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee534:	e1a00005 	mov	r0, r5
  5ee538:	eb00a669 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee53c:	e59d2004 	ldr	r2, [sp, #4]
  5ee540:	e3a03000 	mov	r3, #0	; 0x0
  5ee544:	e1a01000 	mov	r1, r0
  5ee548:	e1a00004 	mov	r0, r4
  5ee54c:	ebf683b3 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee550:	e28dd008 	add	sp, sp, #8	; 0x8
  5ee554:	e8bd8070 	pop	{r4, r5, r6, pc}
