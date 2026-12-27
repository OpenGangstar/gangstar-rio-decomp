/* _ZN12GSInGameMenu4zoomEi
 * GSInGameMenu::zoom(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 187
 * Address: 0x003c28e0  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 187
 * Status: analysis listing
 */

003c28e0 <_ZN12GSInGameMenu4zoomEi>:
  3c28e0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3c28e4:	ed907a25 	flds	s14, [r0, #148]
  3c28e8:	e59f40f4 	ldr	r4, [pc, #244]	; 3c29e4 <_ZN12GSInGameMenu4zoomEi+0x104>
  3c28ec:	e3510000 	cmp	r1, #0	; 0x0
  3c28f0:	e59f70f0 	ldr	r7, [pc, #240]	; 3c29e8 <_ZN12GSInGameMenu4zoomEi+0x108>
  3c28f4:	e08f4004 	add	r4, pc, r4
  3c28f8:	ae071a90 	fmsrge	s15, r1
  3c28fc:	b2611000 	rsblt	r1, r1, #0	; 0x0
  3c2900:	aef86ae7 	fsitosge	s13, s15
  3c2904:	be061a90 	fmsrlt	s13, r1
  3c2908:	e7943007 	ldr	r3, [r4, r7]
  3c290c:	e24dd044 	sub	sp, sp, #68	; 0x44
  3c2910:	e5933000 	ldr	r3, [r3]
  3c2914:	ed807a26 	fsts	s14, [r0, #152]
  3c2918:	bef86ae6 	fsitoslt	s13, s13
  3c291c:	e58d303c 	str	r3, [sp, #60]
  3c2920:	bdd07a29 	fldslt	s15, [r0, #164]
  3c2924:	add07a29 	fldsge	s15, [r0, #164]
  3c2928:	be067ae7 	fnmacslt	s14, s13, s15
  3c292c:	ae067aa7 	fmacsge	s14, s13, s15
  3c2930:	edd07a28 	flds	s15, [r0, #160]
  3c2934:	eef47ac7 	fcmpes	s15, s14
  3c2938:	ed807a25 	fsts	s14, [r0, #148]
  3c293c:	eef1fa10 	fmstat
  3c2940:	4a000003 	bmi	3c2954 <_ZN12GSInGameMenu4zoomEi+0x74>
  3c2944:	edd07a27 	flds	s15, [r0, #156]
  3c2948:	eef47ac7 	fcmpes	s15, s14
  3c294c:	eef1fa10 	fmstat
  3c2950:	def07a47 	fcpysle	s15, s14
  3c2954:	eeb76ae7 	fcvtds	d6, s15
  3c2958:	e28d2010 	add	r2, sp, #16	; 0x10
  3c295c:	edc07a25 	fsts	s15, [r0, #148]
  3c2960:	e28d5004 	add	r5, sp, #4	; 0x4
  3c2964:	e3a01002 	mov	r1, #2	; 0x2
  3c2968:	e5cd1004 	strb	r1, [sp, #4]
  3c296c:	e3a01000 	mov	r1, #0	; 0x0
  3c2970:	e5cd1005 	strb	r1, [sp, #5]
  3c2974:	e2853004 	add	r3, r5, #4	; 0x4
  3c2978:	e28d6018 	add	r6, sp, #24	; 0x18
  3c297c:	ed8d6b04 	vstr	d6, [sp, #16]
  3c2980:	e8920003 	ldm	r2, {r0, r1}
  3c2984:	e8830003 	stm	r3, {r0, r1}
  3c2988:	ebff381f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c298c:	e5903018 	ldr	r3, [r0, #24]
  3c2990:	e1a00006 	mov	r0, r6
  3c2994:	e5931004 	ldr	r1, [r3, #4]
  3c2998:	eb196e9a 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  3c299c:	e59f1048 	ldr	r1, [pc, #72]	; 3c29ec <_ZN12GSInGameMenu4zoomEi+0x10c>
  3c29a0:	e1a02005 	mov	r2, r5
  3c29a4:	e3a03001 	mov	r3, #1	; 0x1
  3c29a8:	e08f1001 	add	r1, pc, r1
  3c29ac:	e1a00006 	mov	r0, r6
  3c29b0:	eb17605d 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  3c29b4:	e1a00006 	mov	r0, r6
  3c29b8:	eb175c0a 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  3c29bc:	e1a00005 	mov	r0, r5
  3c29c0:	eb1957c0 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  3c29c4:	e7943007 	ldr	r3, [r4, r7]
  3c29c8:	e59d203c 	ldr	r2, [sp, #60]
  3c29cc:	e5933000 	ldr	r3, [r3]
  3c29d0:	e1520003 	cmp	r2, r3
  3c29d4:	1a000001 	bne	3c29e0 <_ZN12GSInGameMenu4zoomEi+0x100>
  3c29d8:	e28dd044 	add	sp, sp, #68	; 0x44
  3c29dc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3c29e0:	ebfeb811 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3c29e4:	00ac2bb0 	.word	0x00ac2bb0
  3c29e8:	00004038 	.word	0x00004038
  3c29ec:	0096adec 	.word	0x0096adec
