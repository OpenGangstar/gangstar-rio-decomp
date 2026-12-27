/* _ZN13SlideSelector6updateEd
 * SlideSelector::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5281
 * Address: 0x0043ae10  Size: 0x15c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5281
 * Status: analysis listing
 */

0043ae10 <_ZN13SlideSelector6updateEd>:
  43ae10:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43ae14:	e1a04000 	mov	r4, r0
  43ae18:	e1a07003 	mov	r7, r3
  43ae1c:	e590106c 	ldr	r1, [r0, #108]
  43ae20:	e5903000 	ldr	r3, [r0]
  43ae24:	e1a06002 	mov	r6, r2
  43ae28:	e1a0e00f 	mov	lr, pc
  43ae2c:	e593f050 	ldr	pc, [r3, #80]
  43ae30:	e5d43098 	ldrb	r3, [r4, #152]
  43ae34:	e3530000 	cmp	r3, #0	; 0x0
  43ae38:	1a000037 	bne	43af1c <_ZN13SlideSelector6updateEd+0x10c>
  43ae3c:	e594106c 	ldr	r1, [r4, #108]
  43ae40:	e1500001 	cmp	r0, r1
  43ae44:	0a000039 	beq	43af30 <_ZN13SlideSelector6updateEd+0x120>
  43ae48:	ed947b1e 	vldr	d7, [r4, #120]
  43ae4c:	eeb57b40 	fcmpzd	d7
  43ae50:	eef1fa10 	fmstat
  43ae54:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  43ae58:	eeb57bc0 	fcmpezd	d7
  43ae5c:	eef1fa10 	fmstat
  43ae60:	ca000035 	bgt	43af3c <_ZN13SlideSelector6updateEd+0x12c>
  43ae64:	eeb77b00 	fconstd	d7, #112
  43ae68:	e5840070 	str	r0, [r4, #112]
  43ae6c:	ed847b20 	vstr	d7, [r4, #128]
  43ae70:	e1a00004 	mov	r0, r4
  43ae74:	eb000075 	bl	43b050 <_ZN13SlideSelector14getModuleWidthEi>
  43ae78:	e5941070 	ldr	r1, [r4, #112]
  43ae7c:	e6ff5070 	uxth	r5, r0
  43ae80:	e1a00004 	mov	r0, r4
  43ae84:	eb000071 	bl	43b050 <_ZN13SlideSelector14getModuleWidthEi>
  43ae88:	ed947b20 	vldr	d7, [r4, #128]
  43ae8c:	e6bf5075 	sxth	r5, r5
  43ae90:	ed946b1e 	vldr	d6, [r4, #120]
  43ae94:	eeb75bc6 	fcvtsd	s10, d6
  43ae98:	e6b55070 	sxtah	r5, r5, r0
  43ae9c:	e0855fa5 	add	r5, r5, r5, lsr #31
  43aea0:	e1a050c5 	asr	r5, r5, #1
  43aea4:	ee055a90 	fmsr	s11, r5
  43aea8:	eeb84be5 	fsitod	d4, s11
  43aeac:	e5845090 	str	r5, [r4, #144]
  43aeb0:	ee247b07 	fmuld	d7, d4, d7
  43aeb4:	eef75bc7 	fcvtsd	s11, d7
  43aeb8:	ed847b20 	vstr	d7, [r4, #128]
  43aebc:	eef15a65 	fnegs	s11, s11
  43aec0:	eec55a25 	fdivs	s11, s10, s11
  43aec4:	eeb65a00 	fconsts	s10, #96
  43aec8:	eef45ac5 	fcmpes	s11, s10
  43aecc:	eef1fa10 	fmstat
  43aed0:	ba00000a 	blt	43af00 <_ZN13SlideSelector6updateEd+0xf0>
  43aed4:	ed944b22 	vldr	d4, [r4, #136]
  43aed8:	ee366b07 	faddd	d6, d6, d7
  43aedc:	e594206c 	ldr	r2, [r4, #108]
  43aee0:	e5943070 	ldr	r3, [r4, #112]
  43aee4:	e5842070 	str	r2, [r4, #112]
  43aee8:	e584306c 	str	r3, [r4, #108]
  43aeec:	ee344b07 	faddd	d4, d4, d7
  43aef0:	ed846b1e 	vstr	d6, [r4, #120]
  43aef4:	eeb17b47 	fnegd	d7, d7
  43aef8:	ed844b22 	vstr	d4, [r4, #136]
  43aefc:	ed847b20 	vstr	d7, [r4, #128]
  43af00:	ed9f5a18 	flds	s10, [pc, #96]
  43af04:	ee655a85 	fmuls	s11, s11, s10
  43af08:	ee376b06 	faddd	d6, d7, d6
  43af0c:	eefd7ae5 	ftosizs	s15, s11
  43af10:	ed846b20 	vstr	d6, [r4, #128]
  43af14:	edc47a25 	fsts	s15, [r4, #148]
  43af18:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43af1c:	e1a00004 	mov	r0, r4
  43af20:	e1a02006 	mov	r2, r6
  43af24:	e1a03007 	mov	r3, r7
  43af28:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  43af2c:	ea00000f 	b	43af70 <_ZN13SlideSelector20processSnapAnimationEd>
  43af30:	ed9f7b0a 	vldr	d7, [pc, #40]	; 43af60 <_ZN13SlideSelector6updateEd+0x150>
  43af34:	ed847b1e 	vstr	d7, [r4, #120]
  43af38:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43af3c:	eebf7b00 	fconstd	d7, #240
  43af40:	e5943000 	ldr	r3, [r4]
  43af44:	e1a00004 	mov	r0, r4
  43af48:	ed847b20 	vstr	d7, [r4, #128]
  43af4c:	e1a0e00f 	mov	lr, pc
  43af50:	e593f054 	ldr	pc, [r3, #84]
  43af54:	e594106c 	ldr	r1, [r4, #108]
  43af58:	e5840070 	str	r0, [r4, #112]
  43af5c:	eaffffc3 	b	43ae70 <_ZN13SlideSelector6updateEd+0x60>
  43af60:	00000000 	.word	0x00000000
  43af64:	00000000 	.word	0x00000000
  43af68:	437f0000 	.word	0x437f0000
