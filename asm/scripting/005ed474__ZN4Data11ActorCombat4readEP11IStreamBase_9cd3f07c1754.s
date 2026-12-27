/* _ZN4Data11ActorCombat4readEP11IStreamBase
 * Data::ActorCombat::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25847
 * Address: 0x005ed474  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorCombat
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25847
 * Status: analysis listing
 */

005ed474 <_ZN4Data11ActorCombat4readEP11IStreamBase>:
  5ed474:	e92d4070 	push	{r4, r5, r6, lr}
  5ed478:	e1a04001 	mov	r4, r1
  5ed47c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ed480:	e2801004 	add	r1, r0, #4	; 0x4
  5ed484:	e3a03000 	mov	r3, #0	; 0x0
  5ed488:	e1a05000 	mov	r5, r0
  5ed48c:	e594c000 	ldr	ip, [r4]
  5ed490:	e1a00004 	mov	r0, r4
  5ed494:	e3a02004 	mov	r2, #4	; 0x4
  5ed498:	e1a0e00f 	mov	lr, pc
  5ed49c:	e59cf014 	ldr	pc, [ip, #20]
  5ed4a0:	e3a03001 	mov	r3, #1	; 0x1
  5ed4a4:	e3530000 	cmp	r3, #0	; 0x0
  5ed4a8:	e58d3000 	str	r3, [sp]
  5ed4ac:	1a00000f 	bne	5ed4f0 <_ZN4Data11ActorCombat4readEP11IStreamBase+0x7c>
  5ed4b0:	e2853005 	add	r3, r5, #5	; 0x5
  5ed4b4:	e2852006 	add	r2, r5, #6	; 0x6
  5ed4b8:	e5d20001 	ldrb	r0, [r2, #1]
  5ed4bc:	e1530002 	cmp	r3, r2
  5ed4c0:	e5531001 	ldrb	r1, [r3, #-1]
  5ed4c4:	e0201001 	eor	r1, r0, r1
  5ed4c8:	e5431001 	strb	r1, [r3, #-1]
  5ed4cc:	e5d20001 	ldrb	r0, [r2, #1]
  5ed4d0:	e0211000 	eor	r1, r1, r0
  5ed4d4:	e5c21001 	strb	r1, [r2, #1]
  5ed4d8:	e5530001 	ldrb	r0, [r3, #-1]
  5ed4dc:	e2422001 	sub	r2, r2, #1	; 0x1
  5ed4e0:	e0211000 	eor	r1, r1, r0
  5ed4e4:	e5431001 	strb	r1, [r3, #-1]
  5ed4e8:	e2833001 	add	r3, r3, #1	; 0x1
  5ed4ec:	3afffff1 	bcc	5ed4b8 <_ZN4Data11ActorCombat4readEP11IStreamBase+0x44>
  5ed4f0:	e28d6004 	add	r6, sp, #4	; 0x4
  5ed4f4:	e3a02004 	mov	r2, #4	; 0x4
  5ed4f8:	e3a03000 	mov	r3, #0	; 0x0
  5ed4fc:	e594c000 	ldr	ip, [r4]
  5ed500:	e1a00004 	mov	r0, r4
  5ed504:	e1a01006 	mov	r1, r6
  5ed508:	e1a0e00f 	mov	lr, pc
  5ed50c:	e59cf014 	ldr	pc, [ip, #20]
  5ed510:	e2855008 	add	r5, r5, #8	; 0x8
  5ed514:	e1a00006 	mov	r0, r6
  5ed518:	eb00a320 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ed51c:	e59d1004 	ldr	r1, [sp, #4]
  5ed520:	e1a00005 	mov	r0, r5
  5ed524:	ebfd6cff 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ed528:	e1a00005 	mov	r0, r5
  5ed52c:	eb00aa6c 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ed530:	e59d2004 	ldr	r2, [sp, #4]
  5ed534:	e3a03000 	mov	r3, #0	; 0x0
  5ed538:	e1a01000 	mov	r1, r0
  5ed53c:	e1a00004 	mov	r0, r4
  5ed540:	ebf687b6 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ed544:	e28dd008 	add	sp, sp, #8	; 0x8
  5ed548:	e8bd8070 	pop	{r4, r5, r6, pc}
