/* _ZN4Data15ActorGetInCover4readEP11IStreamBase
 * Data::ActorGetInCover::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8535
 * Address: 0x005ee778  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorGetInCover
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8535
 * Status: analysis listing
 */

005ee778 <_ZN4Data15ActorGetInCover4readEP11IStreamBase>:
  5ee778:	e92d4070 	push	{r4, r5, r6, lr}
  5ee77c:	e1a04001 	mov	r4, r1
  5ee780:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ee784:	e2801004 	add	r1, r0, #4	; 0x4
  5ee788:	e3a03000 	mov	r3, #0	; 0x0
  5ee78c:	e1a05000 	mov	r5, r0
  5ee790:	e594c000 	ldr	ip, [r4]
  5ee794:	e1a00004 	mov	r0, r4
  5ee798:	e3a02004 	mov	r2, #4	; 0x4
  5ee79c:	e1a0e00f 	mov	lr, pc
  5ee7a0:	e59cf014 	ldr	pc, [ip, #20]
  5ee7a4:	e3a03001 	mov	r3, #1	; 0x1
  5ee7a8:	e3530000 	cmp	r3, #0	; 0x0
  5ee7ac:	e58d3000 	str	r3, [sp]
  5ee7b0:	1a00000f 	bne	5ee7f4 <_ZN4Data15ActorGetInCover4readEP11IStreamBase+0x7c>
  5ee7b4:	e2853005 	add	r3, r5, #5	; 0x5
  5ee7b8:	e2852006 	add	r2, r5, #6	; 0x6
  5ee7bc:	e5d20001 	ldrb	r0, [r2, #1]
  5ee7c0:	e1520003 	cmp	r2, r3
  5ee7c4:	e5531001 	ldrb	r1, [r3, #-1]
  5ee7c8:	e0201001 	eor	r1, r0, r1
  5ee7cc:	e5431001 	strb	r1, [r3, #-1]
  5ee7d0:	e5d20001 	ldrb	r0, [r2, #1]
  5ee7d4:	e0211000 	eor	r1, r1, r0
  5ee7d8:	e5c21001 	strb	r1, [r2, #1]
  5ee7dc:	e5530001 	ldrb	r0, [r3, #-1]
  5ee7e0:	e2422001 	sub	r2, r2, #1	; 0x1
  5ee7e4:	e0211000 	eor	r1, r1, r0
  5ee7e8:	e5431001 	strb	r1, [r3, #-1]
  5ee7ec:	e2833001 	add	r3, r3, #1	; 0x1
  5ee7f0:	8afffff1 	bhi	5ee7bc <_ZN4Data15ActorGetInCover4readEP11IStreamBase+0x44>
  5ee7f4:	e28d6004 	add	r6, sp, #4	; 0x4
  5ee7f8:	e594c000 	ldr	ip, [r4]
  5ee7fc:	e3a02001 	mov	r2, #1	; 0x1
  5ee800:	e3a03000 	mov	r3, #0	; 0x0
  5ee804:	e1a00004 	mov	r0, r4
  5ee808:	e2851008 	add	r1, r5, #8	; 0x8
  5ee80c:	e1a0e00f 	mov	lr, pc
  5ee810:	e59cf014 	ldr	pc, [ip, #20]
  5ee814:	e3a02004 	mov	r2, #4	; 0x4
  5ee818:	e3a03000 	mov	r3, #0	; 0x0
  5ee81c:	e594c000 	ldr	ip, [r4]
  5ee820:	e1a00004 	mov	r0, r4
  5ee824:	e1a01006 	mov	r1, r6
  5ee828:	e1a0e00f 	mov	lr, pc
  5ee82c:	e59cf014 	ldr	pc, [ip, #20]
  5ee830:	e285500c 	add	r5, r5, #12	; 0xc
  5ee834:	e1a00006 	mov	r0, r6
  5ee838:	eb009e58 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee83c:	e59d1004 	ldr	r1, [sp, #4]
  5ee840:	e1a00005 	mov	r0, r5
  5ee844:	ebfd6837 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee848:	e1a00005 	mov	r0, r5
  5ee84c:	eb00a5a4 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee850:	e59d2004 	ldr	r2, [sp, #4]
  5ee854:	e3a03000 	mov	r3, #0	; 0x0
  5ee858:	e1a01000 	mov	r1, r0
  5ee85c:	e1a00004 	mov	r0, r4
  5ee860:	ebf682ee 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee864:	e28dd008 	add	sp, sp, #8	; 0x8
  5ee868:	e8bd8070 	pop	{r4, r5, r6, pc}
