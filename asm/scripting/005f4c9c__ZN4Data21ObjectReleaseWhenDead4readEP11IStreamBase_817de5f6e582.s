/* _ZN4Data21ObjectReleaseWhenDead4readEP11IStreamBase
 * Data::ObjectReleaseWhenDead::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6745
 * Address: 0x005f4c9c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectReleaseWhenDead
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6745
 * Status: analysis listing
 */

005f4c9c <_ZN4Data21ObjectReleaseWhenDead4readEP11IStreamBase>:
  5f4c9c:	e92d4070 	push	{r4, r5, r6, lr}
  5f4ca0:	e1a04001 	mov	r4, r1
  5f4ca4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f4ca8:	e2801004 	add	r1, r0, #4	; 0x4
  5f4cac:	e3a03000 	mov	r3, #0	; 0x0
  5f4cb0:	e1a05000 	mov	r5, r0
  5f4cb4:	e594c000 	ldr	ip, [r4]
  5f4cb8:	e1a00004 	mov	r0, r4
  5f4cbc:	e3a02004 	mov	r2, #4	; 0x4
  5f4cc0:	e1a0e00f 	mov	lr, pc
  5f4cc4:	e59cf014 	ldr	pc, [ip, #20]
  5f4cc8:	e3a03001 	mov	r3, #1	; 0x1
  5f4ccc:	e3530000 	cmp	r3, #0	; 0x0
  5f4cd0:	e58d3000 	str	r3, [sp]
  5f4cd4:	1a00000f 	bne	5f4d18 <_ZN4Data21ObjectReleaseWhenDead4readEP11IStreamBase+0x7c>
  5f4cd8:	e2853005 	add	r3, r5, #5	; 0x5
  5f4cdc:	e2852006 	add	r2, r5, #6	; 0x6
  5f4ce0:	e5d20001 	ldrb	r0, [r2, #1]
  5f4ce4:	e1530002 	cmp	r3, r2
  5f4ce8:	e5531001 	ldrb	r1, [r3, #-1]
  5f4cec:	e0201001 	eor	r1, r0, r1
  5f4cf0:	e5431001 	strb	r1, [r3, #-1]
  5f4cf4:	e5d20001 	ldrb	r0, [r2, #1]
  5f4cf8:	e0211000 	eor	r1, r1, r0
  5f4cfc:	e5c21001 	strb	r1, [r2, #1]
  5f4d00:	e5530001 	ldrb	r0, [r3, #-1]
  5f4d04:	e2422001 	sub	r2, r2, #1	; 0x1
  5f4d08:	e0211000 	eor	r1, r1, r0
  5f4d0c:	e5431001 	strb	r1, [r3, #-1]
  5f4d10:	e2833001 	add	r3, r3, #1	; 0x1
  5f4d14:	3afffff1 	bcc	5f4ce0 <_ZN4Data21ObjectReleaseWhenDead4readEP11IStreamBase+0x44>
  5f4d18:	e28d6004 	add	r6, sp, #4	; 0x4
  5f4d1c:	e3a02004 	mov	r2, #4	; 0x4
  5f4d20:	e3a03000 	mov	r3, #0	; 0x0
  5f4d24:	e594c000 	ldr	ip, [r4]
  5f4d28:	e1a00004 	mov	r0, r4
  5f4d2c:	e1a01006 	mov	r1, r6
  5f4d30:	e1a0e00f 	mov	lr, pc
  5f4d34:	e59cf014 	ldr	pc, [ip, #20]
  5f4d38:	e2855008 	add	r5, r5, #8	; 0x8
  5f4d3c:	e1a00006 	mov	r0, r6
  5f4d40:	eb008516 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4d44:	e59d1004 	ldr	r1, [sp, #4]
  5f4d48:	e1a00005 	mov	r0, r5
  5f4d4c:	ebfd4ef5 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4d50:	e1a00005 	mov	r0, r5
  5f4d54:	eb008c62 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f4d58:	e59d2004 	ldr	r2, [sp, #4]
  5f4d5c:	e3a03000 	mov	r3, #0	; 0x0
  5f4d60:	e1a01000 	mov	r1, r0
  5f4d64:	e1a00004 	mov	r0, r4
  5f4d68:	ebf669ac 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4d6c:	e28dd008 	add	sp, sp, #8	; 0x8
  5f4d70:	e8bd8070 	pop	{r4, r5, r6, pc}
