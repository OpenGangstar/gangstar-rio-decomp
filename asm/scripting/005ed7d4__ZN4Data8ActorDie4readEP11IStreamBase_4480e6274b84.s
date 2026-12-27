/* _ZN4Data8ActorDie4readEP11IStreamBase
 * Data::ActorDie::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20168
 * Address: 0x005ed7d4  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDie
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20168
 * Status: analysis listing
 */

005ed7d4 <_ZN4Data8ActorDie4readEP11IStreamBase>:
  5ed7d4:	e92d4070 	push	{r4, r5, r6, lr}
  5ed7d8:	e1a04001 	mov	r4, r1
  5ed7dc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ed7e0:	e2801004 	add	r1, r0, #4	; 0x4
  5ed7e4:	e3a03000 	mov	r3, #0	; 0x0
  5ed7e8:	e1a05000 	mov	r5, r0
  5ed7ec:	e594c000 	ldr	ip, [r4]
  5ed7f0:	e1a00004 	mov	r0, r4
  5ed7f4:	e3a02004 	mov	r2, #4	; 0x4
  5ed7f8:	e1a0e00f 	mov	lr, pc
  5ed7fc:	e59cf014 	ldr	pc, [ip, #20]
  5ed800:	e3a03001 	mov	r3, #1	; 0x1
  5ed804:	e3530000 	cmp	r3, #0	; 0x0
  5ed808:	e58d3000 	str	r3, [sp]
  5ed80c:	1a00000f 	bne	5ed850 <_ZN4Data8ActorDie4readEP11IStreamBase+0x7c>
  5ed810:	e2853005 	add	r3, r5, #5	; 0x5
  5ed814:	e2852006 	add	r2, r5, #6	; 0x6
  5ed818:	e5d20001 	ldrb	r0, [r2, #1]
  5ed81c:	e1530002 	cmp	r3, r2
  5ed820:	e5531001 	ldrb	r1, [r3, #-1]
  5ed824:	e0201001 	eor	r1, r0, r1
  5ed828:	e5431001 	strb	r1, [r3, #-1]
  5ed82c:	e5d20001 	ldrb	r0, [r2, #1]
  5ed830:	e0211000 	eor	r1, r1, r0
  5ed834:	e5c21001 	strb	r1, [r2, #1]
  5ed838:	e5530001 	ldrb	r0, [r3, #-1]
  5ed83c:	e2422001 	sub	r2, r2, #1	; 0x1
  5ed840:	e0211000 	eor	r1, r1, r0
  5ed844:	e5431001 	strb	r1, [r3, #-1]
  5ed848:	e2833001 	add	r3, r3, #1	; 0x1
  5ed84c:	3afffff1 	bcc	5ed818 <_ZN4Data8ActorDie4readEP11IStreamBase+0x44>
  5ed850:	e594c000 	ldr	ip, [r4]
  5ed854:	e3a02001 	mov	r2, #1	; 0x1
  5ed858:	e3a03000 	mov	r3, #0	; 0x0
  5ed85c:	e1a00004 	mov	r0, r4
  5ed860:	e2851008 	add	r1, r5, #8	; 0x8
  5ed864:	e28d6004 	add	r6, sp, #4	; 0x4
  5ed868:	e1a0e00f 	mov	lr, pc
  5ed86c:	e59cf014 	ldr	pc, [ip, #20]
  5ed870:	e594c000 	ldr	ip, [r4]
  5ed874:	e3a02001 	mov	r2, #1	; 0x1
  5ed878:	e3a03000 	mov	r3, #0	; 0x0
  5ed87c:	e1a00004 	mov	r0, r4
  5ed880:	e2851009 	add	r1, r5, #9	; 0x9
  5ed884:	e1a0e00f 	mov	lr, pc
  5ed888:	e59cf014 	ldr	pc, [ip, #20]
  5ed88c:	e3a02004 	mov	r2, #4	; 0x4
  5ed890:	e3a03000 	mov	r3, #0	; 0x0
  5ed894:	e594c000 	ldr	ip, [r4]
  5ed898:	e1a00004 	mov	r0, r4
  5ed89c:	e1a01006 	mov	r1, r6
  5ed8a0:	e1a0e00f 	mov	lr, pc
  5ed8a4:	e59cf014 	ldr	pc, [ip, #20]
  5ed8a8:	e285500c 	add	r5, r5, #12	; 0xc
  5ed8ac:	e1a00006 	mov	r0, r6
  5ed8b0:	eb00a23a 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ed8b4:	e59d1004 	ldr	r1, [sp, #4]
  5ed8b8:	e1a00005 	mov	r0, r5
  5ed8bc:	ebfd6c19 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ed8c0:	e1a00005 	mov	r0, r5
  5ed8c4:	eb00a986 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ed8c8:	e59d2004 	ldr	r2, [sp, #4]
  5ed8cc:	e3a03000 	mov	r3, #0	; 0x0
  5ed8d0:	e1a01000 	mov	r1, r0
  5ed8d4:	e1a00004 	mov	r0, r4
  5ed8d8:	ebf686d0 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ed8dc:	e28dd008 	add	sp, sp, #8	; 0x8
  5ed8e0:	e8bd8070 	pop	{r4, r5, r6, pc}
