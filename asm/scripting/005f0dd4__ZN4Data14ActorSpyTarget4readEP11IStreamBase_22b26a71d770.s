/* _ZN4Data14ActorSpyTarget4readEP11IStreamBase
 * Data::ActorSpyTarget::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5308
 * Address: 0x005f0dd4  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSpyTarget
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5308
 * Status: analysis listing
 */

005f0dd4 <_ZN4Data14ActorSpyTarget4readEP11IStreamBase>:
  5f0dd4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f0dd8:	e1a04001 	mov	r4, r1
  5f0ddc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f0de0:	e2801004 	add	r1, r0, #4	; 0x4
  5f0de4:	e3a03000 	mov	r3, #0	; 0x0
  5f0de8:	e1a05000 	mov	r5, r0
  5f0dec:	e594c000 	ldr	ip, [r4]
  5f0df0:	e1a00004 	mov	r0, r4
  5f0df4:	e3a02004 	mov	r2, #4	; 0x4
  5f0df8:	e1a0e00f 	mov	lr, pc
  5f0dfc:	e59cf014 	ldr	pc, [ip, #20]
  5f0e00:	e3a03001 	mov	r3, #1	; 0x1
  5f0e04:	e3530000 	cmp	r3, #0	; 0x0
  5f0e08:	e58d3000 	str	r3, [sp]
  5f0e0c:	1a00000f 	bne	5f0e50 <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0x7c>
  5f0e10:	e2853005 	add	r3, r5, #5	; 0x5
  5f0e14:	e2852006 	add	r2, r5, #6	; 0x6
  5f0e18:	e5d20001 	ldrb	r0, [r2, #1]
  5f0e1c:	e1530002 	cmp	r3, r2
  5f0e20:	e5531001 	ldrb	r1, [r3, #-1]
  5f0e24:	e0201001 	eor	r1, r0, r1
  5f0e28:	e5431001 	strb	r1, [r3, #-1]
  5f0e2c:	e5d20001 	ldrb	r0, [r2, #1]
  5f0e30:	e0211000 	eor	r1, r1, r0
  5f0e34:	e5c21001 	strb	r1, [r2, #1]
  5f0e38:	e5530001 	ldrb	r0, [r3, #-1]
  5f0e3c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f0e40:	e0211000 	eor	r1, r1, r0
  5f0e44:	e5431001 	strb	r1, [r3, #-1]
  5f0e48:	e2833001 	add	r3, r3, #1	; 0x1
  5f0e4c:	3afffff1 	bcc	5f0e18 <_ZN4Data14ActorSpyTarget4readEP11IStreamBase+0x44>
  5f0e50:	e2857008 	add	r7, r5, #8	; 0x8
  5f0e54:	e594c000 	ldr	ip, [r4]
  5f0e58:	e3a02004 	mov	r2, #4	; 0x4
  5f0e5c:	e3a03000 	mov	r3, #0	; 0x0
  5f0e60:	e1a00004 	mov	r0, r4
  5f0e64:	e1a01007 	mov	r1, r7
  5f0e68:	e1a0e00f 	mov	lr, pc
  5f0e6c:	e59cf014 	ldr	pc, [ip, #20]
  5f0e70:	e285600c 	add	r6, r5, #12	; 0xc
  5f0e74:	e1a00007 	mov	r0, r7
  5f0e78:	e28d7004 	add	r7, sp, #4	; 0x4
  5f0e7c:	ebfd5c51 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f0e80:	e594c000 	ldr	ip, [r4]
  5f0e84:	e3a02004 	mov	r2, #4	; 0x4
  5f0e88:	e3a03000 	mov	r3, #0	; 0x0
  5f0e8c:	e1a00004 	mov	r0, r4
  5f0e90:	e1a01006 	mov	r1, r6
  5f0e94:	e1a0e00f 	mov	lr, pc
  5f0e98:	e59cf014 	ldr	pc, [ip, #20]
  5f0e9c:	e1a00006 	mov	r0, r6
  5f0ea0:	ebfd5c48 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f0ea4:	e3a02004 	mov	r2, #4	; 0x4
  5f0ea8:	e3a03000 	mov	r3, #0	; 0x0
  5f0eac:	e594c000 	ldr	ip, [r4]
  5f0eb0:	e1a00004 	mov	r0, r4
  5f0eb4:	e1a01007 	mov	r1, r7
  5f0eb8:	e1a0e00f 	mov	lr, pc
  5f0ebc:	e59cf014 	ldr	pc, [ip, #20]
  5f0ec0:	e2855010 	add	r5, r5, #16	; 0x10
  5f0ec4:	e1a00007 	mov	r0, r7
  5f0ec8:	eb0094b4 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f0ecc:	e59d1004 	ldr	r1, [sp, #4]
  5f0ed0:	e1a00005 	mov	r0, r5
  5f0ed4:	ebfd5e93 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f0ed8:	e1a00005 	mov	r0, r5
  5f0edc:	eb009c00 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f0ee0:	e59d2004 	ldr	r2, [sp, #4]
  5f0ee4:	e3a03000 	mov	r3, #0	; 0x0
  5f0ee8:	e1a01000 	mov	r1, r0
  5f0eec:	e1a00004 	mov	r0, r4
  5f0ef0:	ebf6794a 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f0ef4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f0ef8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
