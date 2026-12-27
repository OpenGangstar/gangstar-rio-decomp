/* _ZN4Data6VarInc4readEP11IStreamBase
 * Data::VarInc::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32010
 * Address: 0x005f9b10  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::VarInc
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32010
 * Status: analysis listing
 */

005f9b10 <_ZN4Data6VarInc4readEP11IStreamBase>:
  5f9b10:	e92d4070 	push	{r4, r5, r6, lr}
  5f9b14:	e1a04001 	mov	r4, r1
  5f9b18:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f9b1c:	e2801004 	add	r1, r0, #4	; 0x4
  5f9b20:	e3a03000 	mov	r3, #0	; 0x0
  5f9b24:	e1a05000 	mov	r5, r0
  5f9b28:	e594c000 	ldr	ip, [r4]
  5f9b2c:	e1a00004 	mov	r0, r4
  5f9b30:	e3a02004 	mov	r2, #4	; 0x4
  5f9b34:	e1a0e00f 	mov	lr, pc
  5f9b38:	e59cf014 	ldr	pc, [ip, #20]
  5f9b3c:	e3a03001 	mov	r3, #1	; 0x1
  5f9b40:	e3530000 	cmp	r3, #0	; 0x0
  5f9b44:	e58d3004 	str	r3, [sp, #4]
  5f9b48:	1a00000f 	bne	5f9b8c <_ZN4Data6VarInc4readEP11IStreamBase+0x7c>
  5f9b4c:	e2853005 	add	r3, r5, #5	; 0x5
  5f9b50:	e2852006 	add	r2, r5, #6	; 0x6
  5f9b54:	e5d20001 	ldrb	r0, [r2, #1]
  5f9b58:	e1530002 	cmp	r3, r2
  5f9b5c:	e5531001 	ldrb	r1, [r3, #-1]
  5f9b60:	e0201001 	eor	r1, r0, r1
  5f9b64:	e5431001 	strb	r1, [r3, #-1]
  5f9b68:	e5d20001 	ldrb	r0, [r2, #1]
  5f9b6c:	e0211000 	eor	r1, r1, r0
  5f9b70:	e5c21001 	strb	r1, [r2, #1]
  5f9b74:	e5530001 	ldrb	r0, [r3, #-1]
  5f9b78:	e2422001 	sub	r2, r2, #1	; 0x1
  5f9b7c:	e0211000 	eor	r1, r1, r0
  5f9b80:	e5431001 	strb	r1, [r3, #-1]
  5f9b84:	e2833001 	add	r3, r3, #1	; 0x1
  5f9b88:	3afffff1 	bcc	5f9b54 <_ZN4Data6VarInc4readEP11IStreamBase+0x44>
  5f9b8c:	e2856008 	add	r6, r5, #8	; 0x8
  5f9b90:	e594c000 	ldr	ip, [r4]
  5f9b94:	e3a02004 	mov	r2, #4	; 0x4
  5f9b98:	e3a03000 	mov	r3, #0	; 0x0
  5f9b9c:	e1a00004 	mov	r0, r4
  5f9ba0:	e1a01006 	mov	r1, r6
  5f9ba4:	e1a0e00f 	mov	lr, pc
  5f9ba8:	e59cf014 	ldr	pc, [ip, #20]
  5f9bac:	e285500c 	add	r5, r5, #12	; 0xc
  5f9bb0:	e1a00006 	mov	r0, r6
  5f9bb4:	ebfd3903 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9bb8:	e1a00004 	mov	r0, r4
  5f9bbc:	e594c000 	ldr	ip, [r4]
  5f9bc0:	e1a01005 	mov	r1, r5
  5f9bc4:	e3a02004 	mov	r2, #4	; 0x4
  5f9bc8:	e3a03000 	mov	r3, #0	; 0x0
  5f9bcc:	e1a0e00f 	mov	lr, pc
  5f9bd0:	e59cf014 	ldr	pc, [ip, #20]
  5f9bd4:	e1a00005 	mov	r0, r5
  5f9bd8:	ebfd38fa 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9bdc:	e28dd008 	add	sp, sp, #8	; 0x8
  5f9be0:	e8bd8070 	pop	{r4, r5, r6, pc}
