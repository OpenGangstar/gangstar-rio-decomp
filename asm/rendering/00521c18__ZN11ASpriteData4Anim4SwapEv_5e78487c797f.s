/* _ZN11ASpriteData4Anim4SwapEv
 * ASpriteData::Anim::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16721
 * Address: 0x00521c18  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16721
 * Status: analysis listing
 */

00521c18 <_ZN11ASpriteData4Anim4SwapEv>:
  521c18:	e3a03001 	mov	r3, #1	; 0x1
  521c1c:	e92d0030 	push	{r4, r5}
  521c20:	e3530000 	cmp	r3, #0	; 0x0
  521c24:	e24dd008 	sub	sp, sp, #8	; 0x8
  521c28:	e58d3004 	str	r3, [sp, #4]
  521c2c:	1a000011 	bne	521c78 <_ZN11ASpriteData4Anim4SwapEv+0x60>
  521c30:	e0803003 	add	r3, r0, r3
  521c34:	e1a02000 	mov	r2, r0
  521c38:	e5d2c001 	ldrb	ip, [r2, #1]
  521c3c:	e1530002 	cmp	r3, r2
  521c40:	e5531001 	ldrb	r1, [r3, #-1]
  521c44:	e1a05003 	mov	r5, r3
  521c48:	e1a04002 	mov	r4, r2
  521c4c:	e02c1001 	eor	r1, ip, r1
  521c50:	e5431001 	strb	r1, [r3, #-1]
  521c54:	e5d2c001 	ldrb	ip, [r2, #1]
  521c58:	e021100c 	eor	r1, r1, ip
  521c5c:	e5c21001 	strb	r1, [r2, #1]
  521c60:	e553c001 	ldrb	ip, [r3, #-1]
  521c64:	e2422001 	sub	r2, r2, #1	; 0x1
  521c68:	e021100c 	eor	r1, r1, ip
  521c6c:	e5431001 	strb	r1, [r3, #-1]
  521c70:	e2833001 	add	r3, r3, #1	; 0x1
  521c74:	3affffef 	bcc	521c38 <_ZN11ASpriteData4Anim4SwapEv+0x20>
  521c78:	e3a03001 	mov	r3, #1	; 0x1
  521c7c:	e58d3004 	str	r3, [sp, #4]
  521c80:	e3530000 	cmp	r3, #0	; 0x0
  521c84:	1a000011 	bne	521cd0 <_ZN11ASpriteData4Anim4SwapEv+0xb8>
  521c88:	e2803003 	add	r3, r0, #3	; 0x3
  521c8c:	e2802002 	add	r2, r0, #2	; 0x2
  521c90:	e5d2c001 	ldrb	ip, [r2, #1]
  521c94:	e1530002 	cmp	r3, r2
  521c98:	e5531001 	ldrb	r1, [r3, #-1]
  521c9c:	e1a05003 	mov	r5, r3
  521ca0:	e1a04002 	mov	r4, r2
  521ca4:	e02c1001 	eor	r1, ip, r1
  521ca8:	e5431001 	strb	r1, [r3, #-1]
  521cac:	e5d2c001 	ldrb	ip, [r2, #1]
  521cb0:	e021100c 	eor	r1, r1, ip
  521cb4:	e5c21001 	strb	r1, [r2, #1]
  521cb8:	e553c001 	ldrb	ip, [r3, #-1]
  521cbc:	e2422001 	sub	r2, r2, #1	; 0x1
  521cc0:	e021100c 	eor	r1, r1, ip
  521cc4:	e5431001 	strb	r1, [r3, #-1]
  521cc8:	e2833001 	add	r3, r3, #1	; 0x1
  521ccc:	3affffef 	bcc	521c90 <_ZN11ASpriteData4Anim4SwapEv+0x78>
  521cd0:	e3a03001 	mov	r3, #1	; 0x1
  521cd4:	e58d3004 	str	r3, [sp, #4]
  521cd8:	e3530000 	cmp	r3, #0	; 0x0
  521cdc:	1a000011 	bne	521d28 <_ZN11ASpriteData4Anim4SwapEv+0x110>
  521ce0:	e2803005 	add	r3, r0, #5	; 0x5
  521ce4:	e2802006 	add	r2, r0, #6	; 0x6
  521ce8:	e5d2c001 	ldrb	ip, [r2, #1]
  521cec:	e1530002 	cmp	r3, r2
  521cf0:	e5531001 	ldrb	r1, [r3, #-1]
  521cf4:	e1a05003 	mov	r5, r3
  521cf8:	e1a04002 	mov	r4, r2
  521cfc:	e02c1001 	eor	r1, ip, r1
  521d00:	e5431001 	strb	r1, [r3, #-1]
  521d04:	e5d2c001 	ldrb	ip, [r2, #1]
  521d08:	e021100c 	eor	r1, r1, ip
  521d0c:	e5c21001 	strb	r1, [r2, #1]
  521d10:	e553c001 	ldrb	ip, [r3, #-1]
  521d14:	e2422001 	sub	r2, r2, #1	; 0x1
  521d18:	e021100c 	eor	r1, r1, ip
  521d1c:	e5431001 	strb	r1, [r3, #-1]
  521d20:	e2833001 	add	r3, r3, #1	; 0x1
  521d24:	3affffef 	bcc	521ce8 <_ZN11ASpriteData4Anim4SwapEv+0xd0>
  521d28:	e3a03001 	mov	r3, #1	; 0x1
  521d2c:	e58d3004 	str	r3, [sp, #4]
  521d30:	e3530000 	cmp	r3, #0	; 0x0
  521d34:	1a000010 	bne	521d7c <_ZN11ASpriteData4Anim4SwapEv+0x164>
  521d38:	e280300a 	add	r3, r0, #10	; 0xa
  521d3c:	e2800009 	add	r0, r0, #9	; 0x9
  521d40:	e5d31001 	ldrb	r1, [r3, #1]
  521d44:	e1530000 	cmp	r3, r0
  521d48:	e5502001 	ldrb	r2, [r0, #-1]
  521d4c:	e1a04003 	mov	r4, r3
  521d50:	e0212002 	eor	r2, r1, r2
  521d54:	e5402001 	strb	r2, [r0, #-1]
  521d58:	e5d31001 	ldrb	r1, [r3, #1]
  521d5c:	e0222001 	eor	r2, r2, r1
  521d60:	e5c32001 	strb	r2, [r3, #1]
  521d64:	e5501001 	ldrb	r1, [r0, #-1]
  521d68:	e2433001 	sub	r3, r3, #1	; 0x1
  521d6c:	e0222001 	eor	r2, r2, r1
  521d70:	e5402001 	strb	r2, [r0, #-1]
  521d74:	e2800001 	add	r0, r0, #1	; 0x1
  521d78:	8afffff0 	bhi	521d40 <_ZN11ASpriteData4Anim4SwapEv+0x128>
  521d7c:	e28dd008 	add	sp, sp, #8	; 0x8
  521d80:	e8bd0030 	pop	{r4, r5}
  521d84:	e12fff1e 	bx	lr
