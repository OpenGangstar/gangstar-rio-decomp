/* _ZN4Data11ActorWalkTo4readEP11IStreamBase
 * Data::ActorWalkTo::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9457
 * Address: 0x005f1e80  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorWalkTo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9457
 * Status: analysis listing
 */

005f1e80 <_ZN4Data11ActorWalkTo4readEP11IStreamBase>:
  5f1e80:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f1e84:	e1a04001 	mov	r4, r1
  5f1e88:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f1e8c:	e2801004 	add	r1, r0, #4	; 0x4
  5f1e90:	e3a03000 	mov	r3, #0	; 0x0
  5f1e94:	e1a05000 	mov	r5, r0
  5f1e98:	e594c000 	ldr	ip, [r4]
  5f1e9c:	e1a00004 	mov	r0, r4
  5f1ea0:	e3a02004 	mov	r2, #4	; 0x4
  5f1ea4:	e1a0e00f 	mov	lr, pc
  5f1ea8:	e59cf014 	ldr	pc, [ip, #20]
  5f1eac:	e3a03001 	mov	r3, #1	; 0x1
  5f1eb0:	e3530000 	cmp	r3, #0	; 0x0
  5f1eb4:	e58d3004 	str	r3, [sp, #4]
  5f1eb8:	1a00000f 	bne	5f1efc <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0x7c>
  5f1ebc:	e2853005 	add	r3, r5, #5	; 0x5
  5f1ec0:	e2852006 	add	r2, r5, #6	; 0x6
  5f1ec4:	e5d20001 	ldrb	r0, [r2, #1]
  5f1ec8:	e1530002 	cmp	r3, r2
  5f1ecc:	e5531001 	ldrb	r1, [r3, #-1]
  5f1ed0:	e0201001 	eor	r1, r0, r1
  5f1ed4:	e5431001 	strb	r1, [r3, #-1]
  5f1ed8:	e5d20001 	ldrb	r0, [r2, #1]
  5f1edc:	e0211000 	eor	r1, r1, r0
  5f1ee0:	e5c21001 	strb	r1, [r2, #1]
  5f1ee4:	e5530001 	ldrb	r0, [r3, #-1]
  5f1ee8:	e2422001 	sub	r2, r2, #1	; 0x1
  5f1eec:	e0211000 	eor	r1, r1, r0
  5f1ef0:	e5431001 	strb	r1, [r3, #-1]
  5f1ef4:	e2833001 	add	r3, r3, #1	; 0x1
  5f1ef8:	3afffff1 	bcc	5f1ec4 <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0x44>
  5f1efc:	e28d700c 	add	r7, sp, #12	; 0xc
  5f1f00:	e594c000 	ldr	ip, [r4]
  5f1f04:	e3a02004 	mov	r2, #4	; 0x4
  5f1f08:	e3a03000 	mov	r3, #0	; 0x0
  5f1f0c:	e1a00004 	mov	r0, r4
  5f1f10:	e1a01007 	mov	r1, r7
  5f1f14:	e1a0e00f 	mov	lr, pc
  5f1f18:	e59cf014 	ldr	pc, [ip, #20]
  5f1f1c:	e2856008 	add	r6, r5, #8	; 0x8
  5f1f20:	e1a00007 	mov	r0, r7
  5f1f24:	e28d7008 	add	r7, sp, #8	; 0x8
  5f1f28:	eb00909c 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1f2c:	e59d100c 	ldr	r1, [sp, #12]
  5f1f30:	e1a00006 	mov	r0, r6
  5f1f34:	e285500c 	add	r5, r5, #12	; 0xc
  5f1f38:	ebfd5a7a 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1f3c:	e1a00006 	mov	r0, r6
  5f1f40:	eb0097e7 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f1f44:	e59d200c 	ldr	r2, [sp, #12]
  5f1f48:	e3a03000 	mov	r3, #0	; 0x0
  5f1f4c:	e1a01000 	mov	r1, r0
  5f1f50:	e1a00004 	mov	r0, r4
  5f1f54:	ebf67531 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f1f58:	e3a02004 	mov	r2, #4	; 0x4
  5f1f5c:	e3a03000 	mov	r3, #0	; 0x0
  5f1f60:	e594c000 	ldr	ip, [r4]
  5f1f64:	e1a00004 	mov	r0, r4
  5f1f68:	e1a01007 	mov	r1, r7
  5f1f6c:	e1a0e00f 	mov	lr, pc
  5f1f70:	e59cf014 	ldr	pc, [ip, #20]
  5f1f74:	e1a00007 	mov	r0, r7
  5f1f78:	eb009088 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1f7c:	e59d1008 	ldr	r1, [sp, #8]
  5f1f80:	e1a00005 	mov	r0, r5
  5f1f84:	ebfd5a67 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1f88:	e1a00005 	mov	r0, r5
  5f1f8c:	eb0097d4 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f1f90:	e59d2008 	ldr	r2, [sp, #8]
  5f1f94:	e3a03000 	mov	r3, #0	; 0x0
  5f1f98:	e1a01000 	mov	r1, r0
  5f1f9c:	e1a00004 	mov	r0, r4
  5f1fa0:	ebf6751e 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f1fa4:	e28dd014 	add	sp, sp, #20	; 0x14
  5f1fa8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
