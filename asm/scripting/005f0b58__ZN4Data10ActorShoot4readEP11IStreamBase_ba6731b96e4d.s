/* _ZN4Data10ActorShoot4readEP11IStreamBase
 * Data::ActorShoot::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9835
 * Address: 0x005f0b58  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorShoot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9835
 * Status: analysis listing
 */

005f0b58 <_ZN4Data10ActorShoot4readEP11IStreamBase>:
  5f0b58:	e92d4070 	push	{r4, r5, r6, lr}
  5f0b5c:	e1a04001 	mov	r4, r1
  5f0b60:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f0b64:	e2801004 	add	r1, r0, #4	; 0x4
  5f0b68:	e3a03000 	mov	r3, #0	; 0x0
  5f0b6c:	e1a05000 	mov	r5, r0
  5f0b70:	e594c000 	ldr	ip, [r4]
  5f0b74:	e1a00004 	mov	r0, r4
  5f0b78:	e3a02004 	mov	r2, #4	; 0x4
  5f0b7c:	e1a0e00f 	mov	lr, pc
  5f0b80:	e59cf014 	ldr	pc, [ip, #20]
  5f0b84:	e3a03001 	mov	r3, #1	; 0x1
  5f0b88:	e3530000 	cmp	r3, #0	; 0x0
  5f0b8c:	e58d3000 	str	r3, [sp]
  5f0b90:	1a00000f 	bne	5f0bd4 <_ZN4Data10ActorShoot4readEP11IStreamBase+0x7c>
  5f0b94:	e2853005 	add	r3, r5, #5	; 0x5
  5f0b98:	e2852006 	add	r2, r5, #6	; 0x6
  5f0b9c:	e5d20001 	ldrb	r0, [r2, #1]
  5f0ba0:	e1530002 	cmp	r3, r2
  5f0ba4:	e5531001 	ldrb	r1, [r3, #-1]
  5f0ba8:	e0201001 	eor	r1, r0, r1
  5f0bac:	e5431001 	strb	r1, [r3, #-1]
  5f0bb0:	e5d20001 	ldrb	r0, [r2, #1]
  5f0bb4:	e0211000 	eor	r1, r1, r0
  5f0bb8:	e5c21001 	strb	r1, [r2, #1]
  5f0bbc:	e5530001 	ldrb	r0, [r3, #-1]
  5f0bc0:	e2422001 	sub	r2, r2, #1	; 0x1
  5f0bc4:	e0211000 	eor	r1, r1, r0
  5f0bc8:	e5431001 	strb	r1, [r3, #-1]
  5f0bcc:	e2833001 	add	r3, r3, #1	; 0x1
  5f0bd0:	3afffff1 	bcc	5f0b9c <_ZN4Data10ActorShoot4readEP11IStreamBase+0x44>
  5f0bd4:	e28d6004 	add	r6, sp, #4	; 0x4
  5f0bd8:	e3a02004 	mov	r2, #4	; 0x4
  5f0bdc:	e3a03000 	mov	r3, #0	; 0x0
  5f0be0:	e594c000 	ldr	ip, [r4]
  5f0be4:	e1a00004 	mov	r0, r4
  5f0be8:	e1a01006 	mov	r1, r6
  5f0bec:	e1a0e00f 	mov	lr, pc
  5f0bf0:	e59cf014 	ldr	pc, [ip, #20]
  5f0bf4:	e2855008 	add	r5, r5, #8	; 0x8
  5f0bf8:	e1a00006 	mov	r0, r6
  5f0bfc:	eb009567 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f0c00:	e59d1004 	ldr	r1, [sp, #4]
  5f0c04:	e1a00005 	mov	r0, r5
  5f0c08:	ebfd5f46 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f0c0c:	e1a00005 	mov	r0, r5
  5f0c10:	eb009cb3 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f0c14:	e59d2004 	ldr	r2, [sp, #4]
  5f0c18:	e3a03000 	mov	r3, #0	; 0x0
  5f0c1c:	e1a01000 	mov	r1, r0
  5f0c20:	e1a00004 	mov	r0, r4
  5f0c24:	ebf679fd 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f0c28:	e28dd008 	add	sp, sp, #8	; 0x8
  5f0c2c:	e8bd8070 	pop	{r4, r5, r6, pc}
