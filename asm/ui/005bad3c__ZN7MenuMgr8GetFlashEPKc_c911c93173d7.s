/* _ZN7MenuMgr8GetFlashEPKc
 * MenuMgr::GetFlash(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19387
 * Address: 0x005bad3c  Size: 0x244
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19387
 * Status: analysis listing
 */

005bad3c <_ZN7MenuMgr8GetFlashEPKc>:
  5bad3c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5bad40:	e1a0a000 	mov	sl, r0
  5bad44:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5bad48:	e28d4010 	add	r4, sp, #16	; 0x10
  5bad4c:	e59a50a4 	ldr	r5, [sl, #164]
  5bad50:	e59a90a8 	ldr	r9, [sl, #168]
  5bad54:	e1a00004 	mov	r0, r4
  5bad58:	e28d2014 	add	r2, sp, #20	; 0x14
  5bad5c:	ebf8e8b9 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bad60:	e0653009 	rsb	r3, r5, r9
  5bad64:	e58d400c 	str	r4, [sp, #12]
  5bad68:	e1a07243 	asr	r7, r3, #4
  5bad6c:	e1a03143 	asr	r3, r3, #2
  5bad70:	e3570000 	cmp	r7, #0	; 0x0
  5bad74:	da000052 	ble	5baec4 <_ZN7MenuMgr8GetFlashEPKc+0x188>
  5bad78:	e59d6010 	ldr	r6, [sp, #16]
  5bad7c:	e246b00c 	sub	fp, r6, #12	; 0xc
  5bad80:	e516400c 	ldr	r4, [r6, #-12]
  5bad84:	ea000032 	b	5bae54 <_ZN7MenuMgr8GetFlashEPKc+0x118>
  5bad88:	e5953004 	ldr	r3, [r5, #4]
  5bad8c:	e5931114 	ldr	r1, [r3, #276]
  5bad90:	e1a00001 	mov	r0, r1
  5bad94:	e58d1004 	str	r1, [sp, #4]
  5bad98:	ebf6d5f1 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5bad9c:	e59d1004 	ldr	r1, [sp, #4]
  5bada0:	e1a08000 	mov	r8, r0
  5bada4:	e1a00006 	mov	r0, r6
  5bada8:	e1580004 	cmp	r8, r4
  5badac:	31a02008 	movcc	r2, r8
  5badb0:	21a02004 	movcs	r2, r4
  5badb4:	ebf6d7d6 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5badb8:	e3500000 	cmp	r0, #0	; 0x0
  5badbc:	1a000001 	bne	5badc8 <_ZN7MenuMgr8GetFlashEPKc+0x8c>
  5badc0:	e1580004 	cmp	r8, r4
  5badc4:	0a00004a 	beq	5baef4 <_ZN7MenuMgr8GetFlashEPKc+0x1b8>
  5badc8:	e5953008 	ldr	r3, [r5, #8]
  5badcc:	e5931114 	ldr	r1, [r3, #276]
  5badd0:	e1a00001 	mov	r0, r1
  5badd4:	e58d1004 	str	r1, [sp, #4]
  5badd8:	ebf6d5e1 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5baddc:	e59d1004 	ldr	r1, [sp, #4]
  5bade0:	e1a08000 	mov	r8, r0
  5bade4:	e1a00006 	mov	r0, r6
  5bade8:	e1580004 	cmp	r8, r4
  5badec:	31a02008 	movcc	r2, r8
  5badf0:	21a02004 	movcs	r2, r4
  5badf4:	ebf6d7c6 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5badf8:	e3500000 	cmp	r0, #0	; 0x0
  5badfc:	1a000001 	bne	5bae08 <_ZN7MenuMgr8GetFlashEPKc+0xcc>
  5bae00:	e1580004 	cmp	r8, r4
  5bae04:	0a00004f 	beq	5baf48 <_ZN7MenuMgr8GetFlashEPKc+0x20c>
  5bae08:	e595300c 	ldr	r3, [r5, #12]
  5bae0c:	e5931114 	ldr	r1, [r3, #276]
  5bae10:	e1a00001 	mov	r0, r1
  5bae14:	e58d1004 	str	r1, [sp, #4]
  5bae18:	ebf6d5d1 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5bae1c:	e59d1004 	ldr	r1, [sp, #4]
  5bae20:	e1a08000 	mov	r8, r0
  5bae24:	e1a00006 	mov	r0, r6
  5bae28:	e1580004 	cmp	r8, r4
  5bae2c:	31a02008 	movcc	r2, r8
  5bae30:	21a02004 	movcs	r2, r4
  5bae34:	ebf6d7b6 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5bae38:	e3500000 	cmp	r0, #0	; 0x0
  5bae3c:	1a000001 	bne	5bae48 <_ZN7MenuMgr8GetFlashEPKc+0x10c>
  5bae40:	e1540008 	cmp	r4, r8
  5bae44:	0a000041 	beq	5baf50 <_ZN7MenuMgr8GetFlashEPKc+0x214>
  5bae48:	e2577001 	subs	r7, r7, #1	; 0x1
  5bae4c:	e2855010 	add	r5, r5, #16	; 0x10
  5bae50:	0a000019 	beq	5baebc <_ZN7MenuMgr8GetFlashEPKc+0x180>
  5bae54:	e5953000 	ldr	r3, [r5]
  5bae58:	e5931114 	ldr	r1, [r3, #276]
  5bae5c:	e1a00001 	mov	r0, r1
  5bae60:	e58d1004 	str	r1, [sp, #4]
  5bae64:	ebf6d5be 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5bae68:	e59d1004 	ldr	r1, [sp, #4]
  5bae6c:	e1a08000 	mov	r8, r0
  5bae70:	e1a00006 	mov	r0, r6
  5bae74:	e1580004 	cmp	r8, r4
  5bae78:	31a02008 	movcc	r2, r8
  5bae7c:	21a02004 	movcs	r2, r4
  5bae80:	ebf6d7a3 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5bae84:	e3500000 	cmp	r0, #0	; 0x0
  5bae88:	1affffbe 	bne	5bad88 <_ZN7MenuMgr8GetFlashEPKc+0x4c>
  5bae8c:	e1580004 	cmp	r8, r4
  5bae90:	1affffbc 	bne	5bad88 <_ZN7MenuMgr8GetFlashEPKc+0x4c>
  5bae94:	e59f30e0 	ldr	r3, [pc, #224]	; 5baf7c <_ZN7MenuMgr8GetFlashEPKc+0x240>
  5bae98:	e79f3003 	ldr	r3, [pc, r3]
  5bae9c:	e15b0003 	cmp	fp, r3
  5baea0:	1a00002c 	bne	5baf58 <_ZN7MenuMgr8GetFlashEPKc+0x21c>
  5baea4:	e59a30a8 	ldr	r3, [sl, #168]
  5baea8:	e1550003 	cmp	r5, r3
  5baeac:	03a00000 	moveq	r0, #0	; 0x0
  5baeb0:	15950000 	ldrne	r0, [r5]
  5baeb4:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5baeb8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5baebc:	e0653009 	rsb	r3, r5, r9
  5baec0:	e1a03143 	asr	r3, r3, #2
  5baec4:	e3530002 	cmp	r3, #2	; 0x2
  5baec8:	028d400c 	addeq	r4, sp, #12	; 0xc
  5baecc:	0a000011 	beq	5baf18 <_ZN7MenuMgr8GetFlashEPKc+0x1dc>
  5baed0:	e3530003 	cmp	r3, #3	; 0x3
  5baed4:	0a000008 	beq	5baefc <_ZN7MenuMgr8GetFlashEPKc+0x1c0>
  5baed8:	e3530001 	cmp	r3, #1	; 0x1
  5baedc:	028d400c 	addeq	r4, sp, #12	; 0xc
  5baee0:	0a000012 	beq	5baf30 <_ZN7MenuMgr8GetFlashEPKc+0x1f4>
  5baee4:	e1a05009 	mov	r5, r9
  5baee8:	e59db010 	ldr	fp, [sp, #16]
  5baeec:	e24bb00c 	sub	fp, fp, #12	; 0xc
  5baef0:	eaffffe7 	b	5bae94 <_ZN7MenuMgr8GetFlashEPKc+0x158>
  5baef4:	e2855004 	add	r5, r5, #4	; 0x4
  5baef8:	eaffffe5 	b	5bae94 <_ZN7MenuMgr8GetFlashEPKc+0x158>
  5baefc:	e28d400c 	add	r4, sp, #12	; 0xc
  5baf00:	e5951000 	ldr	r1, [r5]
  5baf04:	e1a00004 	mov	r0, r4
  5baf08:	ebffff78 	bl	5bacf0 <_ZN7isFlashclEP9MenuFlash>
  5baf0c:	e3500000 	cmp	r0, #0	; 0x0
  5baf10:	02855004 	addeq	r5, r5, #4	; 0x4
  5baf14:	1afffff3 	bne	5baee8 <_ZN7MenuMgr8GetFlashEPKc+0x1ac>
  5baf18:	e5951000 	ldr	r1, [r5]
  5baf1c:	e1a00004 	mov	r0, r4
  5baf20:	ebffff72 	bl	5bacf0 <_ZN7isFlashclEP9MenuFlash>
  5baf24:	e3500000 	cmp	r0, #0	; 0x0
  5baf28:	02855004 	addeq	r5, r5, #4	; 0x4
  5baf2c:	1affffed 	bne	5baee8 <_ZN7MenuMgr8GetFlashEPKc+0x1ac>
  5baf30:	e1a00004 	mov	r0, r4
  5baf34:	e5951000 	ldr	r1, [r5]
  5baf38:	ebffff6c 	bl	5bacf0 <_ZN7isFlashclEP9MenuFlash>
  5baf3c:	e3500000 	cmp	r0, #0	; 0x0
  5baf40:	0affffe7 	beq	5baee4 <_ZN7MenuMgr8GetFlashEPKc+0x1a8>
  5baf44:	eaffffe7 	b	5baee8 <_ZN7MenuMgr8GetFlashEPKc+0x1ac>
  5baf48:	e2855008 	add	r5, r5, #8	; 0x8
  5baf4c:	eaffffd0 	b	5bae94 <_ZN7MenuMgr8GetFlashEPKc+0x158>
  5baf50:	e285500c 	add	r5, r5, #12	; 0xc
  5baf54:	eaffffce 	b	5bae94 <_ZN7MenuMgr8GetFlashEPKc+0x158>
  5baf58:	e28b0008 	add	r0, fp, #8	; 0x8
  5baf5c:	e3e01000 	mvn	r1, #0	; 0x0
  5baf60:	eb1b23de 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5baf64:	e3500000 	cmp	r0, #0	; 0x0
  5baf68:	caffffcd 	bgt	5baea4 <_ZN7MenuMgr8GetFlashEPKc+0x168>
  5baf6c:	e1a0000b 	mov	r0, fp
  5baf70:	e3a01000 	mov	r1, #0	; 0x0
  5baf74:	ebf74501 	bl	38c380 <_Z10CustomFreePvi>
  5baf78:	eaffffc9 	b	5baea4 <_ZN7MenuMgr8GetFlashEPKc+0x168>
  5baf7c:	008ce7c4 	.word	0x008ce7c4
