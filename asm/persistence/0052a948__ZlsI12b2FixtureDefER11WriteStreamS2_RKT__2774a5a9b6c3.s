/* _ZlsI12b2FixtureDefER11WriteStreamS2_RKT_
 * WriteStream& operator<< <b2FixtureDef>(WriteStream&, b2FixtureDef const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16920
 * Address: 0x0052a948  Size: 0x2b8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16920
 * Status: analysis listing
 */

0052a948 <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_>:
  52a948:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  52a94c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  52a950:	e3a03000 	mov	r3, #0	; 0x0
  52a954:	e1a0a001 	mov	sl, r1
  52a958:	e5cd3007 	strb	r3, [sp, #7]
  52a95c:	e1a04000 	mov	r4, r0
  52a960:	e5916004 	ldr	r6, [r1, #4]
  52a964:	e5963004 	ldr	r3, [r6, #4]
  52a968:	e3530000 	cmp	r3, #0	; 0x0
  52a96c:	0a000024 	beq	52aa04 <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_+0xbc>
  52a970:	e3530001 	cmp	r3, #1	; 0x1
  52a974:	11a0500d 	movne	r5, sp
  52a978:	0a000031 	beq	52aa44 <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_+0xfc>
  52a97c:	e28a1014 	add	r1, sl, #20	; 0x14
  52a980:	e1a00004 	mov	r0, r4
  52a984:	eb007670 	bl	54834c <_ZlsIfER11WriteStreamS1_RKT_>
  52a988:	e28a1010 	add	r1, sl, #16	; 0x10
  52a98c:	eb00766e 	bl	54834c <_ZlsIfER11WriteStreamS1_RKT_>
  52a990:	e1da31ba 	ldrh	r3, [sl, #26]
  52a994:	e1a0100d 	mov	r1, sp
  52a998:	e1cd30b0 	strh	r3, [sp]
  52a99c:	e5d02004 	ldrb	r2, [r0, #4]
  52a9a0:	e1a06000 	mov	r6, r0
  52a9a4:	e3520000 	cmp	r2, #0	; 0x0
  52a9a8:	11a02443 	asrne	r2, r3, #8
  52a9ac:	11823403 	orrne	r3, r2, r3, lsl #8
  52a9b0:	e3a02002 	mov	r2, #2	; 0x2
  52a9b4:	11cd30b0 	strhne	r3, [sp]
  52a9b8:	e5903000 	ldr	r3, [r0]
  52a9bc:	e1a0e00f 	mov	lr, pc
  52a9c0:	e593f000 	ldr	pc, [r3]
  52a9c4:	e1da31bc 	ldrh	r3, [sl, #28]
  52a9c8:	e1a00006 	mov	r0, r6
  52a9cc:	e1a0100d 	mov	r1, sp
  52a9d0:	e1cd30b0 	strh	r3, [sp]
  52a9d4:	e5d62004 	ldrb	r2, [r6, #4]
  52a9d8:	e3520000 	cmp	r2, #0	; 0x0
  52a9dc:	11a02443 	asrne	r2, r3, #8
  52a9e0:	11823403 	orrne	r3, r2, r3, lsl #8
  52a9e4:	e3a02002 	mov	r2, #2	; 0x2
  52a9e8:	11cd30b0 	strhne	r3, [sp]
  52a9ec:	e5963000 	ldr	r3, [r6]
  52a9f0:	e1a0e00f 	mov	lr, pc
  52a9f4:	e593f000 	ldr	pc, [r3]
  52a9f8:	e1a00004 	mov	r0, r4
  52a9fc:	e28dd00c 	add	sp, sp, #12	; 0xc
  52aa00:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  52aa04:	e28d1008 	add	r1, sp, #8	; 0x8
  52aa08:	e3a03001 	mov	r3, #1	; 0x1
  52aa0c:	e1a0500d 	mov	r5, sp
  52aa10:	e5613001 	strb	r3, [r1, #-1]!
  52aa14:	eb007678 	bl	5483fc <_ZlsIhER11WriteStreamS1_RKT_>
  52aa18:	e2861008 	add	r1, r6, #8	; 0x8
  52aa1c:	eb00764a 	bl	54834c <_ZlsIfER11WriteStreamS1_RKT_>
  52aa20:	e286100c 	add	r1, r6, #12	; 0xc
  52aa24:	eb007648 	bl	54834c <_ZlsIfER11WriteStreamS1_RKT_>
  52aa28:	e2861010 	add	r1, r6, #16	; 0x10
  52aa2c:	eb007646 	bl	54834c <_ZlsIfER11WriteStreamS1_RKT_>
  52aa30:	e2861014 	add	r1, r6, #20	; 0x14
  52aa34:	eb007644 	bl	54834c <_ZlsIfER11WriteStreamS1_RKT_>
  52aa38:	e2861018 	add	r1, r6, #24	; 0x18
  52aa3c:	eb007642 	bl	54834c <_ZlsIfER11WriteStreamS1_RKT_>
  52aa40:	eaffffcd 	b	52a97c <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_+0x34>
  52aa44:	e28d1008 	add	r1, sp, #8	; 0x8
  52aa48:	e3a03002 	mov	r3, #2	; 0x2
  52aa4c:	e5613001 	strb	r3, [r1, #-1]!
  52aa50:	eb007669 	bl	5483fc <_ZlsIhER11WriteStreamS1_RKT_>
  52aa54:	e5962074 	ldr	r2, [r6, #116]
  52aa58:	e58d2000 	str	r2, [sp]
  52aa5c:	e5d01004 	ldrb	r1, [r0, #4]
  52aa60:	e1a03000 	mov	r3, r0
  52aa64:	e3510000 	cmp	r1, #0	; 0x0
  52aa68:	0a000006 	beq	52aa88 <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_+0x140>
  52aa6c:	e1a01c22 	lsr	r1, r2, #24
  52aa70:	e20208ff 	and	r0, r2, #16711680	; 0xff0000
  52aa74:	e1811c02 	orr	r1, r1, r2, lsl #24
  52aa78:	e2022cff 	and	r2, r2, #65280	; 0xff00
  52aa7c:	e1811420 	orr	r1, r1, r0, lsr #8
  52aa80:	e1812402 	orr	r2, r1, r2, lsl #8
  52aa84:	e58d2000 	str	r2, [sp]
  52aa88:	e1a00003 	mov	r0, r3
  52aa8c:	e1a0100d 	mov	r1, sp
  52aa90:	e5933000 	ldr	r3, [r3]
  52aa94:	e3a02004 	mov	r2, #4	; 0x4
  52aa98:	e1a0e00f 	mov	lr, pc
  52aa9c:	e593f000 	ldr	pc, [r3]
  52aaa0:	e5963074 	ldr	r3, [r6, #116]
  52aaa4:	e1a0500d 	mov	r5, sp
  52aaa8:	e3530000 	cmp	r3, #0	; 0x0
  52aaac:	daffffb2 	ble	52a97c <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_+0x34>
  52aab0:	e1a08006 	mov	r8, r6
  52aab4:	e286b050 	add	fp, r6, #80	; 0x50
  52aab8:	e3a07000 	mov	r7, #0	; 0x0
  52aabc:	e5d4c004 	ldrb	ip, [r4, #4]
  52aac0:	e1a0100d 	mov	r1, sp
  52aac4:	e5983014 	ldr	r3, [r8, #20]
  52aac8:	e3a02004 	mov	r2, #4	; 0x4
  52aacc:	e35c0000 	cmp	ip, #0	; 0x0
  52aad0:	e1a00004 	mov	r0, r4
  52aad4:	e58d3000 	str	r3, [sp]
  52aad8:	0a000006 	beq	52aaf8 <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_+0x1b0>
  52aadc:	e203e8ff 	and	lr, r3, #16711680	; 0xff0000
  52aae0:	e1a0cc23 	lsr	ip, r3, #24
  52aae4:	e2039cff 	and	r9, r3, #65280	; 0xff00
  52aae8:	e18c3c03 	orr	r3, ip, r3, lsl #24
  52aaec:	e183342e 	orr	r3, r3, lr, lsr #8
  52aaf0:	e1833409 	orr	r3, r3, r9, lsl #8
  52aaf4:	e58d3000 	str	r3, [sp]
  52aaf8:	e5943000 	ldr	r3, [r4]
  52aafc:	e1a0e00f 	mov	lr, pc
  52ab00:	e593f000 	ldr	pc, [r3]
  52ab04:	e5d4c004 	ldrb	ip, [r4, #4]
  52ab08:	e5983018 	ldr	r3, [r8, #24]
  52ab0c:	e1a0100d 	mov	r1, sp
  52ab10:	e35c0000 	cmp	ip, #0	; 0x0
  52ab14:	e3a02004 	mov	r2, #4	; 0x4
  52ab18:	e1a00004 	mov	r0, r4
  52ab1c:	e2888008 	add	r8, r8, #8	; 0x8
  52ab20:	e58d3000 	str	r3, [sp]
  52ab24:	0a000006 	beq	52ab44 <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_+0x1fc>
  52ab28:	e203e8ff 	and	lr, r3, #16711680	; 0xff0000
  52ab2c:	e1a0cc23 	lsr	ip, r3, #24
  52ab30:	e2039cff 	and	r9, r3, #65280	; 0xff00
  52ab34:	e18c3c03 	orr	r3, ip, r3, lsl #24
  52ab38:	e183342e 	orr	r3, r3, lr, lsr #8
  52ab3c:	e1833409 	orr	r3, r3, r9, lsl #8
  52ab40:	e58d3000 	str	r3, [sp]
  52ab44:	e5943000 	ldr	r3, [r4]
  52ab48:	e1a0e00f 	mov	lr, pc
  52ab4c:	e593f000 	ldr	pc, [r3]
  52ab50:	e5d4c004 	ldrb	ip, [r4, #4]
  52ab54:	e5bb3004 	ldr	r3, [fp, #4]!
  52ab58:	e1a0100d 	mov	r1, sp
  52ab5c:	e35c0000 	cmp	ip, #0	; 0x0
  52ab60:	e3a02004 	mov	r2, #4	; 0x4
  52ab64:	e1a00004 	mov	r0, r4
  52ab68:	e58d3000 	str	r3, [sp]
  52ab6c:	0a000006 	beq	52ab8c <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_+0x244>
  52ab70:	e203e8ff 	and	lr, r3, #16711680	; 0xff0000
  52ab74:	e1a0cc23 	lsr	ip, r3, #24
  52ab78:	e2039cff 	and	r9, r3, #65280	; 0xff00
  52ab7c:	e18c3c03 	orr	r3, ip, r3, lsl #24
  52ab80:	e183342e 	orr	r3, r3, lr, lsr #8
  52ab84:	e1833409 	orr	r3, r3, r9, lsl #8
  52ab88:	e58d3000 	str	r3, [sp]
  52ab8c:	e5943000 	ldr	r3, [r4]
  52ab90:	e1a0e00f 	mov	lr, pc
  52ab94:	e593f000 	ldr	pc, [r3]
  52ab98:	e5963074 	ldr	r3, [r6, #116]
  52ab9c:	e3a02004 	mov	r2, #4	; 0x4
  52aba0:	e5d4c004 	ldrb	ip, [r4, #4]
  52aba4:	e0873003 	add	r3, r7, r3
  52aba8:	e1a00004 	mov	r0, r4
  52abac:	e35c0000 	cmp	ip, #0	; 0x0
  52abb0:	e1a0100d 	mov	r1, sp
  52abb4:	e0236293 	mla	r3, r3, r2, r6
  52abb8:	e2877001 	add	r7, r7, #1	; 0x1
  52abbc:	e5933054 	ldr	r3, [r3, #84]
  52abc0:	e58d3000 	str	r3, [sp]
  52abc4:	0a000006 	beq	52abe4 <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_+0x29c>
  52abc8:	e203e8ff 	and	lr, r3, #16711680	; 0xff0000
  52abcc:	e1a0cc23 	lsr	ip, r3, #24
  52abd0:	e2039cff 	and	r9, r3, #65280	; 0xff00
  52abd4:	e18c3c03 	orr	r3, ip, r3, lsl #24
  52abd8:	e183342e 	orr	r3, r3, lr, lsr #8
  52abdc:	e1833409 	orr	r3, r3, r9, lsl #8
  52abe0:	e58d3000 	str	r3, [sp]
  52abe4:	e5943000 	ldr	r3, [r4]
  52abe8:	e1a0e00f 	mov	lr, pc
  52abec:	e593f000 	ldr	pc, [r3]
  52abf0:	e5963074 	ldr	r3, [r6, #116]
  52abf4:	e1530007 	cmp	r3, r7
  52abf8:	caffffaf 	bgt	52aabc <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_+0x174>
  52abfc:	eaffff5e 	b	52a97c <_ZlsI12b2FixtureDefER11WriteStreamS2_RKT_+0x34>
