/* _ZN4Data17ActorSetThrowable4readEP11IStreamBase
 * Data::ActorSetThrowable::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3643
 * Address: 0x005f093c  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetThrowable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3643
 * Status: analysis listing
 */

005f093c <_ZN4Data17ActorSetThrowable4readEP11IStreamBase>:
  5f093c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f0940:	e1a04001 	mov	r4, r1
  5f0944:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f0948:	e2801004 	add	r1, r0, #4	; 0x4
  5f094c:	e3a03000 	mov	r3, #0	; 0x0
  5f0950:	e1a05000 	mov	r5, r0
  5f0954:	e594c000 	ldr	ip, [r4]
  5f0958:	e1a00004 	mov	r0, r4
  5f095c:	e3a02004 	mov	r2, #4	; 0x4
  5f0960:	e1a0e00f 	mov	lr, pc
  5f0964:	e59cf014 	ldr	pc, [ip, #20]
  5f0968:	e3a03001 	mov	r3, #1	; 0x1
  5f096c:	e3530000 	cmp	r3, #0	; 0x0
  5f0970:	e58d3000 	str	r3, [sp]
  5f0974:	1a00000f 	bne	5f09b8 <_ZN4Data17ActorSetThrowable4readEP11IStreamBase+0x7c>
  5f0978:	e2853005 	add	r3, r5, #5	; 0x5
  5f097c:	e2852006 	add	r2, r5, #6	; 0x6
  5f0980:	e5d20001 	ldrb	r0, [r2, #1]
  5f0984:	e1520003 	cmp	r2, r3
  5f0988:	e5531001 	ldrb	r1, [r3, #-1]
  5f098c:	e0201001 	eor	r1, r0, r1
  5f0990:	e5431001 	strb	r1, [r3, #-1]
  5f0994:	e5d20001 	ldrb	r0, [r2, #1]
  5f0998:	e0211000 	eor	r1, r1, r0
  5f099c:	e5c21001 	strb	r1, [r2, #1]
  5f09a0:	e5530001 	ldrb	r0, [r3, #-1]
  5f09a4:	e2422001 	sub	r2, r2, #1	; 0x1
  5f09a8:	e0211000 	eor	r1, r1, r0
  5f09ac:	e5431001 	strb	r1, [r3, #-1]
  5f09b0:	e2833001 	add	r3, r3, #1	; 0x1
  5f09b4:	8afffff1 	bhi	5f0980 <_ZN4Data17ActorSetThrowable4readEP11IStreamBase+0x44>
  5f09b8:	e28d7004 	add	r7, sp, #4	; 0x4
  5f09bc:	e594c000 	ldr	ip, [r4]
  5f09c0:	e3a02004 	mov	r2, #4	; 0x4
  5f09c4:	e3a03000 	mov	r3, #0	; 0x0
  5f09c8:	e1a00004 	mov	r0, r4
  5f09cc:	e1a01007 	mov	r1, r7
  5f09d0:	e1a0e00f 	mov	lr, pc
  5f09d4:	e59cf014 	ldr	pc, [ip, #20]
  5f09d8:	e2856008 	add	r6, r5, #8	; 0x8
  5f09dc:	e1a00007 	mov	r0, r7
  5f09e0:	eb0095ee 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f09e4:	e59d1004 	ldr	r1, [sp, #4]
  5f09e8:	e1a00006 	mov	r0, r6
  5f09ec:	ebfd5fcd 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f09f0:	e1a00006 	mov	r0, r6
  5f09f4:	eb009d3a 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f09f8:	e59d2004 	ldr	r2, [sp, #4]
  5f09fc:	e3a03000 	mov	r3, #0	; 0x0
  5f0a00:	e1a01000 	mov	r1, r0
  5f0a04:	e1a00004 	mov	r0, r4
  5f0a08:	ebf67a84 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f0a0c:	e1a00004 	mov	r0, r4
  5f0a10:	e285100c 	add	r1, r5, #12	; 0xc
  5f0a14:	e594c000 	ldr	ip, [r4]
  5f0a18:	e3a02001 	mov	r2, #1	; 0x1
  5f0a1c:	e3a03000 	mov	r3, #0	; 0x0
  5f0a20:	e1a0e00f 	mov	lr, pc
  5f0a24:	e59cf014 	ldr	pc, [ip, #20]
  5f0a28:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f0a2c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
