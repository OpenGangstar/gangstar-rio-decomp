/* _ZN4Data6VarSet4readEP11IStreamBase
 * Data::VarSet::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30480
 * Address: 0x005f9be4  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::VarSet
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30480
 * Status: analysis listing
 */

005f9be4 <_ZN4Data6VarSet4readEP11IStreamBase>:
  5f9be4:	e92d4070 	push	{r4, r5, r6, lr}
  5f9be8:	e1a04001 	mov	r4, r1
  5f9bec:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f9bf0:	e2801004 	add	r1, r0, #4	; 0x4
  5f9bf4:	e3a03000 	mov	r3, #0	; 0x0
  5f9bf8:	e1a05000 	mov	r5, r0
  5f9bfc:	e594c000 	ldr	ip, [r4]
  5f9c00:	e1a00004 	mov	r0, r4
  5f9c04:	e3a02004 	mov	r2, #4	; 0x4
  5f9c08:	e1a0e00f 	mov	lr, pc
  5f9c0c:	e59cf014 	ldr	pc, [ip, #20]
  5f9c10:	e3a03001 	mov	r3, #1	; 0x1
  5f9c14:	e3530000 	cmp	r3, #0	; 0x0
  5f9c18:	e58d3004 	str	r3, [sp, #4]
  5f9c1c:	1a00000f 	bne	5f9c60 <_ZN4Data6VarSet4readEP11IStreamBase+0x7c>
  5f9c20:	e2853005 	add	r3, r5, #5	; 0x5
  5f9c24:	e2852006 	add	r2, r5, #6	; 0x6
  5f9c28:	e5d20001 	ldrb	r0, [r2, #1]
  5f9c2c:	e1530002 	cmp	r3, r2
  5f9c30:	e5531001 	ldrb	r1, [r3, #-1]
  5f9c34:	e0201001 	eor	r1, r0, r1
  5f9c38:	e5431001 	strb	r1, [r3, #-1]
  5f9c3c:	e5d20001 	ldrb	r0, [r2, #1]
  5f9c40:	e0211000 	eor	r1, r1, r0
  5f9c44:	e5c21001 	strb	r1, [r2, #1]
  5f9c48:	e5530001 	ldrb	r0, [r3, #-1]
  5f9c4c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f9c50:	e0211000 	eor	r1, r1, r0
  5f9c54:	e5431001 	strb	r1, [r3, #-1]
  5f9c58:	e2833001 	add	r3, r3, #1	; 0x1
  5f9c5c:	3afffff1 	bcc	5f9c28 <_ZN4Data6VarSet4readEP11IStreamBase+0x44>
  5f9c60:	e2856008 	add	r6, r5, #8	; 0x8
  5f9c64:	e594c000 	ldr	ip, [r4]
  5f9c68:	e3a02004 	mov	r2, #4	; 0x4
  5f9c6c:	e3a03000 	mov	r3, #0	; 0x0
  5f9c70:	e1a00004 	mov	r0, r4
  5f9c74:	e1a01006 	mov	r1, r6
  5f9c78:	e1a0e00f 	mov	lr, pc
  5f9c7c:	e59cf014 	ldr	pc, [ip, #20]
  5f9c80:	e285500c 	add	r5, r5, #12	; 0xc
  5f9c84:	e1a00006 	mov	r0, r6
  5f9c88:	ebfd38ce 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9c8c:	e1a00004 	mov	r0, r4
  5f9c90:	e594c000 	ldr	ip, [r4]
  5f9c94:	e1a01005 	mov	r1, r5
  5f9c98:	e3a02004 	mov	r2, #4	; 0x4
  5f9c9c:	e3a03000 	mov	r3, #0	; 0x0
  5f9ca0:	e1a0e00f 	mov	lr, pc
  5f9ca4:	e59cf014 	ldr	pc, [ip, #20]
  5f9ca8:	e1a00005 	mov	r0, r5
  5f9cac:	ebfd38c5 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9cb0:	e28dd008 	add	sp, sp, #8	; 0x8
  5f9cb4:	e8bd8070 	pop	{r4, r5, r6, pc}
