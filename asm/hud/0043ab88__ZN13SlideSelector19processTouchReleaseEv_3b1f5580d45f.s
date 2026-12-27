/* _ZN13SlideSelector19processTouchReleaseEv
 * SlideSelector::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20788
 * Address: 0x0043ab88  Size: 0x260
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20788
 * Status: analysis listing
 */

0043ab88 <_ZN13SlideSelector19processTouchReleaseEv>:
  43ab88:	e92d4070 	push	{r4, r5, r6, lr}
  43ab8c:	e5903000 	ldr	r3, [r0]
  43ab90:	e1a04000 	mov	r4, r0
  43ab94:	e1a0e00f 	mov	lr, pc
  43ab98:	e593f018 	ldr	pc, [r3, #24]
  43ab9c:	e3500000 	cmp	r0, #0	; 0x0
  43aba0:	1a000012 	bne	43abf0 <_ZN13SlideSelector19processTouchReleaseEv+0x68>
  43aba4:	e5943000 	ldr	r3, [r4]
  43aba8:	e1a00004 	mov	r0, r4
  43abac:	e1a0e00f 	mov	lr, pc
  43abb0:	e593f018 	ldr	pc, [r3, #24]
  43abb4:	e3500000 	cmp	r0, #0	; 0x0
  43abb8:	08bd8070 	popeq	{r4, r5, r6, pc}
  43abbc:	e5943000 	ldr	r3, [r4]
  43abc0:	e1a00004 	mov	r0, r4
  43abc4:	e1a0e00f 	mov	lr, pc
  43abc8:	e593f020 	ldr	pc, [r3, #32]
  43abcc:	e3500000 	cmp	r0, #0	; 0x0
  43abd0:	18bd8070 	popne	{r4, r5, r6, pc}
  43abd4:	e5943024 	ldr	r3, [r4, #36]
  43abd8:	e3a020ff 	mov	r2, #255	; 0xff
  43abdc:	e5840040 	str	r0, [r4, #64]
  43abe0:	e3c33002 	bic	r3, r3, #2	; 0x2
  43abe4:	e5842054 	str	r2, [r4, #84]
  43abe8:	e5843024 	str	r3, [r4, #36]
  43abec:	e8bd8070 	pop	{r4, r5, r6, pc}
  43abf0:	e5943000 	ldr	r3, [r4]
  43abf4:	e1a00004 	mov	r0, r4
  43abf8:	e1a0e00f 	mov	lr, pc
  43abfc:	e593f020 	ldr	pc, [r3, #32]
  43ac00:	e2505000 	subs	r5, r0, #0	; 0x0
  43ac04:	1affffe6 	bne	43aba4 <_ZN13SlideSelector19processTouchReleaseEv+0x1c>
  43ac08:	e5943024 	ldr	r3, [r4, #36]
  43ac0c:	e3130002 	tst	r3, #2	; 0x2
  43ac10:	0affffe3 	beq	43aba4 <_ZN13SlideSelector19processTouchReleaseEv+0x1c>
  43ac14:	e594106c 	ldr	r1, [r4, #108]
  43ac18:	e5943068 	ldr	r3, [r4, #104]
  43ac1c:	e1510003 	cmp	r1, r3
  43ac20:	0a000014 	beq	43ac78 <_ZN13SlideSelector19processTouchReleaseEv+0xf0>
  43ac24:	e1a02005 	mov	r2, r5
  43ac28:	e5943000 	ldr	r3, [r4]
  43ac2c:	e1a00004 	mov	r0, r4
  43ac30:	e3a01002 	mov	r1, #2	; 0x2
  43ac34:	e1a0e00f 	mov	lr, pc
  43ac38:	e593f058 	ldr	pc, [r3, #88]
  43ac3c:	e3a05001 	mov	r5, #1	; 0x1
  43ac40:	e594306c 	ldr	r3, [r4, #108]
  43ac44:	e5942068 	ldr	r2, [r4, #104]
  43ac48:	e1530002 	cmp	r3, r2
  43ac4c:	0a000060 	beq	43add4 <_ZN13SlideSelector19processTouchReleaseEv+0x24c>
  43ac50:	ed946b1e 	vldr	d6, [r4, #120]
  43ac54:	ed947b28 	vldr	d7, [r4, #160]
  43ac58:	e5942070 	ldr	r2, [r4, #112]
  43ac5c:	eeb16b46 	fnegd	d6, d6
  43ac60:	e1520003 	cmp	r2, r3
  43ac64:	13a03001 	movne	r3, #1	; 0x1
  43ac68:	15c43098 	strbne	r3, [r4, #152]
  43ac6c:	ee867b07 	fdivd	d7, d6, d7
  43ac70:	ed847b2a 	vstr	d7, [r4, #168]
  43ac74:	eaffffca 	b	43aba4 <_ZN13SlideSelector19processTouchReleaseEv+0x1c>
  43ac78:	ed946b1e 	vldr	d6, [r4, #120]
  43ac7c:	ed947b22 	vldr	d7, [r4, #136]
  43ac80:	ee367b47 	fsubd	d7, d6, d7
  43ac84:	eeb57b40 	fcmpzd	d7
  43ac88:	eef1fa10 	fmstat
  43ac8c:	0a000007 	beq	43acb0 <_ZN13SlideSelector19processTouchReleaseEv+0x128>
  43ac90:	e5943000 	ldr	r3, [r4]
  43ac94:	e1a00004 	mov	r0, r4
  43ac98:	e3a01002 	mov	r1, #2	; 0x2
  43ac9c:	e3e02000 	mvn	r2, #0	; 0x0
  43aca0:	e1a0e00f 	mov	lr, pc
  43aca4:	e593f058 	ldr	pc, [r3, #88]
  43aca8:	e594306c 	ldr	r3, [r4, #108]
  43acac:	eaffffe7 	b	43ac50 <_ZN13SlideSelector19processTouchReleaseEv+0xc8>
  43acb0:	e5d4309a 	ldrb	r3, [r4, #154]
  43acb4:	ed9f7b49 	vldr	d7, [pc, #292]	; 43ade0 <_ZN13SlideSelector19processTouchReleaseEv+0x258>
  43acb8:	e3530000 	cmp	r3, #0	; 0x0
  43acbc:	e5841070 	str	r1, [r4, #112]
  43acc0:	ed847b20 	vstr	d7, [r4, #128]
  43acc4:	1a00003b 	bne	43adb8 <_ZN13SlideSelector19processTouchReleaseEv+0x230>
  43acc8:	e5d43099 	ldrb	r3, [r4, #153]
  43accc:	e3530000 	cmp	r3, #0	; 0x0
  43acd0:	0a00001b 	beq	43ad44 <_ZN13SlideSelector19processTouchReleaseEv+0x1bc>
  43acd4:	e5943000 	ldr	r3, [r4]
  43acd8:	e1a00004 	mov	r0, r4
  43acdc:	e1a0e00f 	mov	lr, pc
  43ace0:	e593f050 	ldr	pc, [r3, #80]
  43ace4:	e1a01000 	mov	r1, r0
  43ace8:	e584006c 	str	r0, [r4, #108]
  43acec:	e1a00004 	mov	r0, r4
  43acf0:	eb0000d6 	bl	43b050 <_ZN13SlideSelector14getModuleWidthEi>
  43acf4:	e5941070 	ldr	r1, [r4, #112]
  43acf8:	e6ff5070 	uxth	r5, r0
  43acfc:	e1a00004 	mov	r0, r4
  43ad00:	eb0000d2 	bl	43b050 <_ZN13SlideSelector14getModuleWidthEi>
  43ad04:	e3a02001 	mov	r2, #1	; 0x1
  43ad08:	e6bfc075 	sxth	ip, r5
  43ad0c:	e5943000 	ldr	r3, [r4]
  43ad10:	e3a01002 	mov	r1, #2	; 0x2
  43ad14:	e3a05001 	mov	r5, #1	; 0x1
  43ad18:	e6bcc070 	sxtah	ip, ip, r0
  43ad1c:	e1a00004 	mov	r0, r4
  43ad20:	e08ccfac 	add	ip, ip, ip, lsr #31
  43ad24:	e1a0c25c 	asr	ip, ip, r2
  43ad28:	ee06ca90 	fmsr	s13, ip
  43ad2c:	eeb87be6 	fsitod	d7, s13
  43ad30:	e584c090 	str	ip, [r4, #144]
  43ad34:	ed847b1e 	vstr	d7, [r4, #120]
  43ad38:	e1a0e00f 	mov	lr, pc
  43ad3c:	e593f058 	ldr	pc, [r3, #88]
  43ad40:	eaffffbe 	b	43ac40 <_ZN13SlideSelector19processTouchReleaseEv+0xb8>
  43ad44:	e5943000 	ldr	r3, [r4]
  43ad48:	e1a00004 	mov	r0, r4
  43ad4c:	e1a0e00f 	mov	lr, pc
  43ad50:	e593f054 	ldr	pc, [r3, #84]
  43ad54:	e1a01000 	mov	r1, r0
  43ad58:	e584006c 	str	r0, [r4, #108]
  43ad5c:	e1a00004 	mov	r0, r4
  43ad60:	eb0000ba 	bl	43b050 <_ZN13SlideSelector14getModuleWidthEi>
  43ad64:	e5941070 	ldr	r1, [r4, #112]
  43ad68:	e6ff5070 	uxth	r5, r0
  43ad6c:	e1a00004 	mov	r0, r4
  43ad70:	eb0000b6 	bl	43b050 <_ZN13SlideSelector14getModuleWidthEi>
  43ad74:	e3a01002 	mov	r1, #2	; 0x2
  43ad78:	e6bfc075 	sxth	ip, r5
  43ad7c:	e5943000 	ldr	r3, [r4]
  43ad80:	e1a02001 	mov	r2, r1
  43ad84:	e3a05001 	mov	r5, #1	; 0x1
  43ad88:	e6bcc070 	sxtah	ip, ip, r0
  43ad8c:	e1a00004 	mov	r0, r4
  43ad90:	e08ccfac 	add	ip, ip, ip, lsr #31
  43ad94:	e1a0c0cc 	asr	ip, ip, #1
  43ad98:	e584c090 	str	ip, [r4, #144]
  43ad9c:	e26cc000 	rsb	ip, ip, #0	; 0x0
  43ada0:	ee07ca10 	fmsr	s14, ip
  43ada4:	eeb87bc7 	fsitod	d7, s14
  43ada8:	ed847b1e 	vstr	d7, [r4, #120]
  43adac:	e1a0e00f 	mov	lr, pc
  43adb0:	e593f058 	ldr	pc, [r3, #88]
  43adb4:	eaffffa1 	b	43ac40 <_ZN13SlideSelector19processTouchReleaseEv+0xb8>
  43adb8:	e5943000 	ldr	r3, [r4]
  43adbc:	e1a00004 	mov	r0, r4
  43adc0:	e3a01002 	mov	r1, #2	; 0x2
  43adc4:	e3a02003 	mov	r2, #3	; 0x3
  43adc8:	e1a0e00f 	mov	lr, pc
  43adcc:	e593f058 	ldr	pc, [r3, #88]
  43add0:	eaffff9a 	b	43ac40 <_ZN13SlideSelector19processTouchReleaseEv+0xb8>
  43add4:	e3550000 	cmp	r5, #0	; 0x0
  43add8:	1affff9c 	bne	43ac50 <_ZN13SlideSelector19processTouchReleaseEv+0xc8>
  43addc:	eaffffab 	b	43ac90 <_ZN13SlideSelector19processTouchReleaseEv+0x108>
  43ade0:	00000000 	.word	0x00000000
  43ade4:	00000000 	.word	0x00000000
