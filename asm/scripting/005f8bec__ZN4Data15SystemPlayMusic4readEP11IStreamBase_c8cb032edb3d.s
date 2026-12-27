/* _ZN4Data15SystemPlayMusic4readEP11IStreamBase
 * Data::SystemPlayMusic::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28299
 * Address: 0x005f8bec  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemPlayMusic
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28299
 * Status: analysis listing
 */

005f8bec <_ZN4Data15SystemPlayMusic4readEP11IStreamBase>:
  5f8bec:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f8bf0:	e1a04001 	mov	r4, r1
  5f8bf4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f8bf8:	e2801004 	add	r1, r0, #4	; 0x4
  5f8bfc:	e3a03000 	mov	r3, #0	; 0x0
  5f8c00:	e1a05000 	mov	r5, r0
  5f8c04:	e594c000 	ldr	ip, [r4]
  5f8c08:	e1a00004 	mov	r0, r4
  5f8c0c:	e3a02004 	mov	r2, #4	; 0x4
  5f8c10:	e1a0e00f 	mov	lr, pc
  5f8c14:	e59cf014 	ldr	pc, [ip, #20]
  5f8c18:	e3a03001 	mov	r3, #1	; 0x1
  5f8c1c:	e3530000 	cmp	r3, #0	; 0x0
  5f8c20:	e58d3000 	str	r3, [sp]
  5f8c24:	1a00000f 	bne	5f8c68 <_ZN4Data15SystemPlayMusic4readEP11IStreamBase+0x7c>
  5f8c28:	e2853005 	add	r3, r5, #5	; 0x5
  5f8c2c:	e2852006 	add	r2, r5, #6	; 0x6
  5f8c30:	e5d20001 	ldrb	r0, [r2, #1]
  5f8c34:	e1530002 	cmp	r3, r2
  5f8c38:	e5531001 	ldrb	r1, [r3, #-1]
  5f8c3c:	e0201001 	eor	r1, r0, r1
  5f8c40:	e5431001 	strb	r1, [r3, #-1]
  5f8c44:	e5d20001 	ldrb	r0, [r2, #1]
  5f8c48:	e0211000 	eor	r1, r1, r0
  5f8c4c:	e5c21001 	strb	r1, [r2, #1]
  5f8c50:	e5530001 	ldrb	r0, [r3, #-1]
  5f8c54:	e2422001 	sub	r2, r2, #1	; 0x1
  5f8c58:	e0211000 	eor	r1, r1, r0
  5f8c5c:	e5431001 	strb	r1, [r3, #-1]
  5f8c60:	e2833001 	add	r3, r3, #1	; 0x1
  5f8c64:	3afffff1 	bcc	5f8c30 <_ZN4Data15SystemPlayMusic4readEP11IStreamBase+0x44>
  5f8c68:	e2857008 	add	r7, r5, #8	; 0x8
  5f8c6c:	e594c000 	ldr	ip, [r4]
  5f8c70:	e3a02004 	mov	r2, #4	; 0x4
  5f8c74:	e3a03000 	mov	r3, #0	; 0x0
  5f8c78:	e1a00004 	mov	r0, r4
  5f8c7c:	e1a01007 	mov	r1, r7
  5f8c80:	e1a0e00f 	mov	lr, pc
  5f8c84:	e59cf014 	ldr	pc, [ip, #20]
  5f8c88:	e28d6004 	add	r6, sp, #4	; 0x4
  5f8c8c:	e1a00007 	mov	r0, r7
  5f8c90:	e285500c 	add	r5, r5, #12	; 0xc
  5f8c94:	ebfd3ccb 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f8c98:	e3a02004 	mov	r2, #4	; 0x4
  5f8c9c:	e3a03000 	mov	r3, #0	; 0x0
  5f8ca0:	e594c000 	ldr	ip, [r4]
  5f8ca4:	e1a00004 	mov	r0, r4
  5f8ca8:	e1a01006 	mov	r1, r6
  5f8cac:	e1a0e00f 	mov	lr, pc
  5f8cb0:	e59cf014 	ldr	pc, [ip, #20]
  5f8cb4:	e1a00006 	mov	r0, r6
  5f8cb8:	eb007538 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f8cbc:	e59d1004 	ldr	r1, [sp, #4]
  5f8cc0:	e1a00005 	mov	r0, r5
  5f8cc4:	ebfd3f17 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f8cc8:	e1a00005 	mov	r0, r5
  5f8ccc:	eb007c84 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8cd0:	e59d2004 	ldr	r2, [sp, #4]
  5f8cd4:	e3a03000 	mov	r3, #0	; 0x0
  5f8cd8:	e1a01000 	mov	r1, r0
  5f8cdc:	e1a00004 	mov	r0, r4
  5f8ce0:	ebf659ce 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f8ce4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f8ce8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
