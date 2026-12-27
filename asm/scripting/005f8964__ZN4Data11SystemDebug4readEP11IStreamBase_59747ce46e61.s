/* _ZN4Data11SystemDebug4readEP11IStreamBase
 * Data::SystemDebug::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8460
 * Address: 0x005f8964  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemDebug
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8460
 * Status: analysis listing
 */

005f8964 <_ZN4Data11SystemDebug4readEP11IStreamBase>:
  5f8964:	e92d4070 	push	{r4, r5, r6, lr}
  5f8968:	e1a04001 	mov	r4, r1
  5f896c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f8970:	e2801004 	add	r1, r0, #4	; 0x4
  5f8974:	e3a03000 	mov	r3, #0	; 0x0
  5f8978:	e1a05000 	mov	r5, r0
  5f897c:	e594c000 	ldr	ip, [r4]
  5f8980:	e1a00004 	mov	r0, r4
  5f8984:	e3a02004 	mov	r2, #4	; 0x4
  5f8988:	e1a0e00f 	mov	lr, pc
  5f898c:	e59cf014 	ldr	pc, [ip, #20]
  5f8990:	e3a03001 	mov	r3, #1	; 0x1
  5f8994:	e3530000 	cmp	r3, #0	; 0x0
  5f8998:	e58d3000 	str	r3, [sp]
  5f899c:	1a00000f 	bne	5f89e0 <_ZN4Data11SystemDebug4readEP11IStreamBase+0x7c>
  5f89a0:	e2853005 	add	r3, r5, #5	; 0x5
  5f89a4:	e2852006 	add	r2, r5, #6	; 0x6
  5f89a8:	e5d20001 	ldrb	r0, [r2, #1]
  5f89ac:	e1530002 	cmp	r3, r2
  5f89b0:	e5531001 	ldrb	r1, [r3, #-1]
  5f89b4:	e0201001 	eor	r1, r0, r1
  5f89b8:	e5431001 	strb	r1, [r3, #-1]
  5f89bc:	e5d20001 	ldrb	r0, [r2, #1]
  5f89c0:	e0211000 	eor	r1, r1, r0
  5f89c4:	e5c21001 	strb	r1, [r2, #1]
  5f89c8:	e5530001 	ldrb	r0, [r3, #-1]
  5f89cc:	e2422001 	sub	r2, r2, #1	; 0x1
  5f89d0:	e0211000 	eor	r1, r1, r0
  5f89d4:	e5431001 	strb	r1, [r3, #-1]
  5f89d8:	e2833001 	add	r3, r3, #1	; 0x1
  5f89dc:	3afffff1 	bcc	5f89a8 <_ZN4Data11SystemDebug4readEP11IStreamBase+0x44>
  5f89e0:	e28d6004 	add	r6, sp, #4	; 0x4
  5f89e4:	e3a02004 	mov	r2, #4	; 0x4
  5f89e8:	e3a03000 	mov	r3, #0	; 0x0
  5f89ec:	e594c000 	ldr	ip, [r4]
  5f89f0:	e1a00004 	mov	r0, r4
  5f89f4:	e1a01006 	mov	r1, r6
  5f89f8:	e1a0e00f 	mov	lr, pc
  5f89fc:	e59cf014 	ldr	pc, [ip, #20]
  5f8a00:	e2855008 	add	r5, r5, #8	; 0x8
  5f8a04:	e1a00006 	mov	r0, r6
  5f8a08:	eb0075e4 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f8a0c:	e59d1004 	ldr	r1, [sp, #4]
  5f8a10:	e1a00005 	mov	r0, r5
  5f8a14:	ebfd3fc3 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f8a18:	e1a00005 	mov	r0, r5
  5f8a1c:	eb007d30 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8a20:	e59d2004 	ldr	r2, [sp, #4]
  5f8a24:	e3a03000 	mov	r3, #0	; 0x0
  5f8a28:	e1a01000 	mov	r1, r0
  5f8a2c:	e1a00004 	mov	r0, r4
  5f8a30:	ebf65a7a 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f8a34:	e28dd008 	add	sp, sp, #8	; 0x8
  5f8a38:	e8bd8070 	pop	{r4, r5, r6, pc}
