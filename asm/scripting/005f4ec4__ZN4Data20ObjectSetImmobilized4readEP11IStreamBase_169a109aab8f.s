/* _ZN4Data20ObjectSetImmobilized4readEP11IStreamBase
 * Data::ObjectSetImmobilized::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17142
 * Address: 0x005f4ec4  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSetImmobilized
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17142
 * Status: analysis listing
 */

005f4ec4 <_ZN4Data20ObjectSetImmobilized4readEP11IStreamBase>:
  5f4ec4:	e92d4070 	push	{r4, r5, r6, lr}
  5f4ec8:	e1a04001 	mov	r4, r1
  5f4ecc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f4ed0:	e2801004 	add	r1, r0, #4	; 0x4
  5f4ed4:	e3a03000 	mov	r3, #0	; 0x0
  5f4ed8:	e1a05000 	mov	r5, r0
  5f4edc:	e594c000 	ldr	ip, [r4]
  5f4ee0:	e1a00004 	mov	r0, r4
  5f4ee4:	e3a02004 	mov	r2, #4	; 0x4
  5f4ee8:	e1a0e00f 	mov	lr, pc
  5f4eec:	e59cf014 	ldr	pc, [ip, #20]
  5f4ef0:	e3a03001 	mov	r3, #1	; 0x1
  5f4ef4:	e3530000 	cmp	r3, #0	; 0x0
  5f4ef8:	e58d3000 	str	r3, [sp]
  5f4efc:	1a00000f 	bne	5f4f40 <_ZN4Data20ObjectSetImmobilized4readEP11IStreamBase+0x7c>
  5f4f00:	e2853005 	add	r3, r5, #5	; 0x5
  5f4f04:	e2852006 	add	r2, r5, #6	; 0x6
  5f4f08:	e5d20001 	ldrb	r0, [r2, #1]
  5f4f0c:	e1520003 	cmp	r2, r3
  5f4f10:	e5531001 	ldrb	r1, [r3, #-1]
  5f4f14:	e0201001 	eor	r1, r0, r1
  5f4f18:	e5431001 	strb	r1, [r3, #-1]
  5f4f1c:	e5d20001 	ldrb	r0, [r2, #1]
  5f4f20:	e0211000 	eor	r1, r1, r0
  5f4f24:	e5c21001 	strb	r1, [r2, #1]
  5f4f28:	e5530001 	ldrb	r0, [r3, #-1]
  5f4f2c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f4f30:	e0211000 	eor	r1, r1, r0
  5f4f34:	e5431001 	strb	r1, [r3, #-1]
  5f4f38:	e2833001 	add	r3, r3, #1	; 0x1
  5f4f3c:	8afffff1 	bhi	5f4f08 <_ZN4Data20ObjectSetImmobilized4readEP11IStreamBase+0x44>
  5f4f40:	e28d6004 	add	r6, sp, #4	; 0x4
  5f4f44:	e594c000 	ldr	ip, [r4]
  5f4f48:	e3a02001 	mov	r2, #1	; 0x1
  5f4f4c:	e3a03000 	mov	r3, #0	; 0x0
  5f4f50:	e1a00004 	mov	r0, r4
  5f4f54:	e2851008 	add	r1, r5, #8	; 0x8
  5f4f58:	e1a0e00f 	mov	lr, pc
  5f4f5c:	e59cf014 	ldr	pc, [ip, #20]
  5f4f60:	e3a02004 	mov	r2, #4	; 0x4
  5f4f64:	e3a03000 	mov	r3, #0	; 0x0
  5f4f68:	e594c000 	ldr	ip, [r4]
  5f4f6c:	e1a00004 	mov	r0, r4
  5f4f70:	e1a01006 	mov	r1, r6
  5f4f74:	e1a0e00f 	mov	lr, pc
  5f4f78:	e59cf014 	ldr	pc, [ip, #20]
  5f4f7c:	e285500c 	add	r5, r5, #12	; 0xc
  5f4f80:	e1a00006 	mov	r0, r6
  5f4f84:	eb008485 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4f88:	e59d1004 	ldr	r1, [sp, #4]
  5f4f8c:	e1a00005 	mov	r0, r5
  5f4f90:	ebfd4e64 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4f94:	e1a00005 	mov	r0, r5
  5f4f98:	eb008bd1 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f4f9c:	e59d2004 	ldr	r2, [sp, #4]
  5f4fa0:	e3a03000 	mov	r3, #0	; 0x0
  5f4fa4:	e1a01000 	mov	r1, r0
  5f4fa8:	e1a00004 	mov	r0, r4
  5f4fac:	ebf6691b 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4fb0:	e28dd008 	add	sp, sp, #8	; 0x8
  5f4fb4:	e8bd8070 	pop	{r4, r5, r6, pc}
