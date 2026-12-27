/* _ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv
 * InGameTextLayout::setXtraMissionCompleteSurvival()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27216
 * Address: 0x005bcbac  Size: 0x394
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27216
 * Status: analysis listing
 */

005bcbac <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv>:
  5bcbac:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5bcbb0:	e59f5364 	ldr	r5, [pc, #868]	; 5bcf1c <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x370>
  5bcbb4:	e59f2364 	ldr	r2, [pc, #868]	; 5bcf20 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x374>
  5bcbb8:	e24dd0a4 	sub	sp, sp, #164	; 0xa4
  5bcbbc:	e08f5005 	add	r5, pc, r5
  5bcbc0:	e1a0a000 	mov	sl, r0
  5bcbc4:	e7953002 	ldr	r3, [r5, r2]
  5bcbc8:	e58d2004 	str	r2, [sp, #4]
  5bcbcc:	e5901014 	ldr	r1, [r0, #20]
  5bcbd0:	e5933000 	ldr	r3, [r3]
  5bcbd4:	e3710001 	cmn	r1, #1	; 0x1
  5bcbd8:	e58d309c 	str	r3, [sp, #156]
  5bcbdc:	0a00008e 	beq	5bce1c <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x270>
  5bcbe0:	e59f233c 	ldr	r2, [pc, #828]	; 5bcf24 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x378>
  5bcbe4:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bcbe8:	e3403001 	movt	r3, #1	; 0x1
  5bcbec:	e7952002 	ldr	r2, [r5, r2]
  5bcbf0:	e5922000 	ldr	r2, [r2]
  5bcbf4:	e7920003 	ldr	r0, [r2, r3]
  5bcbf8:	ebfd9e52 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bcbfc:	e28d2074 	add	r2, sp, #116	; 0x74
  5bcc00:	e1a01000 	mov	r1, r0
  5bcc04:	e28d0064 	add	r0, sp, #100	; 0x64
  5bcc08:	ebf8e10e 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bcc0c:	e59a1018 	ldr	r1, [sl, #24]
  5bcc10:	e3710001 	cmn	r1, #1	; 0x1
  5bcc14:	0a000088 	beq	5bce3c <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x290>
  5bcc18:	e59f2304 	ldr	r2, [pc, #772]	; 5bcf24 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x378>
  5bcc1c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bcc20:	e3403001 	movt	r3, #1	; 0x1
  5bcc24:	e7952002 	ldr	r2, [r5, r2]
  5bcc28:	e5922000 	ldr	r2, [r2]
  5bcc2c:	e7920003 	ldr	r0, [r2, r3]
  5bcc30:	ebfd9e44 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bcc34:	e28d2070 	add	r2, sp, #112	; 0x70
  5bcc38:	e1a01000 	mov	r1, r0
  5bcc3c:	e28d0060 	add	r0, sp, #96	; 0x60
  5bcc40:	ebf8e100 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bcc44:	e59a101c 	ldr	r1, [sl, #28]
  5bcc48:	e3710001 	cmn	r1, #1	; 0x1
  5bcc4c:	0a000082 	beq	5bce5c <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x2b0>
  5bcc50:	e59f22cc 	ldr	r2, [pc, #716]	; 5bcf24 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x378>
  5bcc54:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bcc58:	e3403001 	movt	r3, #1	; 0x1
  5bcc5c:	e7952002 	ldr	r2, [r5, r2]
  5bcc60:	e5922000 	ldr	r2, [r2]
  5bcc64:	e7920003 	ldr	r0, [r2, r3]
  5bcc68:	ebfd9e36 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bcc6c:	e28d206c 	add	r2, sp, #108	; 0x6c
  5bcc70:	e1a01000 	mov	r1, r0
  5bcc74:	e28d005c 	add	r0, sp, #92	; 0x5c
  5bcc78:	ebf8e0f2 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bcc7c:	e59a1020 	ldr	r1, [sl, #32]
  5bcc80:	e3710001 	cmn	r1, #1	; 0x1
  5bcc84:	0a00007c 	beq	5bce7c <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x2d0>
  5bcc88:	e59f2294 	ldr	r2, [pc, #660]	; 5bcf24 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x378>
  5bcc8c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bcc90:	e3403001 	movt	r3, #1	; 0x1
  5bcc94:	e7952002 	ldr	r2, [r5, r2]
  5bcc98:	e5922000 	ldr	r2, [r2]
  5bcc9c:	e7920003 	ldr	r0, [r2, r3]
  5bcca0:	ebfd9e28 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bcca4:	e1a01000 	mov	r1, r0
  5bcca8:	e28d6008 	add	r6, sp, #8	; 0x8
  5bccac:	e28d2068 	add	r2, sp, #104	; 0x68
  5bccb0:	e28d0058 	add	r0, sp, #88	; 0x58
  5bccb4:	e3a04000 	mov	r4, #0	; 0x0
  5bccb8:	ebf8e0e2 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bccbc:	e1a00006 	mov	r0, r6
  5bccc0:	e59d1064 	ldr	r1, [sp, #100]
  5bccc4:	e2869018 	add	r9, r6, #24	; 0x18
  5bccc8:	e5cd4008 	strb	r4, [sp, #8]
  5bcccc:	e2868030 	add	r8, r6, #48	; 0x30
  5bccd0:	e5cd4009 	strb	r4, [sp, #9]
  5bccd4:	eb117174 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bccd8:	e286c00c 	add	ip, r6, #12	; 0xc
  5bccdc:	e59d1060 	ldr	r1, [sp, #96]
  5bcce0:	e1a0000c 	mov	r0, ip
  5bcce4:	e58dc000 	str	ip, [sp]
  5bcce8:	e5cd4014 	strb	r4, [sp, #20]
  5bccec:	e3a0b002 	mov	fp, #2	; 0x2
  5bccf0:	e5cd4015 	strb	r4, [sp, #21]
  5bccf4:	eb11716c 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bccf8:	e59d105c 	ldr	r1, [sp, #92]
  5bccfc:	e1a00009 	mov	r0, r9
  5bcd00:	e5cd4020 	strb	r4, [sp, #32]
  5bcd04:	e28d7078 	add	r7, sp, #120	; 0x78
  5bcd08:	e5cd4021 	strb	r4, [sp, #33]
  5bcd0c:	eb117166 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bcd10:	ed9a7a09 	flds	s14, [sl, #36]
  5bcd14:	eeb87bc7 	fsitod	d7, s14
  5bcd18:	e1a00008 	mov	r0, r8
  5bcd1c:	e59d1058 	ldr	r1, [sp, #88]
  5bcd20:	e5cd402d 	strb	r4, [sp, #45]
  5bcd24:	e5cdb02c 	strb	fp, [sp, #44]
  5bcd28:	e5cd4038 	strb	r4, [sp, #56]
  5bcd2c:	e5cd4039 	strb	r4, [sp, #57]
  5bcd30:	ed8d7b0c 	vstr	d7, [sp, #48]
  5bcd34:	ed8d7b14 	vstr	d7, [sp, #80]
  5bcd38:	eb11715b 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bcd3c:	ed9a7a0a 	flds	s14, [sl, #40]
  5bcd40:	eeb87bc7 	fsitod	d7, s14
  5bcd44:	e59a1004 	ldr	r1, [sl, #4]
  5bcd48:	e1a00007 	mov	r0, r7
  5bcd4c:	e5cdb044 	strb	fp, [sp, #68]
  5bcd50:	e5cd4045 	strb	r4, [sp, #69]
  5bcd54:	ed8d7b12 	vstr	d7, [sp, #72]
  5bcd58:	ed8d7b14 	vstr	d7, [sp, #80]
  5bcd5c:	eb1185a9 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bcd60:	e59f11c0 	ldr	r1, [pc, #448]	; 5bcf28 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x37c>
  5bcd64:	e1a02006 	mov	r2, r6
  5bcd68:	e3a03006 	mov	r3, #6	; 0x6
  5bcd6c:	e1a00007 	mov	r0, r7
  5bcd70:	e08f1001 	add	r1, pc, r1
  5bcd74:	eb0f776c 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bcd78:	e1a00007 	mov	r0, r7
  5bcd7c:	eb0f7319 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bcd80:	e286003c 	add	r0, r6, #60	; 0x3c
  5bcd84:	eb116ecf 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bcd88:	e1a00008 	mov	r0, r8
  5bcd8c:	eb116ecd 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bcd90:	e2860024 	add	r0, r6, #36	; 0x24
  5bcd94:	eb116ecb 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bcd98:	e1a00009 	mov	r0, r9
  5bcd9c:	eb116ec9 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bcda0:	e59dc000 	ldr	ip, [sp]
  5bcda4:	e1a0000c 	mov	r0, ip
  5bcda8:	eb116ec6 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bcdac:	e1a00006 	mov	r0, r6
  5bcdb0:	eb116ec4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bcdb4:	e59f3170 	ldr	r3, [pc, #368]	; 5bcf2c <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x380>
  5bcdb8:	e59d7058 	ldr	r7, [sp, #88]
  5bcdbc:	e7956003 	ldr	r6, [r5, r3]
  5bcdc0:	e247700c 	sub	r7, r7, #12	; 0xc
  5bcdc4:	e1570006 	cmp	r7, r6
  5bcdc8:	1a00002e 	bne	5bce88 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x2dc>
  5bcdcc:	e59d405c 	ldr	r4, [sp, #92]
  5bcdd0:	e244400c 	sub	r4, r4, #12	; 0xc
  5bcdd4:	e1540006 	cmp	r4, r6
  5bcdd8:	1a000046 	bne	5bcef8 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x34c>
  5bcddc:	e59d4060 	ldr	r4, [sp, #96]
  5bcde0:	e244400c 	sub	r4, r4, #12	; 0xc
  5bcde4:	e1540006 	cmp	r4, r6
  5bcde8:	1a000039 	bne	5bced4 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x328>
  5bcdec:	e59d4064 	ldr	r4, [sp, #100]
  5bcdf0:	e244400c 	sub	r4, r4, #12	; 0xc
  5bcdf4:	e1540006 	cmp	r4, r6
  5bcdf8:	1a00002c 	bne	5bceb0 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x304>
  5bcdfc:	e59d2004 	ldr	r2, [sp, #4]
  5bce00:	e7953002 	ldr	r3, [r5, r2]
  5bce04:	e59d209c 	ldr	r2, [sp, #156]
  5bce08:	e5933000 	ldr	r3, [r3]
  5bce0c:	e1520003 	cmp	r2, r3
  5bce10:	1a000025 	bne	5bceac <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x300>
  5bce14:	e28dd0a4 	add	sp, sp, #164	; 0xa4
  5bce18:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5bce1c:	e59f110c 	ldr	r1, [pc, #268]	; 5bcf30 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x384>
  5bce20:	e28d0064 	add	r0, sp, #100	; 0x64
  5bce24:	e28d2074 	add	r2, sp, #116	; 0x74
  5bce28:	e08f1001 	add	r1, pc, r1
  5bce2c:	ebf8e085 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bce30:	e59a1018 	ldr	r1, [sl, #24]
  5bce34:	e3710001 	cmn	r1, #1	; 0x1
  5bce38:	1affff76 	bne	5bcc18 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x6c>
  5bce3c:	e59f10f0 	ldr	r1, [pc, #240]	; 5bcf34 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x388>
  5bce40:	e28d0060 	add	r0, sp, #96	; 0x60
  5bce44:	e28d2070 	add	r2, sp, #112	; 0x70
  5bce48:	e08f1001 	add	r1, pc, r1
  5bce4c:	ebf8e07d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bce50:	e59a101c 	ldr	r1, [sl, #28]
  5bce54:	e3710001 	cmn	r1, #1	; 0x1
  5bce58:	1affff7c 	bne	5bcc50 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0xa4>
  5bce5c:	e59f10d4 	ldr	r1, [pc, #212]	; 5bcf38 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x38c>
  5bce60:	e28d005c 	add	r0, sp, #92	; 0x5c
  5bce64:	e28d206c 	add	r2, sp, #108	; 0x6c
  5bce68:	e08f1001 	add	r1, pc, r1
  5bce6c:	ebf8e075 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bce70:	e59a1020 	ldr	r1, [sl, #32]
  5bce74:	e3710001 	cmn	r1, #1	; 0x1
  5bce78:	1affff82 	bne	5bcc88 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0xdc>
  5bce7c:	e59f10b8 	ldr	r1, [pc, #184]	; 5bcf3c <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x390>
  5bce80:	e08f1001 	add	r1, pc, r1
  5bce84:	eaffff87 	b	5bcca8 <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0xfc>
  5bce88:	e2870008 	add	r0, r7, #8	; 0x8
  5bce8c:	e3e01000 	mvn	r1, #0	; 0x0
  5bce90:	eb1b1c12 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bce94:	e1500004 	cmp	r0, r4
  5bce98:	caffffcb 	bgt	5bcdcc <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x220>
  5bce9c:	e1a00007 	mov	r0, r7
  5bcea0:	e1a01004 	mov	r1, r4
  5bcea4:	ebf73d35 	bl	38c380 <_Z10CustomFreePvi>
  5bcea8:	eaffffc7 	b	5bcdcc <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x220>
  5bceac:	ebf6cede 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bceb0:	e2840008 	add	r0, r4, #8	; 0x8
  5bceb4:	e3e01000 	mvn	r1, #0	; 0x0
  5bceb8:	eb1b1c08 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bcebc:	e3500000 	cmp	r0, #0	; 0x0
  5bcec0:	caffffcd 	bgt	5bcdfc <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x250>
  5bcec4:	e1a00004 	mov	r0, r4
  5bcec8:	e3a01000 	mov	r1, #0	; 0x0
  5bcecc:	ebf73d2b 	bl	38c380 <_Z10CustomFreePvi>
  5bced0:	eaffffc9 	b	5bcdfc <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x250>
  5bced4:	e2840008 	add	r0, r4, #8	; 0x8
  5bced8:	e3e01000 	mvn	r1, #0	; 0x0
  5bcedc:	eb1b1bff 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bcee0:	e3500000 	cmp	r0, #0	; 0x0
  5bcee4:	caffffc0 	bgt	5bcdec <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x240>
  5bcee8:	e1a00004 	mov	r0, r4
  5bceec:	e3a01000 	mov	r1, #0	; 0x0
  5bcef0:	ebf73d22 	bl	38c380 <_Z10CustomFreePvi>
  5bcef4:	eaffffbc 	b	5bcdec <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x240>
  5bcef8:	e2840008 	add	r0, r4, #8	; 0x8
  5bcefc:	e3e01000 	mvn	r1, #0	; 0x0
  5bcf00:	eb1b1bf6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bcf04:	e3500000 	cmp	r0, #0	; 0x0
  5bcf08:	caffffb3 	bgt	5bcddc <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x230>
  5bcf0c:	e1a00004 	mov	r0, r4
  5bcf10:	e3a01000 	mov	r1, #0	; 0x0
  5bcf14:	ebf73d19 	bl	38c380 <_Z10CustomFreePvi>
  5bcf18:	eaffffaf 	b	5bcddc <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv+0x230>
  5bcf1c:	008c88e8 	.word	0x008c88e8
  5bcf20:	00004038 	.word	0x00004038
  5bcf24:	000047e0 	.word	0x000047e0
  5bcf28:	00794bec 	.word	0x00794bec
  5bcf2c:	000041b8 	.word	0x000041b8
  5bcf30:	007b76bc 	.word	0x007b76bc
  5bcf34:	007b769c 	.word	0x007b769c
  5bcf38:	007b767c 	.word	0x007b767c
  5bcf3c:	007b7664 	.word	0x007b7664
