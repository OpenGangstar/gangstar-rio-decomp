/* _ZN11ASpriteData6AFrame4SwapEv
 * ASpriteData::AFrame::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34885
 * Address: 0x00521aa8  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34885
 * Status: analysis listing
 */

00521aa8 <_ZN11ASpriteData6AFrame4SwapEv>:
  521aa8:	e3a03001 	mov	r3, #1	; 0x1
  521aac:	e92d0030 	push	{r4, r5}
  521ab0:	e3530000 	cmp	r3, #0	; 0x0
  521ab4:	e24dd008 	sub	sp, sp, #8	; 0x8
  521ab8:	e58d3004 	str	r3, [sp, #4]
  521abc:	1a000011 	bne	521b08 <_ZN11ASpriteData6AFrame4SwapEv+0x60>
  521ac0:	e0803003 	add	r3, r0, r3
  521ac4:	e1a02000 	mov	r2, r0
  521ac8:	e5d2c001 	ldrb	ip, [r2, #1]
  521acc:	e1530002 	cmp	r3, r2
  521ad0:	e5531001 	ldrb	r1, [r3, #-1]
  521ad4:	e1a05003 	mov	r5, r3
  521ad8:	e1a04002 	mov	r4, r2
  521adc:	e02c1001 	eor	r1, ip, r1
  521ae0:	e5431001 	strb	r1, [r3, #-1]
  521ae4:	e5d2c001 	ldrb	ip, [r2, #1]
  521ae8:	e021100c 	eor	r1, r1, ip
  521aec:	e5c21001 	strb	r1, [r2, #1]
  521af0:	e553c001 	ldrb	ip, [r3, #-1]
  521af4:	e2422001 	sub	r2, r2, #1	; 0x1
  521af8:	e021100c 	eor	r1, r1, ip
  521afc:	e5431001 	strb	r1, [r3, #-1]
  521b00:	e2833001 	add	r3, r3, #1	; 0x1
  521b04:	3affffef 	bcc	521ac8 <_ZN11ASpriteData6AFrame4SwapEv+0x20>
  521b08:	e3a03001 	mov	r3, #1	; 0x1
  521b0c:	e58d3004 	str	r3, [sp, #4]
  521b10:	e3530000 	cmp	r3, #0	; 0x0
  521b14:	1a000011 	bne	521b60 <_ZN11ASpriteData6AFrame4SwapEv+0xb8>
  521b18:	e2803003 	add	r3, r0, #3	; 0x3
  521b1c:	e2802002 	add	r2, r0, #2	; 0x2
  521b20:	e5d2c001 	ldrb	ip, [r2, #1]
  521b24:	e1530002 	cmp	r3, r2
  521b28:	e5531001 	ldrb	r1, [r3, #-1]
  521b2c:	e1a05003 	mov	r5, r3
  521b30:	e1a04002 	mov	r4, r2
  521b34:	e02c1001 	eor	r1, ip, r1
  521b38:	e5431001 	strb	r1, [r3, #-1]
  521b3c:	e5d2c001 	ldrb	ip, [r2, #1]
  521b40:	e021100c 	eor	r1, r1, ip
  521b44:	e5c21001 	strb	r1, [r2, #1]
  521b48:	e553c001 	ldrb	ip, [r3, #-1]
  521b4c:	e2422001 	sub	r2, r2, #1	; 0x1
  521b50:	e021100c 	eor	r1, r1, ip
  521b54:	e5431001 	strb	r1, [r3, #-1]
  521b58:	e2833001 	add	r3, r3, #1	; 0x1
  521b5c:	3affffef 	bcc	521b20 <_ZN11ASpriteData6AFrame4SwapEv+0x78>
  521b60:	e3a03001 	mov	r3, #1	; 0x1
  521b64:	e58d3004 	str	r3, [sp, #4]
  521b68:	e3530000 	cmp	r3, #0	; 0x0
  521b6c:	1a000011 	bne	521bb8 <_ZN11ASpriteData6AFrame4SwapEv+0x110>
  521b70:	e2803005 	add	r3, r0, #5	; 0x5
  521b74:	e2802004 	add	r2, r0, #4	; 0x4
  521b78:	e5d2c001 	ldrb	ip, [r2, #1]
  521b7c:	e1520003 	cmp	r2, r3
  521b80:	e5531001 	ldrb	r1, [r3, #-1]
  521b84:	e1a04003 	mov	r4, r3
  521b88:	e1a05002 	mov	r5, r2
  521b8c:	e02c1001 	eor	r1, ip, r1
  521b90:	e5431001 	strb	r1, [r3, #-1]
  521b94:	e5d2c001 	ldrb	ip, [r2, #1]
  521b98:	e021100c 	eor	r1, r1, ip
  521b9c:	e5c21001 	strb	r1, [r2, #1]
  521ba0:	e553c001 	ldrb	ip, [r3, #-1]
  521ba4:	e2422001 	sub	r2, r2, #1	; 0x1
  521ba8:	e021100c 	eor	r1, r1, ip
  521bac:	e5431001 	strb	r1, [r3, #-1]
  521bb0:	e2833001 	add	r3, r3, #1	; 0x1
  521bb4:	8affffef 	bhi	521b78 <_ZN11ASpriteData6AFrame4SwapEv+0xd0>
  521bb8:	e3a03001 	mov	r3, #1	; 0x1
  521bbc:	e58d3004 	str	r3, [sp, #4]
  521bc0:	e3530000 	cmp	r3, #0	; 0x0
  521bc4:	1a000010 	bne	521c0c <_ZN11ASpriteData6AFrame4SwapEv+0x164>
  521bc8:	e2803006 	add	r3, r0, #6	; 0x6
  521bcc:	e2800007 	add	r0, r0, #7	; 0x7
  521bd0:	e5d31001 	ldrb	r1, [r3, #1]
  521bd4:	e1530000 	cmp	r3, r0
  521bd8:	e5502001 	ldrb	r2, [r0, #-1]
  521bdc:	e1a04003 	mov	r4, r3
  521be0:	e0212002 	eor	r2, r1, r2
  521be4:	e5402001 	strb	r2, [r0, #-1]
  521be8:	e5d31001 	ldrb	r1, [r3, #1]
  521bec:	e0222001 	eor	r2, r2, r1
  521bf0:	e5c32001 	strb	r2, [r3, #1]
  521bf4:	e5501001 	ldrb	r1, [r0, #-1]
  521bf8:	e2433001 	sub	r3, r3, #1	; 0x1
  521bfc:	e0222001 	eor	r2, r2, r1
  521c00:	e5402001 	strb	r2, [r0, #-1]
  521c04:	e2800001 	add	r0, r0, #1	; 0x1
  521c08:	8afffff0 	bhi	521bd0 <_ZN11ASpriteData6AFrame4SwapEv+0x128>
  521c0c:	e28dd008 	add	sp, sp, #8	; 0x8
  521c10:	e8bd0030 	pop	{r4, r5}
  521c14:	e12fff1e 	bx	lr
