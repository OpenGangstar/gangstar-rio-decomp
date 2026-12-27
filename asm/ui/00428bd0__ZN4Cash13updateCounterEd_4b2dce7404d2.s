/* _ZN4Cash13updateCounterEd
 * Cash::updateCounter(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2861
 * Address: 0x00428bd0  Size: 0x298
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2861
 * Status: analysis listing
 */

00428bd0 <_ZN4Cash13updateCounterEd>:
  428bd0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  428bd4:	ed2d8b02 	vstmdb	sp!, {d8}
  428bd8:	e59f426c 	ldr	r4, [pc, #620]	; 428e4c <_ZN4Cash13updateCounterEd+0x27c>
  428bdc:	ec432b18 	vmov	d8, r2, r3
  428be0:	e59f3268 	ldr	r3, [pc, #616]	; 428e50 <_ZN4Cash13updateCounterEd+0x280>
  428be4:	e3071abc 	movw	r1, #31420	; 0x7abc
  428be8:	e08f4004 	add	r4, pc, r4
  428bec:	e3401001 	movt	r1, #1	; 0x1
  428bf0:	e59f225c 	ldr	r2, [pc, #604]	; 428e54 <_ZN4Cash13updateCounterEd+0x284>
  428bf4:	e1a05000 	mov	r5, r0
  428bf8:	e7943003 	ldr	r3, [r4, r3]
  428bfc:	e7942002 	ldr	r2, [r4, r2]
  428c00:	e5933000 	ldr	r3, [r3]
  428c04:	e5928000 	ldr	r8, [r2]
  428c08:	e7933001 	ldr	r3, [r3, r1]
  428c0c:	e593301c 	ldr	r3, [r3, #28]
  428c10:	e1a00003 	mov	r0, r3
  428c14:	e5933000 	ldr	r3, [r3]
  428c18:	e1a0e00f 	mov	lr, pc
  428c1c:	e593f010 	ldr	pc, [r3, #16]
  428c20:	e59f3230 	ldr	r3, [pc, #560]	; 428e58 <_ZN4Cash13updateCounterEd+0x288>
  428c24:	e794a003 	ldr	sl, [r4, r3]
  428c28:	e59a3000 	ldr	r3, [sl]
  428c2c:	e3130001 	tst	r3, #1	; 0x1
  428c30:	e1a06000 	mov	r6, r0
  428c34:	0a00002e 	beq	428cf4 <_ZN4Cash13updateCounterEd+0x124>
  428c38:	e59f721c 	ldr	r7, [pc, #540]	; 428e5c <_ZN4Cash13updateCounterEd+0x28c>
  428c3c:	e7943007 	ldr	r3, [r4, r7]
  428c40:	e59330e8 	ldr	r3, [r3, #232]
  428c44:	e5d330a0 	ldrb	r3, [r3, #160]
  428c48:	e3530000 	cmp	r3, #0	; 0x0
  428c4c:	1a00003d 	bne	428d48 <_ZN4Cash13updateCounterEd+0x178>
  428c50:	e5d54089 	ldrb	r4, [r5, #137]
  428c54:	e3540000 	cmp	r4, #0	; 0x0
  428c58:	1a000009 	bne	428c84 <_ZN4Cash13updateCounterEd+0xb4>
  428c5c:	ebfd87a5 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  428c60:	e1a01004 	mov	r1, r4
  428c64:	e59000e8 	ldr	r0, [r0, #232]
  428c68:	eb0001d2 	bl	4293b8 <_ZN4Cash7SetCashEi>
  428c6c:	e1a00008 	mov	r0, r8
  428c70:	eb0231af 	bl	4b5334 <_ZN6Player7getCashEv>
  428c74:	e5854094 	str	r4, [r5, #148]
  428c78:	e5850068 	str	r0, [r5, #104]
  428c7c:	ecbd8b02 	vldmia	sp!, {d8}
  428c80:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  428c84:	e5953090 	ldr	r3, [r5, #144]
  428c88:	e1560003 	cmp	r6, r3
  428c8c:	23a03000 	movcs	r3, #0	; 0x0
  428c90:	25c53089 	strbcs	r3, [r5, #137]
  428c94:	2afffff8 	bcs	428c7c <_ZN4Cash13updateCounterEd+0xac>
  428c98:	e595308c 	ldr	r3, [r5, #140]
  428c9c:	e1560003 	cmp	r6, r3
  428ca0:	3afffff5 	bcc	428c7c <_ZN4Cash13updateCounterEd+0xac>
  428ca4:	e595209c 	ldr	r2, [r5, #156]
  428ca8:	e5951094 	ldr	r1, [r5, #148]
  428cac:	e5953098 	ldr	r3, [r5, #152]
  428cb0:	e0020291 	mul	r2, r1, r2
  428cb4:	e1520003 	cmp	r2, r3
  428cb8:	8affffef 	bhi	428c7c <_ZN4Cash13updateCounterEd+0xac>
  428cbc:	ebfd878d 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  428cc0:	e59000e8 	ldr	r0, [r0, #232]
  428cc4:	eb000264 	bl	42965c <_ZNK4Cash8getColorEv>
  428cc8:	e3500001 	cmp	r0, #1	; 0x1
  428ccc:	0a00004b 	beq	428e00 <_ZN4Cash13updateCounterEd+0x230>
  428cd0:	ebfd8788 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  428cd4:	e59000e8 	ldr	r0, [r0, #232]
  428cd8:	eb00025f 	bl	42965c <_ZNK4Cash8getColorEv>
  428cdc:	e3500002 	cmp	r0, #2	; 0x2
  428ce0:	15953094 	ldrne	r3, [r5, #148]
  428ce4:	0a00004e 	beq	428e24 <_ZN4Cash13updateCounterEd+0x254>
  428ce8:	e2833001 	add	r3, r3, #1	; 0x1
  428cec:	e5853094 	str	r3, [r5, #148]
  428cf0:	eaffffe1 	b	428c7c <_ZN4Cash13updateCounterEd+0xac>
  428cf4:	e1a0000a 	mov	r0, sl
  428cf8:	ebfd206e 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  428cfc:	e3500000 	cmp	r0, #0	; 0x0
  428d00:	0affffcc 	beq	428c38 <_ZN4Cash13updateCounterEd+0x68>
  428d04:	e59f7150 	ldr	r7, [pc, #336]	; 428e5c <_ZN4Cash13updateCounterEd+0x28c>
  428d08:	e7949007 	ldr	r9, [r4, r7]
  428d0c:	e1a00009 	mov	r0, r9
  428d10:	ebffdd78 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  428d14:	e1a0000a 	mov	r0, sl
  428d18:	ebfd2114 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  428d1c:	e59f313c 	ldr	r3, [pc, #316]	; 428e60 <_ZN4Cash13updateCounterEd+0x290>
  428d20:	e1a00009 	mov	r0, r9
  428d24:	e7941003 	ldr	r1, [r4, r3]
  428d28:	e59f3134 	ldr	r3, [pc, #308]	; 428e64 <_ZN4Cash13updateCounterEd+0x294>
  428d2c:	e7942003 	ldr	r2, [r4, r3]
  428d30:	ebfd1f3a 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  428d34:	e7943007 	ldr	r3, [r4, r7]
  428d38:	e59330e8 	ldr	r3, [r3, #232]
  428d3c:	e5d330a0 	ldrb	r3, [r3, #160]
  428d40:	e3530000 	cmp	r3, #0	; 0x0
  428d44:	0affffc1 	beq	428c50 <_ZN4Cash13updateCounterEd+0x80>
  428d48:	ebfd876a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  428d4c:	e59000e8 	ldr	r0, [r0, #232]
  428d50:	eb00019a 	bl	4293c0 <_ZN4Cash7GetCashEv>
  428d54:	e5d53089 	ldrb	r3, [r5, #137]
  428d58:	e3530000 	cmp	r3, #0	; 0x0
  428d5c:	e5850098 	str	r0, [r5, #152]
  428d60:	0a00000d 	beq	428d9c <_ZN4Cash13updateCounterEd+0x1cc>
  428d64:	e595209c 	ldr	r2, [r5, #156]
  428d68:	e5951094 	ldr	r1, [r5, #148]
  428d6c:	e595308c 	ldr	r3, [r5, #140]
  428d70:	e0600291 	mls	r0, r1, r2, r0
  428d74:	e1560003 	cmp	r6, r3
  428d78:	e5850098 	str	r0, [r5, #152]
  428d7c:	3a000006 	bcc	428d9c <_ZN4Cash13updateCounterEd+0x1cc>
  428d80:	e5953090 	ldr	r3, [r5, #144]
  428d84:	e2833ebb 	add	r3, r3, #2992	; 0xbb0
  428d88:	e2833008 	add	r3, r3, #8	; 0x8
  428d8c:	e5853090 	str	r3, [r5, #144]
  428d90:	e0663003 	rsb	r3, r6, r3
  428d94:	ee073a10 	fmsr	s14, r3
  428d98:	ea000006 	b	428db8 <_ZN4Cash13updateCounterEd+0x1e8>
  428d9c:	e2863ebb 	add	r3, r6, #2992	; 0xbb0
  428da0:	ed9f7a28 	flds	s14, [pc, #160]
  428da4:	e2833008 	add	r3, r3, #8	; 0x8
  428da8:	e585308c 	str	r3, [r5, #140]
  428dac:	e2833e5d 	add	r3, r3, #1488	; 0x5d0
  428db0:	e283300c 	add	r3, r3, #12	; 0xc
  428db4:	e5853090 	str	r3, [r5, #144]
  428db8:	eeb87b47 	fuitod	d7, s14
  428dbc:	ed956a26 	flds	s12, [r5, #152]
  428dc0:	e3a04000 	mov	r4, #0	; 0x0
  428dc4:	e3a03001 	mov	r3, #1	; 0x1
  428dc8:	e5c53089 	strb	r3, [r5, #137]
  428dcc:	e5854094 	str	r4, [r5, #148]
  428dd0:	ee877b08 	fdivd	d7, d7, d8
  428dd4:	eeb86bc6 	fsitod	d6, s12
  428dd8:	ee867b07 	fdivd	d7, d6, d7
  428ddc:	eefd6bc7 	ftosizd	s13, d7
  428de0:	ee163a90 	fmrs	r3, s13
  428de4:	e1530004 	cmp	r3, r4
  428de8:	03a03001 	moveq	r3, #1	; 0x1
  428dec:	e585309c 	str	r3, [r5, #156]
  428df0:	ebfd8740 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  428df4:	e59030e8 	ldr	r3, [r0, #232]
  428df8:	e5c340a0 	strb	r4, [r3, #160]
  428dfc:	eaffff93 	b	428c50 <_ZN4Cash13updateCounterEd+0x80>
  428e00:	e1a00008 	mov	r0, r8
  428e04:	eb02314a 	bl	4b5334 <_ZN6Player7getCashEv>
  428e08:	e5951098 	ldr	r1, [r5, #152]
  428e0c:	e595209c 	ldr	r2, [r5, #156]
  428e10:	e5953094 	ldr	r3, [r5, #148]
  428e14:	e0611000 	rsb	r1, r1, r0
  428e18:	e0221293 	mla	r2, r3, r2, r1
  428e1c:	e5852068 	str	r2, [r5, #104]
  428e20:	eaffffb0 	b	428ce8 <_ZN4Cash13updateCounterEd+0x118>
  428e24:	e1a00008 	mov	r0, r8
  428e28:	eb023141 	bl	4b5334 <_ZN6Player7getCashEv>
  428e2c:	e5951098 	ldr	r1, [r5, #152]
  428e30:	e595209c 	ldr	r2, [r5, #156]
  428e34:	e5953094 	ldr	r3, [r5, #148]
  428e38:	e0801001 	add	r1, r0, r1
  428e3c:	e0621293 	mls	r2, r3, r2, r1
  428e40:	e5852068 	str	r2, [r5, #104]
  428e44:	eaffffa7 	b	428ce8 <_ZN4Cash13updateCounterEd+0x118>
  428e48:	000005dc 	.word	0x000005dc
  428e4c:	00a5c8bc 	.word	0x00a5c8bc
  428e50:	000047e0 	.word	0x000047e0
  428e54:	00003748 	.word	0x00003748
  428e58:	00002200 	.word	0x00002200
  428e5c:	00002558 	.word	0x00002558
  428e60:	00002714 	.word	0x00002714
  428e64:	00001838 	.word	0x00001838
