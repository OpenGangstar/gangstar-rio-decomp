/* _ZN8ThrowBar6updateEd
 * ThrowBar::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4062
 * Address: 0x0043bd88  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4062
 * Status: analysis listing
 */

0043bd88 <_ZN8ThrowBar6updateEd>:
  43bd88:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  43bd8c:	e59f41b0 	ldr	r4, [pc, #432]	; 43bf44 <_ZN8ThrowBar6updateEd+0x1bc>
  43bd90:	e1a0b003 	mov	fp, r3
  43bd94:	e59f31ac 	ldr	r3, [pc, #428]	; 43bf48 <_ZN8ThrowBar6updateEd+0x1c0>
  43bd98:	e08f4004 	add	r4, pc, r4
  43bd9c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43bda0:	e1a05000 	mov	r5, r0
  43bda4:	e1a0a002 	mov	sl, r2
  43bda8:	e7949003 	ldr	r9, [r4, r3]
  43bdac:	e59f3198 	ldr	r3, [pc, #408]	; 43bf4c <_ZN8ThrowBar6updateEd+0x1c4>
  43bdb0:	e7947003 	ldr	r7, [r4, r3]
  43bdb4:	e5993000 	ldr	r3, [r9]
  43bdb8:	e3130001 	tst	r3, #1	; 0x1
  43bdbc:	e5976000 	ldr	r6, [r7]
  43bdc0:	0a00002c 	beq	43be78 <_ZN8ThrowBar6updateEd+0xf0>
  43bdc4:	e59f8184 	ldr	r8, [pc, #388]	; 43bf50 <_ZN8ThrowBar6updateEd+0x1c8>
  43bdc8:	e1a01006 	mov	r1, r6
  43bdcc:	e7940008 	ldr	r0, [r4, r8]
  43bdd0:	e3a02004 	mov	r2, #4	; 0x4
  43bdd4:	eb00464e 	bl	44d714 <_ZNK13WeaponManager16getWeaponOfClassEP9Characteri>
  43bdd8:	e5953054 	ldr	r3, [r5, #84]
  43bddc:	e3530000 	cmp	r3, #0	; 0x0
  43bde0:	13560000 	cmpne	r6, #0	; 0x0
  43bde4:	13a06000 	movne	r6, #0	; 0x0
  43bde8:	03a06001 	moveq	r6, #1	; 0x1
  43bdec:	e1a07000 	mov	r7, r0
  43bdf0:	0a00001b 	beq	43be64 <_ZN8ThrowBar6updateEd+0xdc>
  43bdf4:	e3500000 	cmp	r0, #0	; 0x0
  43bdf8:	0a000019 	beq	43be64 <_ZN8ThrowBar6updateEd+0xdc>
  43bdfc:	e59f2150 	ldr	r2, [pc, #336]	; 43bf54 <_ZN8ThrowBar6updateEd+0x1cc>
  43be00:	e3073abc 	movw	r3, #31420	; 0x7abc
  43be04:	e3403001 	movt	r3, #1	; 0x1
  43be08:	e7942002 	ldr	r2, [r4, r2]
  43be0c:	e5922000 	ldr	r2, [r2]
  43be10:	e7923003 	ldr	r3, [r2, r3]
  43be14:	e593301c 	ldr	r3, [r3, #28]
  43be18:	e1a00003 	mov	r0, r3
  43be1c:	e5933000 	ldr	r3, [r3]
  43be20:	e1a0e00f 	mov	lr, pc
  43be24:	e593f010 	ldr	pc, [r3, #16]
  43be28:	e59f3128 	ldr	r3, [pc, #296]	; 43bf58 <_ZN8ThrowBar6updateEd+0x1d0>
  43be2c:	e7943003 	ldr	r3, [r4, r3]
  43be30:	e5934000 	ldr	r4, [r3]
  43be34:	e0504004 	subs	r4, r0, r4
  43be38:	1a000024 	bne	43bed0 <_ZN8ThrowBar6updateEd+0x148>
  43be3c:	e5953054 	ldr	r3, [r5, #84]
  43be40:	e1a00005 	mov	r0, r5
  43be44:	e1a0200a 	mov	r2, sl
  43be48:	e3530000 	cmp	r3, #0	; 0x0
  43be4c:	0595306c 	ldreq	r3, [r5, #108]
  43be50:	05853084 	streq	r3, [r5, #132]
  43be54:	e1a0300b 	mov	r3, fp
  43be58:	e28dd00c 	add	sp, sp, #12	; 0xc
  43be5c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  43be60:	eaffb93b 	b	42a354 <_ZN5Gauge6updateEd>
  43be64:	e5953024 	ldr	r3, [r5, #36]
  43be68:	e3c33001 	bic	r3, r3, #1	; 0x1
  43be6c:	e5853024 	str	r3, [r5, #36]
  43be70:	e28dd00c 	add	sp, sp, #12	; 0xc
  43be74:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  43be78:	e1a00009 	mov	r0, r9
  43be7c:	ebfcd40d 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  43be80:	e3500000 	cmp	r0, #0	; 0x0
  43be84:	05971000 	ldreq	r1, [r7]
  43be88:	059f80c0 	ldreq	r8, [pc, #192]	; 43bf50 <_ZN8ThrowBar6updateEd+0x1c8>
  43be8c:	0affffce 	beq	43bdcc <_ZN8ThrowBar6updateEd+0x44>
  43be90:	e59f80b8 	ldr	r8, [pc, #184]	; 43bf50 <_ZN8ThrowBar6updateEd+0x1c8>
  43be94:	e7943008 	ldr	r3, [r4, r8]
  43be98:	e1a00003 	mov	r0, r3
  43be9c:	e58d3004 	str	r3, [sp, #4]
  43bea0:	eb003c57 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  43bea4:	e1a00009 	mov	r0, r9
  43bea8:	ebfcd4b0 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  43beac:	e59d3004 	ldr	r3, [sp, #4]
  43beb0:	e1a00003 	mov	r0, r3
  43beb4:	e59f30a0 	ldr	r3, [pc, #160]	; 43bf5c <_ZN8ThrowBar6updateEd+0x1d4>
  43beb8:	e7941003 	ldr	r1, [r4, r3]
  43bebc:	e59f309c 	ldr	r3, [pc, #156]	; 43bf60 <_ZN8ThrowBar6updateEd+0x1d8>
  43bec0:	e7942003 	ldr	r2, [r4, r3]
  43bec4:	ebfcd2d5 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43bec8:	e5971000 	ldr	r1, [r7]
  43becc:	eaffffbe 	b	43bdcc <_ZN8ThrowBar6updateEd+0x44>
  43bed0:	e5953024 	ldr	r3, [r5, #36]
  43bed4:	e1a00007 	mov	r0, r7
  43bed8:	e595706c 	ldr	r7, [r5, #108]
  43bedc:	e3833001 	orr	r3, r3, #1	; 0x1
  43bee0:	e5853024 	str	r3, [r5, #36]
  43bee4:	eb003798 	bl	449d4c <_ZNK6Weapon8getRangeEv>
  43bee8:	e1a01000 	mov	r1, r0
  43beec:	e0000497 	mul	r0, r7, r4
  43bef0:	ebfd155d 	bl	38146c <__aeabi_uidiv>
  43bef4:	e0600007 	rsb	r0, r0, r7
  43bef8:	e5850084 	str	r0, [r5, #132]
  43befc:	e3500000 	cmp	r0, #0	; 0x0
  43bf00:	ba00000c 	blt	43bf38 <_ZN8ThrowBar6updateEd+0x1b0>
  43bf04:	e595606c 	ldr	r6, [r5, #108]
  43bf08:	e1500006 	cmp	r0, r6
  43bf0c:	e1a03006 	mov	r3, r6
  43bf10:	d1a06000 	movle	r6, r0
  43bf14:	c5856084 	strgt	r6, [r5, #132]
  43bf18:	e0666003 	rsb	r6, r6, r3
  43bf1c:	ee063a90 	fmsr	s13, r3
  43bf20:	ee076a10 	fmsr	s14, r6
  43bf24:	eef87ae6 	fsitos	s15, s13
  43bf28:	eeb87ac7 	fsitos	s14, s14
  43bf2c:	eec77a27 	fdivs	s15, s14, s15
  43bf30:	edc57a33 	fsts	s15, [r5, #204]
  43bf34:	eaffffc0 	b	43be3c <_ZN8ThrowBar6updateEd+0xb4>
  43bf38:	e5856084 	str	r6, [r5, #132]
  43bf3c:	e595306c 	ldr	r3, [r5, #108]
  43bf40:	eafffff4 	b	43bf18 <_ZN8ThrowBar6updateEd+0x190>
  43bf44:	00a4970c 	.word	0x00a4970c
  43bf48:	000021d8 	.word	0x000021d8
  43bf4c:	00003748 	.word	0x00003748
  43bf50:	000020f0 	.word	0x000020f0
  43bf54:	000047e0 	.word	0x000047e0
  43bf58:	00000be8 	.word	0x00000be8
  43bf5c:	00001e00 	.word	0x00001e00
  43bf60:	00001838 	.word	0x00001838
