/* _ZN9Character9setInSeatEv
 * Character::setInSeat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10980
 * Address: 0x00581bc8  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10980
 * Status: analysis listing
 */

00581bc8 <_ZN9Character9setInSeatEv>:
  581bc8:	e92d4070 	push	{r4, r5, r6, lr}
  581bcc:	e5905708 	ldr	r5, [r0, #1800]
  581bd0:	e59f6140 	ldr	r6, [pc, #320]	; 581d18 <_ZN9Character9setInSeatEv+0x150>
  581bd4:	e24dd008 	sub	sp, sp, #8	; 0x8
  581bd8:	e3550000 	cmp	r5, #0	; 0x0
  581bdc:	e1a04000 	mov	r4, r0
  581be0:	e08f6006 	add	r6, pc, r6
  581be4:	e5903884 	ldr	r3, [r0, #2180]
  581be8:	ba000033 	blt	581cbc <_ZN9Character9setInSeatEv+0xf4>
  581bec:	e59327d0 	ldr	r2, [r3, #2000]
  581bf0:	e1550002 	cmp	r5, r2
  581bf4:	aa00002e 	bge	581cb4 <_ZN9Character9setInSeatEv+0xec>
  581bf8:	e59327dc 	ldr	r2, [r3, #2012]
  581bfc:	e0853105 	add	r3, r5, r5, lsl #2
  581c00:	e1a01103 	lsl	r1, r3, #2
  581c04:	e7820103 	str	r0, [r2, r3, lsl #2]
  581c08:	e5903884 	ldr	r3, [r0, #2180]
  581c0c:	e59327d0 	ldr	r2, [r3, #2000]
  581c10:	e1550002 	cmp	r5, r2
  581c14:	aa000026 	bge	581cb4 <_ZN9Character9setInSeatEv+0xec>
  581c18:	e593c7dc 	ldr	ip, [r3, #2012]
  581c1c:	e08c1001 	add	r1, ip, r1
  581c20:	e5911004 	ldr	r1, [r1, #4]
  581c24:	e3510000 	cmp	r1, #0	; 0x0
  581c28:	0a000002 	beq	581c38 <_ZN9Character9setInSeatEv+0x70>
  581c2c:	ebffc6ce 	bl	57376c <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeE>
  581c30:	e5943884 	ldr	r3, [r4, #2180]
  581c34:	e59327d0 	ldr	r2, [r3, #2000]
  581c38:	e1550002 	cmp	r5, r2
  581c3c:	aa000029 	bge	581ce8 <_ZN9Character9setInSeatEv+0x120>
  581c40:	e59337dc 	ldr	r3, [r3, #2012]
  581c44:	e0852105 	add	r2, r5, r5, lsl #2
  581c48:	e0833102 	add	r3, r3, r2, lsl #2
  581c4c:	e5d33010 	ldrb	r3, [r3, #16]
  581c50:	e3530000 	cmp	r3, #0	; 0x0
  581c54:	0a000023 	beq	581ce8 <_ZN9Character9setInSeatEv+0x120>
  581c58:	e59fc0bc 	ldr	ip, [pc, #188]	; 581d1c <_ZN9Character9setInSeatEv+0x154>
  581c5c:	e3a05000 	mov	r5, #0	; 0x0
  581c60:	e1a03005 	mov	r3, r5
  581c64:	e3a0104f 	mov	r1, #79	; 0x4f
  581c68:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  581c6c:	e1a00004 	mov	r0, r4
  581c70:	e796600c 	ldr	r6, [r6, ip]
  581c74:	e58d5004 	str	r5, [sp, #4]
  581c78:	e58d6000 	str	r6, [sp]
  581c7c:	ebffd57f 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  581c80:	e1a03005 	mov	r3, r5
  581c84:	e1a00004 	mov	r0, r4
  581c88:	e3a01059 	mov	r1, #89	; 0x59
  581c8c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  581c90:	e58d6000 	str	r6, [sp]
  581c94:	e58d5004 	str	r5, [sp, #4]
  581c98:	ebffd578 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  581c9c:	e5943884 	ldr	r3, [r4, #2180]
  581ca0:	e3e02000 	mvn	r2, #0	; 0x0
  581ca4:	e5842704 	str	r2, [r4, #1796]
  581ca8:	e5843840 	str	r3, [r4, #2112]
  581cac:	e28dd008 	add	sp, sp, #8	; 0x8
  581cb0:	e8bd8070 	pop	{r4, r5, r6, pc}
  581cb4:	e3550000 	cmp	r5, #0	; 0x0
  581cb8:	aaffffde 	bge	581c38 <_ZN9Character9setInSeatEv+0x70>
  581cbc:	e59fe058 	ldr	lr, [pc, #88]	; 581d1c <_ZN9Character9setInSeatEv+0x154>
  581cc0:	e3a0c000 	mov	ip, #0	; 0x0
  581cc4:	e1a0300c 	mov	r3, ip
  581cc8:	e1a00004 	mov	r0, r4
  581ccc:	e3a010c7 	mov	r1, #199	; 0xc7
  581cd0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  581cd4:	e796e00e 	ldr	lr, [r6, lr]
  581cd8:	e58dc004 	str	ip, [sp, #4]
  581cdc:	e58de000 	str	lr, [sp]
  581ce0:	ebffd566 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  581ce4:	eaffffec 	b	581c9c <_ZN9Character9setInSeatEv+0xd4>
  581ce8:	e3550000 	cmp	r5, #0	; 0x0
  581cec:	1afffff2 	bne	581cbc <_ZN9Character9setInSeatEv+0xf4>
  581cf0:	e59fc024 	ldr	ip, [pc, #36]	; 581d1c <_ZN9Character9setInSeatEv+0x154>
  581cf4:	e1a03005 	mov	r3, r5
  581cf8:	e1a00004 	mov	r0, r4
  581cfc:	e3a010b1 	mov	r1, #177	; 0xb1
  581d00:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  581d04:	e58d5004 	str	r5, [sp, #4]
  581d08:	e796c00c 	ldr	ip, [r6, ip]
  581d0c:	e58dc000 	str	ip, [sp]
  581d10:	ebffd55a 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  581d14:	eaffffe0 	b	581c9c <_ZN9Character9setInSeatEv+0xd4>
  581d18:	009038c4 	.word	0x009038c4
  581d1c:	00002340 	.word	0x00002340
