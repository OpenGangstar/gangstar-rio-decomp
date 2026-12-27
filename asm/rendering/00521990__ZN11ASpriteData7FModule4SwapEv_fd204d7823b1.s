/* _ZN11ASpriteData7FModule4SwapEv
 * ASpriteData::FModule::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1558
 * Address: 0x00521990  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1558
 * Status: analysis listing
 */

00521990 <_ZN11ASpriteData7FModule4SwapEv>:
  521990:	e3a03001 	mov	r3, #1	; 0x1
  521994:	e92d0030 	push	{r4, r5}
  521998:	e3530000 	cmp	r3, #0	; 0x0
  52199c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5219a0:	e58d3004 	str	r3, [sp, #4]
  5219a4:	1a000011 	bne	5219f0 <_ZN11ASpriteData7FModule4SwapEv+0x60>
  5219a8:	e0803003 	add	r3, r0, r3
  5219ac:	e1a02000 	mov	r2, r0
  5219b0:	e5d2c001 	ldrb	ip, [r2, #1]
  5219b4:	e1530002 	cmp	r3, r2
  5219b8:	e5531001 	ldrb	r1, [r3, #-1]
  5219bc:	e1a05003 	mov	r5, r3
  5219c0:	e1a04002 	mov	r4, r2
  5219c4:	e02c1001 	eor	r1, ip, r1
  5219c8:	e5431001 	strb	r1, [r3, #-1]
  5219cc:	e5d2c001 	ldrb	ip, [r2, #1]
  5219d0:	e021100c 	eor	r1, r1, ip
  5219d4:	e5c21001 	strb	r1, [r2, #1]
  5219d8:	e553c001 	ldrb	ip, [r3, #-1]
  5219dc:	e2422001 	sub	r2, r2, #1	; 0x1
  5219e0:	e021100c 	eor	r1, r1, ip
  5219e4:	e5431001 	strb	r1, [r3, #-1]
  5219e8:	e2833001 	add	r3, r3, #1	; 0x1
  5219ec:	3affffef 	bcc	5219b0 <_ZN11ASpriteData7FModule4SwapEv+0x20>
  5219f0:	e3a03001 	mov	r3, #1	; 0x1
  5219f4:	e58d3004 	str	r3, [sp, #4]
  5219f8:	e3530000 	cmp	r3, #0	; 0x0
  5219fc:	1a000011 	bne	521a48 <_ZN11ASpriteData7FModule4SwapEv+0xb8>
  521a00:	e2803003 	add	r3, r0, #3	; 0x3
  521a04:	e2802002 	add	r2, r0, #2	; 0x2
  521a08:	e5d2c001 	ldrb	ip, [r2, #1]
  521a0c:	e1530002 	cmp	r3, r2
  521a10:	e5531001 	ldrb	r1, [r3, #-1]
  521a14:	e1a05003 	mov	r5, r3
  521a18:	e1a04002 	mov	r4, r2
  521a1c:	e02c1001 	eor	r1, ip, r1
  521a20:	e5431001 	strb	r1, [r3, #-1]
  521a24:	e5d2c001 	ldrb	ip, [r2, #1]
  521a28:	e021100c 	eor	r1, r1, ip
  521a2c:	e5c21001 	strb	r1, [r2, #1]
  521a30:	e553c001 	ldrb	ip, [r3, #-1]
  521a34:	e2422001 	sub	r2, r2, #1	; 0x1
  521a38:	e021100c 	eor	r1, r1, ip
  521a3c:	e5431001 	strb	r1, [r3, #-1]
  521a40:	e2833001 	add	r3, r3, #1	; 0x1
  521a44:	3affffef 	bcc	521a08 <_ZN11ASpriteData7FModule4SwapEv+0x78>
  521a48:	e3a03001 	mov	r3, #1	; 0x1
  521a4c:	e58d3004 	str	r3, [sp, #4]
  521a50:	e3530000 	cmp	r3, #0	; 0x0
  521a54:	1a000010 	bne	521a9c <_ZN11ASpriteData7FModule4SwapEv+0x10c>
  521a58:	e2803004 	add	r3, r0, #4	; 0x4
  521a5c:	e2800005 	add	r0, r0, #5	; 0x5
  521a60:	e5d31001 	ldrb	r1, [r3, #1]
  521a64:	e1530000 	cmp	r3, r0
  521a68:	e5502001 	ldrb	r2, [r0, #-1]
  521a6c:	e1a04003 	mov	r4, r3
  521a70:	e0212002 	eor	r2, r1, r2
  521a74:	e5402001 	strb	r2, [r0, #-1]
  521a78:	e5d31001 	ldrb	r1, [r3, #1]
  521a7c:	e0222001 	eor	r2, r2, r1
  521a80:	e5c32001 	strb	r2, [r3, #1]
  521a84:	e5501001 	ldrb	r1, [r0, #-1]
  521a88:	e2433001 	sub	r3, r3, #1	; 0x1
  521a8c:	e0222001 	eor	r2, r2, r1
  521a90:	e5402001 	strb	r2, [r0, #-1]
  521a94:	e2800001 	add	r0, r0, #1	; 0x1
  521a98:	8afffff0 	bhi	521a60 <_ZN11ASpriteData7FModule4SwapEv+0xd0>
  521a9c:	e28dd008 	add	sp, sp, #8	; 0x8
  521aa0:	e8bd0030 	pop	{r4, r5}
  521aa4:	e12fff1e 	bx	lr
