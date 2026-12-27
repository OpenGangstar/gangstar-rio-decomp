/* _ZN4Data22ObjectEnableCollisions4readEP11IStreamBase
 * Data::ObjectEnableCollisions::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14496
 * Address: 0x005f3ea8  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectEnableCollisions
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14496
 * Status: analysis listing
 */

005f3ea8 <_ZN4Data22ObjectEnableCollisions4readEP11IStreamBase>:
  5f3ea8:	e92d4070 	push	{r4, r5, r6, lr}
  5f3eac:	e1a04001 	mov	r4, r1
  5f3eb0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f3eb4:	e2801004 	add	r1, r0, #4	; 0x4
  5f3eb8:	e3a03000 	mov	r3, #0	; 0x0
  5f3ebc:	e1a05000 	mov	r5, r0
  5f3ec0:	e594c000 	ldr	ip, [r4]
  5f3ec4:	e1a00004 	mov	r0, r4
  5f3ec8:	e3a02004 	mov	r2, #4	; 0x4
  5f3ecc:	e1a0e00f 	mov	lr, pc
  5f3ed0:	e59cf014 	ldr	pc, [ip, #20]
  5f3ed4:	e3a03001 	mov	r3, #1	; 0x1
  5f3ed8:	e3530000 	cmp	r3, #0	; 0x0
  5f3edc:	e58d3000 	str	r3, [sp]
  5f3ee0:	1a00000f 	bne	5f3f24 <_ZN4Data22ObjectEnableCollisions4readEP11IStreamBase+0x7c>
  5f3ee4:	e2853005 	add	r3, r5, #5	; 0x5
  5f3ee8:	e2852006 	add	r2, r5, #6	; 0x6
  5f3eec:	e5d20001 	ldrb	r0, [r2, #1]
  5f3ef0:	e1530002 	cmp	r3, r2
  5f3ef4:	e5531001 	ldrb	r1, [r3, #-1]
  5f3ef8:	e0201001 	eor	r1, r0, r1
  5f3efc:	e5431001 	strb	r1, [r3, #-1]
  5f3f00:	e5d20001 	ldrb	r0, [r2, #1]
  5f3f04:	e0211000 	eor	r1, r1, r0
  5f3f08:	e5c21001 	strb	r1, [r2, #1]
  5f3f0c:	e5530001 	ldrb	r0, [r3, #-1]
  5f3f10:	e2422001 	sub	r2, r2, #1	; 0x1
  5f3f14:	e0211000 	eor	r1, r1, r0
  5f3f18:	e5431001 	strb	r1, [r3, #-1]
  5f3f1c:	e2833001 	add	r3, r3, #1	; 0x1
  5f3f20:	3afffff1 	bcc	5f3eec <_ZN4Data22ObjectEnableCollisions4readEP11IStreamBase+0x44>
  5f3f24:	e28d6004 	add	r6, sp, #4	; 0x4
  5f3f28:	e3a02004 	mov	r2, #4	; 0x4
  5f3f2c:	e3a03000 	mov	r3, #0	; 0x0
  5f3f30:	e594c000 	ldr	ip, [r4]
  5f3f34:	e1a00004 	mov	r0, r4
  5f3f38:	e1a01006 	mov	r1, r6
  5f3f3c:	e1a0e00f 	mov	lr, pc
  5f3f40:	e59cf014 	ldr	pc, [ip, #20]
  5f3f44:	e2855008 	add	r5, r5, #8	; 0x8
  5f3f48:	e1a00006 	mov	r0, r6
  5f3f4c:	eb008893 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f3f50:	e59d1004 	ldr	r1, [sp, #4]
  5f3f54:	e1a00005 	mov	r0, r5
  5f3f58:	ebfd5272 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f3f5c:	e1a00005 	mov	r0, r5
  5f3f60:	eb008fdf 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f3f64:	e59d2004 	ldr	r2, [sp, #4]
  5f3f68:	e3a03000 	mov	r3, #0	; 0x0
  5f3f6c:	e1a01000 	mov	r1, r0
  5f3f70:	e1a00004 	mov	r0, r4
  5f3f74:	ebf66d29 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f3f78:	e28dd008 	add	sp, sp, #8	; 0x8
  5f3f7c:	e8bd8070 	pop	{r4, r5, r6, pc}
