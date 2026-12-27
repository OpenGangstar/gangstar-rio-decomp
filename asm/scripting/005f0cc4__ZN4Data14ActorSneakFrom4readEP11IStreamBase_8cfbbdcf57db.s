/* _ZN4Data14ActorSneakFrom4readEP11IStreamBase
 * Data::ActorSneakFrom::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 302
 * Address: 0x005f0cc4  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSneakFrom
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 302
 * Status: analysis listing
 */

005f0cc4 <_ZN4Data14ActorSneakFrom4readEP11IStreamBase>:
  5f0cc4:	e92d4070 	push	{r4, r5, r6, lr}
  5f0cc8:	e1a04001 	mov	r4, r1
  5f0ccc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f0cd0:	e2801004 	add	r1, r0, #4	; 0x4
  5f0cd4:	e3a03000 	mov	r3, #0	; 0x0
  5f0cd8:	e1a05000 	mov	r5, r0
  5f0cdc:	e594c000 	ldr	ip, [r4]
  5f0ce0:	e1a00004 	mov	r0, r4
  5f0ce4:	e3a02004 	mov	r2, #4	; 0x4
  5f0ce8:	e1a0e00f 	mov	lr, pc
  5f0cec:	e59cf014 	ldr	pc, [ip, #20]
  5f0cf0:	e3a03001 	mov	r3, #1	; 0x1
  5f0cf4:	e3530000 	cmp	r3, #0	; 0x0
  5f0cf8:	e58d3000 	str	r3, [sp]
  5f0cfc:	1a00000f 	bne	5f0d40 <_ZN4Data14ActorSneakFrom4readEP11IStreamBase+0x7c>
  5f0d00:	e2853005 	add	r3, r5, #5	; 0x5
  5f0d04:	e2852006 	add	r2, r5, #6	; 0x6
  5f0d08:	e5d20001 	ldrb	r0, [r2, #1]
  5f0d0c:	e1530002 	cmp	r3, r2
  5f0d10:	e5531001 	ldrb	r1, [r3, #-1]
  5f0d14:	e0201001 	eor	r1, r0, r1
  5f0d18:	e5431001 	strb	r1, [r3, #-1]
  5f0d1c:	e5d20001 	ldrb	r0, [r2, #1]
  5f0d20:	e0211000 	eor	r1, r1, r0
  5f0d24:	e5c21001 	strb	r1, [r2, #1]
  5f0d28:	e5530001 	ldrb	r0, [r3, #-1]
  5f0d2c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f0d30:	e0211000 	eor	r1, r1, r0
  5f0d34:	e5431001 	strb	r1, [r3, #-1]
  5f0d38:	e2833001 	add	r3, r3, #1	; 0x1
  5f0d3c:	3afffff1 	bcc	5f0d08 <_ZN4Data14ActorSneakFrom4readEP11IStreamBase+0x44>
  5f0d40:	e594c000 	ldr	ip, [r4]
  5f0d44:	e3a02001 	mov	r2, #1	; 0x1
  5f0d48:	e3a03000 	mov	r3, #0	; 0x0
  5f0d4c:	e1a00004 	mov	r0, r4
  5f0d50:	e2851008 	add	r1, r5, #8	; 0x8
  5f0d54:	e28d6004 	add	r6, sp, #4	; 0x4
  5f0d58:	e1a0e00f 	mov	lr, pc
  5f0d5c:	e59cf014 	ldr	pc, [ip, #20]
  5f0d60:	e594c000 	ldr	ip, [r4]
  5f0d64:	e3a02001 	mov	r2, #1	; 0x1
  5f0d68:	e3a03000 	mov	r3, #0	; 0x0
  5f0d6c:	e1a00004 	mov	r0, r4
  5f0d70:	e2851009 	add	r1, r5, #9	; 0x9
  5f0d74:	e1a0e00f 	mov	lr, pc
  5f0d78:	e59cf014 	ldr	pc, [ip, #20]
  5f0d7c:	e3a02004 	mov	r2, #4	; 0x4
  5f0d80:	e3a03000 	mov	r3, #0	; 0x0
  5f0d84:	e594c000 	ldr	ip, [r4]
  5f0d88:	e1a00004 	mov	r0, r4
  5f0d8c:	e1a01006 	mov	r1, r6
  5f0d90:	e1a0e00f 	mov	lr, pc
  5f0d94:	e59cf014 	ldr	pc, [ip, #20]
  5f0d98:	e285500c 	add	r5, r5, #12	; 0xc
  5f0d9c:	e1a00006 	mov	r0, r6
  5f0da0:	eb0094fe 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f0da4:	e59d1004 	ldr	r1, [sp, #4]
  5f0da8:	e1a00005 	mov	r0, r5
  5f0dac:	ebfd5edd 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f0db0:	e1a00005 	mov	r0, r5
  5f0db4:	eb009c4a 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f0db8:	e59d2004 	ldr	r2, [sp, #4]
  5f0dbc:	e3a03000 	mov	r3, #0	; 0x0
  5f0dc0:	e1a01000 	mov	r1, r0
  5f0dc4:	e1a00004 	mov	r0, r4
  5f0dc8:	ebf67994 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f0dcc:	e28dd008 	add	sp, sp, #8	; 0x8
  5f0dd0:	e8bd8070 	pop	{r4, r5, r6, pc}
