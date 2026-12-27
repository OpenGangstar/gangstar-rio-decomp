/* _ZN4Data9RaceStart4readEP11IStreamBase
 * Data::RaceStart::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27136
 * Address: 0x005f695c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::RaceStart
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27136
 * Status: analysis listing
 */

005f695c <_ZN4Data9RaceStart4readEP11IStreamBase>:
  5f695c:	e92d4070 	push	{r4, r5, r6, lr}
  5f6960:	e1a04001 	mov	r4, r1
  5f6964:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f6968:	e2801004 	add	r1, r0, #4	; 0x4
  5f696c:	e3a03000 	mov	r3, #0	; 0x0
  5f6970:	e1a05000 	mov	r5, r0
  5f6974:	e594c000 	ldr	ip, [r4]
  5f6978:	e1a00004 	mov	r0, r4
  5f697c:	e3a02004 	mov	r2, #4	; 0x4
  5f6980:	e1a0e00f 	mov	lr, pc
  5f6984:	e59cf014 	ldr	pc, [ip, #20]
  5f6988:	e3a03001 	mov	r3, #1	; 0x1
  5f698c:	e3530000 	cmp	r3, #0	; 0x0
  5f6990:	e58d3000 	str	r3, [sp]
  5f6994:	1a00000f 	bne	5f69d8 <_ZN4Data9RaceStart4readEP11IStreamBase+0x7c>
  5f6998:	e2853005 	add	r3, r5, #5	; 0x5
  5f699c:	e2852006 	add	r2, r5, #6	; 0x6
  5f69a0:	e5d20001 	ldrb	r0, [r2, #1]
  5f69a4:	e1530002 	cmp	r3, r2
  5f69a8:	e5531001 	ldrb	r1, [r3, #-1]
  5f69ac:	e0201001 	eor	r1, r0, r1
  5f69b0:	e5431001 	strb	r1, [r3, #-1]
  5f69b4:	e5d20001 	ldrb	r0, [r2, #1]
  5f69b8:	e0211000 	eor	r1, r1, r0
  5f69bc:	e5c21001 	strb	r1, [r2, #1]
  5f69c0:	e5530001 	ldrb	r0, [r3, #-1]
  5f69c4:	e2422001 	sub	r2, r2, #1	; 0x1
  5f69c8:	e0211000 	eor	r1, r1, r0
  5f69cc:	e5431001 	strb	r1, [r3, #-1]
  5f69d0:	e2833001 	add	r3, r3, #1	; 0x1
  5f69d4:	3afffff1 	bcc	5f69a0 <_ZN4Data9RaceStart4readEP11IStreamBase+0x44>
  5f69d8:	e28d6004 	add	r6, sp, #4	; 0x4
  5f69dc:	e3a02004 	mov	r2, #4	; 0x4
  5f69e0:	e3a03000 	mov	r3, #0	; 0x0
  5f69e4:	e594c000 	ldr	ip, [r4]
  5f69e8:	e1a00004 	mov	r0, r4
  5f69ec:	e1a01006 	mov	r1, r6
  5f69f0:	e1a0e00f 	mov	lr, pc
  5f69f4:	e59cf014 	ldr	pc, [ip, #20]
  5f69f8:	e2855008 	add	r5, r5, #8	; 0x8
  5f69fc:	e1a00006 	mov	r0, r6
  5f6a00:	eb007de6 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f6a04:	e59d1004 	ldr	r1, [sp, #4]
  5f6a08:	e1a00005 	mov	r0, r5
  5f6a0c:	ebfd47c5 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f6a10:	e1a00005 	mov	r0, r5
  5f6a14:	eb008532 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f6a18:	e59d2004 	ldr	r2, [sp, #4]
  5f6a1c:	e3a03000 	mov	r3, #0	; 0x0
  5f6a20:	e1a01000 	mov	r1, r0
  5f6a24:	e1a00004 	mov	r0, r4
  5f6a28:	ebf6627c 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f6a2c:	e28dd008 	add	sp, sp, #8	; 0x8
  5f6a30:	e8bd8070 	pop	{r4, r5, r6, pc}
