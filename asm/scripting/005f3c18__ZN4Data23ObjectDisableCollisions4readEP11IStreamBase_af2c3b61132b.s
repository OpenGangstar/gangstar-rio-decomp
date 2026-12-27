/* _ZN4Data23ObjectDisableCollisions4readEP11IStreamBase
 * Data::ObjectDisableCollisions::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35817
 * Address: 0x005f3c18  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectDisableCollisions
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35817
 * Status: analysis listing
 */

005f3c18 <_ZN4Data23ObjectDisableCollisions4readEP11IStreamBase>:
  5f3c18:	e92d4070 	push	{r4, r5, r6, lr}
  5f3c1c:	e1a04001 	mov	r4, r1
  5f3c20:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f3c24:	e2801004 	add	r1, r0, #4	; 0x4
  5f3c28:	e3a03000 	mov	r3, #0	; 0x0
  5f3c2c:	e1a05000 	mov	r5, r0
  5f3c30:	e594c000 	ldr	ip, [r4]
  5f3c34:	e1a00004 	mov	r0, r4
  5f3c38:	e3a02004 	mov	r2, #4	; 0x4
  5f3c3c:	e1a0e00f 	mov	lr, pc
  5f3c40:	e59cf014 	ldr	pc, [ip, #20]
  5f3c44:	e3a03001 	mov	r3, #1	; 0x1
  5f3c48:	e3530000 	cmp	r3, #0	; 0x0
  5f3c4c:	e58d3000 	str	r3, [sp]
  5f3c50:	1a00000f 	bne	5f3c94 <_ZN4Data23ObjectDisableCollisions4readEP11IStreamBase+0x7c>
  5f3c54:	e2853005 	add	r3, r5, #5	; 0x5
  5f3c58:	e2852006 	add	r2, r5, #6	; 0x6
  5f3c5c:	e5d20001 	ldrb	r0, [r2, #1]
  5f3c60:	e1530002 	cmp	r3, r2
  5f3c64:	e5531001 	ldrb	r1, [r3, #-1]
  5f3c68:	e0201001 	eor	r1, r0, r1
  5f3c6c:	e5431001 	strb	r1, [r3, #-1]
  5f3c70:	e5d20001 	ldrb	r0, [r2, #1]
  5f3c74:	e0211000 	eor	r1, r1, r0
  5f3c78:	e5c21001 	strb	r1, [r2, #1]
  5f3c7c:	e5530001 	ldrb	r0, [r3, #-1]
  5f3c80:	e2422001 	sub	r2, r2, #1	; 0x1
  5f3c84:	e0211000 	eor	r1, r1, r0
  5f3c88:	e5431001 	strb	r1, [r3, #-1]
  5f3c8c:	e2833001 	add	r3, r3, #1	; 0x1
  5f3c90:	3afffff1 	bcc	5f3c5c <_ZN4Data23ObjectDisableCollisions4readEP11IStreamBase+0x44>
  5f3c94:	e28d6004 	add	r6, sp, #4	; 0x4
  5f3c98:	e3a02004 	mov	r2, #4	; 0x4
  5f3c9c:	e3a03000 	mov	r3, #0	; 0x0
  5f3ca0:	e594c000 	ldr	ip, [r4]
  5f3ca4:	e1a00004 	mov	r0, r4
  5f3ca8:	e1a01006 	mov	r1, r6
  5f3cac:	e1a0e00f 	mov	lr, pc
  5f3cb0:	e59cf014 	ldr	pc, [ip, #20]
  5f3cb4:	e2855008 	add	r5, r5, #8	; 0x8
  5f3cb8:	e1a00006 	mov	r0, r6
  5f3cbc:	eb008937 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f3cc0:	e59d1004 	ldr	r1, [sp, #4]
  5f3cc4:	e1a00005 	mov	r0, r5
  5f3cc8:	ebfd5316 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f3ccc:	e1a00005 	mov	r0, r5
  5f3cd0:	eb009083 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f3cd4:	e59d2004 	ldr	r2, [sp, #4]
  5f3cd8:	e3a03000 	mov	r3, #0	; 0x0
  5f3cdc:	e1a01000 	mov	r1, r0
  5f3ce0:	e1a00004 	mov	r0, r4
  5f3ce4:	ebf66dcd 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f3ce8:	e28dd008 	add	sp, sp, #8	; 0x8
  5f3cec:	e8bd8070 	pop	{r4, r5, r6, pc}
