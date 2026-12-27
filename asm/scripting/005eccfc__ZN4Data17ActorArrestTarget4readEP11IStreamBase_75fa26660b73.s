/* _ZN4Data17ActorArrestTarget4readEP11IStreamBase
 * Data::ActorArrestTarget::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34131
 * Address: 0x005eccfc  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorArrestTarget
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34131
 * Status: analysis listing
 */

005eccfc <_ZN4Data17ActorArrestTarget4readEP11IStreamBase>:
  5eccfc:	e92d4070 	push	{r4, r5, r6, lr}
  5ecd00:	e1a04001 	mov	r4, r1
  5ecd04:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ecd08:	e2801004 	add	r1, r0, #4	; 0x4
  5ecd0c:	e3a03000 	mov	r3, #0	; 0x0
  5ecd10:	e1a05000 	mov	r5, r0
  5ecd14:	e594c000 	ldr	ip, [r4]
  5ecd18:	e1a00004 	mov	r0, r4
  5ecd1c:	e3a02004 	mov	r2, #4	; 0x4
  5ecd20:	e1a0e00f 	mov	lr, pc
  5ecd24:	e59cf014 	ldr	pc, [ip, #20]
  5ecd28:	e3a03001 	mov	r3, #1	; 0x1
  5ecd2c:	e3530000 	cmp	r3, #0	; 0x0
  5ecd30:	e58d3000 	str	r3, [sp]
  5ecd34:	1a00000f 	bne	5ecd78 <_ZN4Data17ActorArrestTarget4readEP11IStreamBase+0x7c>
  5ecd38:	e2853005 	add	r3, r5, #5	; 0x5
  5ecd3c:	e2852006 	add	r2, r5, #6	; 0x6
  5ecd40:	e5d20001 	ldrb	r0, [r2, #1]
  5ecd44:	e1530002 	cmp	r3, r2
  5ecd48:	e5531001 	ldrb	r1, [r3, #-1]
  5ecd4c:	e0201001 	eor	r1, r0, r1
  5ecd50:	e5431001 	strb	r1, [r3, #-1]
  5ecd54:	e5d20001 	ldrb	r0, [r2, #1]
  5ecd58:	e0211000 	eor	r1, r1, r0
  5ecd5c:	e5c21001 	strb	r1, [r2, #1]
  5ecd60:	e5530001 	ldrb	r0, [r3, #-1]
  5ecd64:	e2422001 	sub	r2, r2, #1	; 0x1
  5ecd68:	e0211000 	eor	r1, r1, r0
  5ecd6c:	e5431001 	strb	r1, [r3, #-1]
  5ecd70:	e2833001 	add	r3, r3, #1	; 0x1
  5ecd74:	3afffff1 	bcc	5ecd40 <_ZN4Data17ActorArrestTarget4readEP11IStreamBase+0x44>
  5ecd78:	e28d6004 	add	r6, sp, #4	; 0x4
  5ecd7c:	e3a02004 	mov	r2, #4	; 0x4
  5ecd80:	e3a03000 	mov	r3, #0	; 0x0
  5ecd84:	e594c000 	ldr	ip, [r4]
  5ecd88:	e1a00004 	mov	r0, r4
  5ecd8c:	e1a01006 	mov	r1, r6
  5ecd90:	e1a0e00f 	mov	lr, pc
  5ecd94:	e59cf014 	ldr	pc, [ip, #20]
  5ecd98:	e2855008 	add	r5, r5, #8	; 0x8
  5ecd9c:	e1a00006 	mov	r0, r6
  5ecda0:	eb00a4fe 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ecda4:	e59d1004 	ldr	r1, [sp, #4]
  5ecda8:	e1a00005 	mov	r0, r5
  5ecdac:	ebfd6edd 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ecdb0:	e1a00005 	mov	r0, r5
  5ecdb4:	eb00ac4a 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ecdb8:	e59d2004 	ldr	r2, [sp, #4]
  5ecdbc:	e3a03000 	mov	r3, #0	; 0x0
  5ecdc0:	e1a01000 	mov	r1, r0
  5ecdc4:	e1a00004 	mov	r0, r4
  5ecdc8:	ebf68994 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ecdcc:	e28dd008 	add	sp, sp, #8	; 0x8
  5ecdd0:	e8bd8070 	pop	{r4, r5, r6, pc}
