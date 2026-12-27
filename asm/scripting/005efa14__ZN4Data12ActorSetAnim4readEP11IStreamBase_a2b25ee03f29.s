/* _ZN4Data12ActorSetAnim4readEP11IStreamBase
 * Data::ActorSetAnim::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10272
 * Address: 0x005efa14  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetAnim
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10272
 * Status: analysis listing
 */

005efa14 <_ZN4Data12ActorSetAnim4readEP11IStreamBase>:
  5efa14:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5efa18:	e2807004 	add	r7, r0, #4	; 0x4
  5efa1c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5efa20:	e1a04001 	mov	r4, r1
  5efa24:	e1a05000 	mov	r5, r0
  5efa28:	e591c000 	ldr	ip, [r1]
  5efa2c:	e3a02004 	mov	r2, #4	; 0x4
  5efa30:	e3a03000 	mov	r3, #0	; 0x0
  5efa34:	e1a00001 	mov	r0, r1
  5efa38:	e1a01007 	mov	r1, r7
  5efa3c:	e1a0e00f 	mov	lr, pc
  5efa40:	e59cf014 	ldr	pc, [ip, #20]
  5efa44:	e2856008 	add	r6, r5, #8	; 0x8
  5efa48:	e1a00007 	mov	r0, r7
  5efa4c:	e285700c 	add	r7, r5, #12	; 0xc
  5efa50:	ebfd615c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5efa54:	e3a02004 	mov	r2, #4	; 0x4
  5efa58:	e3a03000 	mov	r3, #0	; 0x0
  5efa5c:	e594c000 	ldr	ip, [r4]
  5efa60:	e1a00004 	mov	r0, r4
  5efa64:	e1a01006 	mov	r1, r6
  5efa68:	e1a0e00f 	mov	lr, pc
  5efa6c:	e59cf014 	ldr	pc, [ip, #20]
  5efa70:	e1a00006 	mov	r0, r6
  5efa74:	ebfd6153 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5efa78:	e3a02004 	mov	r2, #4	; 0x4
  5efa7c:	e3a03000 	mov	r3, #0	; 0x0
  5efa80:	e594c000 	ldr	ip, [r4]
  5efa84:	e1a00004 	mov	r0, r4
  5efa88:	e1a01007 	mov	r1, r7
  5efa8c:	e1a0e00f 	mov	lr, pc
  5efa90:	e59cf014 	ldr	pc, [ip, #20]
  5efa94:	e1a00007 	mov	r0, r7
  5efa98:	ebfd614a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5efa9c:	e3a03000 	mov	r3, #0	; 0x0
  5efaa0:	e594c000 	ldr	ip, [r4]
  5efaa4:	e1a00004 	mov	r0, r4
  5efaa8:	e2851010 	add	r1, r5, #16	; 0x10
  5efaac:	e3a02004 	mov	r2, #4	; 0x4
  5efab0:	e1a0e00f 	mov	lr, pc
  5efab4:	e59cf014 	ldr	pc, [ip, #20]
  5efab8:	e3a03001 	mov	r3, #1	; 0x1
  5efabc:	e3530000 	cmp	r3, #0	; 0x0
  5efac0:	e58d3000 	str	r3, [sp]
  5efac4:	1a00000f 	bne	5efb08 <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0xf4>
  5efac8:	e2853011 	add	r3, r5, #17	; 0x11
  5efacc:	e2852012 	add	r2, r5, #18	; 0x12
  5efad0:	e5d20001 	ldrb	r0, [r2, #1]
  5efad4:	e1530002 	cmp	r3, r2
  5efad8:	e5531001 	ldrb	r1, [r3, #-1]
  5efadc:	e0201001 	eor	r1, r0, r1
  5efae0:	e5431001 	strb	r1, [r3, #-1]
  5efae4:	e5d20001 	ldrb	r0, [r2, #1]
  5efae8:	e0211000 	eor	r1, r1, r0
  5efaec:	e5c21001 	strb	r1, [r2, #1]
  5efaf0:	e5530001 	ldrb	r0, [r3, #-1]
  5efaf4:	e2422001 	sub	r2, r2, #1	; 0x1
  5efaf8:	e0211000 	eor	r1, r1, r0
  5efafc:	e5431001 	strb	r1, [r3, #-1]
  5efb00:	e2833001 	add	r3, r3, #1	; 0x1
  5efb04:	3afffff1 	bcc	5efad0 <_ZN4Data12ActorSetAnim4readEP11IStreamBase+0xbc>
  5efb08:	e28d6004 	add	r6, sp, #4	; 0x4
  5efb0c:	e3a02004 	mov	r2, #4	; 0x4
  5efb10:	e3a03000 	mov	r3, #0	; 0x0
  5efb14:	e594c000 	ldr	ip, [r4]
  5efb18:	e1a00004 	mov	r0, r4
  5efb1c:	e1a01006 	mov	r1, r6
  5efb20:	e1a0e00f 	mov	lr, pc
  5efb24:	e59cf014 	ldr	pc, [ip, #20]
  5efb28:	e2855014 	add	r5, r5, #20	; 0x14
  5efb2c:	e1a00006 	mov	r0, r6
  5efb30:	eb00999a 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5efb34:	e59d1004 	ldr	r1, [sp, #4]
  5efb38:	e1a00005 	mov	r0, r5
  5efb3c:	ebfd6379 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5efb40:	e1a00005 	mov	r0, r5
  5efb44:	eb00a0e6 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5efb48:	e59d2004 	ldr	r2, [sp, #4]
  5efb4c:	e3a03000 	mov	r3, #0	; 0x0
  5efb50:	e1a01000 	mov	r1, r0
  5efb54:	e1a00004 	mov	r0, r4
  5efb58:	ebf67e30 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5efb5c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5efb60:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
