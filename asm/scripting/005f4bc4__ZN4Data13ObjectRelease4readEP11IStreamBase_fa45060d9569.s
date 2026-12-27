/* _ZN4Data13ObjectRelease4readEP11IStreamBase
 * Data::ObjectRelease::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7805
 * Address: 0x005f4bc4  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectRelease
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7805
 * Status: analysis listing
 */

005f4bc4 <_ZN4Data13ObjectRelease4readEP11IStreamBase>:
  5f4bc4:	e92d4070 	push	{r4, r5, r6, lr}
  5f4bc8:	e1a04001 	mov	r4, r1
  5f4bcc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f4bd0:	e2801004 	add	r1, r0, #4	; 0x4
  5f4bd4:	e3a03000 	mov	r3, #0	; 0x0
  5f4bd8:	e1a05000 	mov	r5, r0
  5f4bdc:	e594c000 	ldr	ip, [r4]
  5f4be0:	e1a00004 	mov	r0, r4
  5f4be4:	e3a02004 	mov	r2, #4	; 0x4
  5f4be8:	e1a0e00f 	mov	lr, pc
  5f4bec:	e59cf014 	ldr	pc, [ip, #20]
  5f4bf0:	e3a03001 	mov	r3, #1	; 0x1
  5f4bf4:	e3530000 	cmp	r3, #0	; 0x0
  5f4bf8:	e58d3000 	str	r3, [sp]
  5f4bfc:	1a00000f 	bne	5f4c40 <_ZN4Data13ObjectRelease4readEP11IStreamBase+0x7c>
  5f4c00:	e2853005 	add	r3, r5, #5	; 0x5
  5f4c04:	e2852006 	add	r2, r5, #6	; 0x6
  5f4c08:	e5d20001 	ldrb	r0, [r2, #1]
  5f4c0c:	e1530002 	cmp	r3, r2
  5f4c10:	e5531001 	ldrb	r1, [r3, #-1]
  5f4c14:	e0201001 	eor	r1, r0, r1
  5f4c18:	e5431001 	strb	r1, [r3, #-1]
  5f4c1c:	e5d20001 	ldrb	r0, [r2, #1]
  5f4c20:	e0211000 	eor	r1, r1, r0
  5f4c24:	e5c21001 	strb	r1, [r2, #1]
  5f4c28:	e5530001 	ldrb	r0, [r3, #-1]
  5f4c2c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f4c30:	e0211000 	eor	r1, r1, r0
  5f4c34:	e5431001 	strb	r1, [r3, #-1]
  5f4c38:	e2833001 	add	r3, r3, #1	; 0x1
  5f4c3c:	3afffff1 	bcc	5f4c08 <_ZN4Data13ObjectRelease4readEP11IStreamBase+0x44>
  5f4c40:	e28d6004 	add	r6, sp, #4	; 0x4
  5f4c44:	e3a02004 	mov	r2, #4	; 0x4
  5f4c48:	e3a03000 	mov	r3, #0	; 0x0
  5f4c4c:	e594c000 	ldr	ip, [r4]
  5f4c50:	e1a00004 	mov	r0, r4
  5f4c54:	e1a01006 	mov	r1, r6
  5f4c58:	e1a0e00f 	mov	lr, pc
  5f4c5c:	e59cf014 	ldr	pc, [ip, #20]
  5f4c60:	e2855008 	add	r5, r5, #8	; 0x8
  5f4c64:	e1a00006 	mov	r0, r6
  5f4c68:	eb00854c 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4c6c:	e59d1004 	ldr	r1, [sp, #4]
  5f4c70:	e1a00005 	mov	r0, r5
  5f4c74:	ebfd4f2b 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4c78:	e1a00005 	mov	r0, r5
  5f4c7c:	eb008c98 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f4c80:	e59d2004 	ldr	r2, [sp, #4]
  5f4c84:	e3a03000 	mov	r3, #0	; 0x0
  5f4c88:	e1a01000 	mov	r1, r0
  5f4c8c:	e1a00004 	mov	r0, r4
  5f4c90:	ebf669e2 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4c94:	e28dd008 	add	sp, sp, #8	; 0x8
  5f4c98:	e8bd8070 	pop	{r4, r5, r6, pc}
