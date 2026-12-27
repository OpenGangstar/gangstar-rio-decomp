/* _ZN4Data15ActorWaitGetOut4readEP11IStreamBase
 * Data::ActorWaitGetOut::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28922
 * Address: 0x005f1bf8  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorWaitGetOut
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28922
 * Status: analysis listing
 */

005f1bf8 <_ZN4Data15ActorWaitGetOut4readEP11IStreamBase>:
  5f1bf8:	e92d4070 	push	{r4, r5, r6, lr}
  5f1bfc:	e1a04001 	mov	r4, r1
  5f1c00:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f1c04:	e2801004 	add	r1, r0, #4	; 0x4
  5f1c08:	e3a03000 	mov	r3, #0	; 0x0
  5f1c0c:	e1a05000 	mov	r5, r0
  5f1c10:	e594c000 	ldr	ip, [r4]
  5f1c14:	e1a00004 	mov	r0, r4
  5f1c18:	e3a02004 	mov	r2, #4	; 0x4
  5f1c1c:	e1a0e00f 	mov	lr, pc
  5f1c20:	e59cf014 	ldr	pc, [ip, #20]
  5f1c24:	e3a03001 	mov	r3, #1	; 0x1
  5f1c28:	e3530000 	cmp	r3, #0	; 0x0
  5f1c2c:	e58d3000 	str	r3, [sp]
  5f1c30:	1a00000f 	bne	5f1c74 <_ZN4Data15ActorWaitGetOut4readEP11IStreamBase+0x7c>
  5f1c34:	e2853005 	add	r3, r5, #5	; 0x5
  5f1c38:	e2852006 	add	r2, r5, #6	; 0x6
  5f1c3c:	e5d20001 	ldrb	r0, [r2, #1]
  5f1c40:	e1530002 	cmp	r3, r2
  5f1c44:	e5531001 	ldrb	r1, [r3, #-1]
  5f1c48:	e0201001 	eor	r1, r0, r1
  5f1c4c:	e5431001 	strb	r1, [r3, #-1]
  5f1c50:	e5d20001 	ldrb	r0, [r2, #1]
  5f1c54:	e0211000 	eor	r1, r1, r0
  5f1c58:	e5c21001 	strb	r1, [r2, #1]
  5f1c5c:	e5530001 	ldrb	r0, [r3, #-1]
  5f1c60:	e2422001 	sub	r2, r2, #1	; 0x1
  5f1c64:	e0211000 	eor	r1, r1, r0
  5f1c68:	e5431001 	strb	r1, [r3, #-1]
  5f1c6c:	e2833001 	add	r3, r3, #1	; 0x1
  5f1c70:	3afffff1 	bcc	5f1c3c <_ZN4Data15ActorWaitGetOut4readEP11IStreamBase+0x44>
  5f1c74:	e28d6004 	add	r6, sp, #4	; 0x4
  5f1c78:	e3a02004 	mov	r2, #4	; 0x4
  5f1c7c:	e3a03000 	mov	r3, #0	; 0x0
  5f1c80:	e594c000 	ldr	ip, [r4]
  5f1c84:	e1a00004 	mov	r0, r4
  5f1c88:	e1a01006 	mov	r1, r6
  5f1c8c:	e1a0e00f 	mov	lr, pc
  5f1c90:	e59cf014 	ldr	pc, [ip, #20]
  5f1c94:	e2855008 	add	r5, r5, #8	; 0x8
  5f1c98:	e1a00006 	mov	r0, r6
  5f1c9c:	eb00913f 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1ca0:	e59d1004 	ldr	r1, [sp, #4]
  5f1ca4:	e1a00005 	mov	r0, r5
  5f1ca8:	ebfd5b1e 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1cac:	e1a00005 	mov	r0, r5
  5f1cb0:	eb00988b 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f1cb4:	e59d2004 	ldr	r2, [sp, #4]
  5f1cb8:	e3a03000 	mov	r3, #0	; 0x0
  5f1cbc:	e1a01000 	mov	r1, r0
  5f1cc0:	e1a00004 	mov	r0, r4
  5f1cc4:	ebf675d5 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f1cc8:	e28dd008 	add	sp, sp, #8	; 0x8
  5f1ccc:	e8bd8070 	pop	{r4, r5, r6, pc}
