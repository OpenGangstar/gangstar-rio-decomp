/* _ZN13SlideSelector12processTouchEl
 * SlideSelector::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8256
 * Address: 0x0043a990  Size: 0x1f0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8256
 * Status: analysis listing
 */

0043a990 <_ZN13SlideSelector12processTouchEl>:
  43a990:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  43a994:	e24dd014 	sub	sp, sp, #20	; 0x14
  43a998:	e5903000 	ldr	r3, [r0]
  43a99c:	e1a04000 	mov	r4, r0
  43a9a0:	e1a05001 	mov	r5, r1
  43a9a4:	e1a0e00f 	mov	lr, pc
  43a9a8:	e593f018 	ldr	pc, [r3, #24]
  43a9ac:	e3500000 	cmp	r0, #0	; 0x0
  43a9b0:	1a000007 	bne	43a9d4 <_ZN13SlideSelector12processTouchEl+0x44>
  43a9b4:	e5943000 	ldr	r3, [r4]
  43a9b8:	e1a00004 	mov	r0, r4
  43a9bc:	e1a0e00f 	mov	lr, pc
  43a9c0:	e593f018 	ldr	pc, [r3, #24]
  43a9c4:	e3500000 	cmp	r0, #0	; 0x0
  43a9c8:	1a000047 	bne	43aaec <_ZN13SlideSelector12processTouchEl+0x15c>
  43a9cc:	e28dd014 	add	sp, sp, #20	; 0x14
  43a9d0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  43a9d4:	e5943000 	ldr	r3, [r4]
  43a9d8:	e1a00004 	mov	r0, r4
  43a9dc:	e1a0e00f 	mov	lr, pc
  43a9e0:	e593f020 	ldr	pc, [r3, #32]
  43a9e4:	e3500000 	cmp	r0, #0	; 0x0
  43a9e8:	1afffff1 	bne	43a9b4 <_ZN13SlideSelector12processTouchEl+0x24>
  43a9ec:	e5947024 	ldr	r7, [r4, #36]
  43a9f0:	e59f3184 	ldr	r3, [pc, #388]	; 43ab7c <_ZN13SlideSelector12processTouchEl+0x1ec>
  43a9f4:	e2177002 	ands	r7, r7, #2	; 0x2
  43a9f8:	e79f3003 	ldr	r3, [pc, r3]
  43a9fc:	e5936000 	ldr	r6, [r3]
  43aa00:	1a000042 	bne	43ab10 <_ZN13SlideSelector12processTouchEl+0x180>
  43aa04:	e5943068 	ldr	r3, [r4, #104]
  43aa08:	e1a01005 	mov	r1, r5
  43aa0c:	e5c47098 	strb	r7, [r4, #152]
  43aa10:	e1a00006 	mov	r0, r6
  43aa14:	e584306c 	str	r3, [r4, #108]
  43aa18:	e5963000 	ldr	r3, [r6]
  43aa1c:	e1a0e00f 	mov	lr, pc
  43aa20:	e593f03c 	ldr	pc, [r3, #60]
  43aa24:	edd47a18 	flds	s15, [r4, #96]
  43aa28:	edd46a16 	flds	s13, [r4, #88]
  43aa2c:	ee766aa7 	fadds	s13, s13, s15
  43aa30:	e594209c 	ldr	r2, [r4, #156]
  43aa34:	eef67a00 	fconsts	s15, #96
  43aa38:	ee667aa7 	fmuls	s15, s13, s15
  43aa3c:	e1d030f0 	ldrsh	r3, [r0]
  43aa40:	ee073a10 	fmsr	s14, r3
  43aa44:	eeb87ac7 	fsitos	s14, s14
  43aa48:	e1a05000 	mov	r5, r0
  43aa4c:	eeb47ae7 	fcmpes	s14, s15
  43aa50:	eef1fa10 	fmstat
  43aa54:	d3a03000 	movle	r3, #0	; 0x0
  43aa58:	c3a03001 	movgt	r3, #1	; 0x1
  43aa5c:	e3720001 	cmn	r2, #1	; 0x1
  43aa60:	e5c43099 	strb	r3, [r4, #153]
  43aa64:	0a000013 	beq	43aab8 <_ZN13SlideSelector12processTouchEl+0x128>
  43aa68:	e1a00004 	mov	r0, r4
  43aa6c:	e1a0100d 	mov	r1, sp
  43aa70:	eddf7a40 	flds	s15, [pc, #256]
  43aa74:	edcd7a03 	fsts	s15, [sp, #12]
  43aa78:	edcd7a00 	fsts	s15, [sp]
  43aa7c:	edcd7a01 	fsts	s15, [sp, #4]
  43aa80:	edcd7a02 	fsts	s15, [sp, #8]
  43aa84:	ebffde93 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  43aa88:	e1d550f0 	ldrsh	r5, [r5]
  43aa8c:	ee075a90 	fmsr	s15, r5
  43aa90:	eef87ae7 	fsitos	s15, s15
  43aa94:	ed9d7a00 	flds	s14, [sp]
  43aa98:	eef47ac7 	fcmpes	s15, s14
  43aa9c:	eef1fa10 	fmstat
  43aaa0:	da000004 	ble	43aab8 <_ZN13SlideSelector12processTouchEl+0x128>
  43aaa4:	ed9d7a02 	flds	s14, [sp, #8]
  43aaa8:	eef47ac7 	fcmpes	s15, s14
  43aaac:	eef1fa10 	fmstat
  43aab0:	53a07000 	movpl	r7, #0	; 0x0
  43aab4:	43a07001 	movmi	r7, #1	; 0x1
  43aab8:	e5943000 	ldr	r3, [r4]
  43aabc:	e1a00004 	mov	r0, r4
  43aac0:	e3a01000 	mov	r1, #0	; 0x0
  43aac4:	e3e02000 	mvn	r2, #0	; 0x0
  43aac8:	e5c4709a 	strb	r7, [r4, #154]
  43aacc:	e1a0e00f 	mov	lr, pc
  43aad0:	e593f058 	ldr	pc, [r3, #88]
  43aad4:	e5943000 	ldr	r3, [r4]
  43aad8:	e1a00004 	mov	r0, r4
  43aadc:	e1a0e00f 	mov	lr, pc
  43aae0:	e593f018 	ldr	pc, [r3, #24]
  43aae4:	e3500000 	cmp	r0, #0	; 0x0
  43aae8:	0affffb7 	beq	43a9cc <_ZN13SlideSelector12processTouchEl+0x3c>
  43aaec:	e5943000 	ldr	r3, [r4]
  43aaf0:	e1a00004 	mov	r0, r4
  43aaf4:	e1a0e00f 	mov	lr, pc
  43aaf8:	e593f020 	ldr	pc, [r3, #32]
  43aafc:	e3500000 	cmp	r0, #0	; 0x0
  43ab00:	05943024 	ldreq	r3, [r4, #36]
  43ab04:	03833002 	orreq	r3, r3, #2	; 0x2
  43ab08:	05843024 	streq	r3, [r4, #36]
  43ab0c:	eaffffae 	b	43a9cc <_ZN13SlideSelector12processTouchEl+0x3c>
  43ab10:	e3e02000 	mvn	r2, #0	; 0x0
  43ab14:	e1a00004 	mov	r0, r4
  43ab18:	e3a01001 	mov	r1, #1	; 0x1
  43ab1c:	e5943000 	ldr	r3, [r4]
  43ab20:	e1a0e00f 	mov	lr, pc
  43ab24:	e593f058 	ldr	pc, [r3, #88]
  43ab28:	e1a01005 	mov	r1, r5
  43ab2c:	e5963000 	ldr	r3, [r6]
  43ab30:	e1a00006 	mov	r0, r6
  43ab34:	e1a0e00f 	mov	lr, pc
  43ab38:	e593f03c 	ldr	pc, [r3, #60]
  43ab3c:	e5963000 	ldr	r3, [r6]
  43ab40:	e1a01005 	mov	r1, r5
  43ab44:	e1a07000 	mov	r7, r0
  43ab48:	e1a00006 	mov	r0, r6
  43ab4c:	e1a0e00f 	mov	lr, pc
  43ab50:	e593f044 	ldr	pc, [r3, #68]
  43ab54:	ed946b22 	vldr	d6, [r4, #136]
  43ab58:	e1d730f0 	ldrsh	r3, [r7]
  43ab5c:	e1d020f0 	ldrsh	r2, [r0]
  43ab60:	e0622003 	rsb	r2, r2, r3
  43ab64:	ee072a10 	fmsr	s14, r2
  43ab68:	eeb87bc7 	fsitod	d7, s14
  43ab6c:	ee377b06 	faddd	d7, d7, d6
  43ab70:	ed847b1e 	vstr	d7, [r4, #120]
  43ab74:	eaffff8e 	b	43a9b4 <_ZN13SlideSelector12processTouchEl+0x24>
  43ab78:	00000000 	.word	0x00000000
  43ab7c:	00a4b100 	.word	0x00a4b100
