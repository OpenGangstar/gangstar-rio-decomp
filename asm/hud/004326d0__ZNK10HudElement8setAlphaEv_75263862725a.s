/* _ZNK10HudElement8setAlphaEv
 * HudElement::setAlpha() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25999
 * Address: 0x004326d0  Size: 0x294
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25999
 * Status: analysis listing
 */

004326d0 <_ZNK10HudElement8setAlphaEv>:
  4326d0:	e92d4070 	push	{r4, r5, r6, lr}
  4326d4:	e59f5278 	ldr	r5, [pc, #632]	; 432954 <_ZNK10HudElement8setAlphaEv+0x284>
  4326d8:	e59f2278 	ldr	r2, [pc, #632]	; 432958 <_ZNK10HudElement8setAlphaEv+0x288>
  4326dc:	e3073abc 	movw	r3, #31420	; 0x7abc
  4326e0:	e08f5005 	add	r5, pc, r5
  4326e4:	e3403001 	movt	r3, #1	; 0x1
  4326e8:	e1a04000 	mov	r4, r0
  4326ec:	e7952002 	ldr	r2, [r5, r2]
  4326f0:	e5922000 	ldr	r2, [r2]
  4326f4:	e7923003 	ldr	r3, [r2, r3]
  4326f8:	e593301c 	ldr	r3, [r3, #28]
  4326fc:	e1a00003 	mov	r0, r3
  432700:	e5933000 	ldr	r3, [r3]
  432704:	e1a0e00f 	mov	lr, pc
  432708:	e593f010 	ldr	pc, [r3, #16]
  43270c:	e5943024 	ldr	r3, [r4, #36]
  432710:	e3130020 	tst	r3, #32	; 0x20
  432714:	0a000016 	beq	432774 <_ZNK10HudElement8setAlphaEv+0xa4>
  432718:	e3e03000 	mvn	r3, #0	; 0x0
  43271c:	e3e0205f 	mvn	r2, #95	; 0x5f
  432720:	e5c43052 	strb	r3, [r4, #82]
  432724:	e5c43044 	strb	r3, [r4, #68]
  432728:	e5c42053 	strb	r2, [r4, #83]
  43272c:	e5c42047 	strb	r2, [r4, #71]
  432730:	e5c43045 	strb	r3, [r4, #69]
  432734:	e5c43046 	strb	r3, [r4, #70]
  432738:	e5c43048 	strb	r3, [r4, #72]
  43273c:	e5c43049 	strb	r3, [r4, #73]
  432740:	e5c4304a 	strb	r3, [r4, #74]
  432744:	e5c4304c 	strb	r3, [r4, #76]
  432748:	e5c4304d 	strb	r3, [r4, #77]
  43274c:	e5c4304e 	strb	r3, [r4, #78]
  432750:	e5c43050 	strb	r3, [r4, #80]
  432754:	e5c43051 	strb	r3, [r4, #81]
  432758:	e59f31fc 	ldr	r3, [pc, #508]	; 43295c <_ZNK10HudElement8setAlphaEv+0x28c>
  43275c:	e5c4204b 	strb	r2, [r4, #75]
  432760:	e5c4204f 	strb	r2, [r4, #79]
  432764:	e2844044 	add	r4, r4, #68	; 0x44
  432768:	e7953003 	ldr	r3, [r5, r3]
  43276c:	e5834000 	str	r4, [r3]
  432770:	e8bd8070 	pop	{r4, r5, r6, pc}
  432774:	e3130010 	tst	r3, #16	; 0x10
  432778:	0a00001a 	beq	4327e8 <_ZNK10HudElement8setAlphaEv+0x118>
  43277c:	e3100c01 	tst	r0, #256	; 0x100
  432780:	0a000047 	beq	4328a4 <_ZNK10HudElement8setAlphaEv+0x1d4>
  432784:	e3e03000 	mvn	r3, #0	; 0x0
  432788:	e5c43051 	strb	r3, [r4, #81]
  43278c:	e5c43047 	strb	r3, [r4, #71]
  432790:	e3a02033 	mov	r2, #51	; 0x33
  432794:	e5c43044 	strb	r3, [r4, #68]
  432798:	e3a010ff 	mov	r1, #255	; 0xff
  43279c:	e5c43045 	strb	r3, [r4, #69]
  4327a0:	e5c4304b 	strb	r3, [r4, #75]
  4327a4:	e5c43048 	strb	r3, [r4, #72]
  4327a8:	e5c43049 	strb	r3, [r4, #73]
  4327ac:	e5c4304f 	strb	r3, [r4, #79]
  4327b0:	e5c4304c 	strb	r3, [r4, #76]
  4327b4:	e5c4304d 	strb	r3, [r4, #77]
  4327b8:	e5c43053 	strb	r3, [r4, #83]
  4327bc:	e5c43050 	strb	r3, [r4, #80]
  4327c0:	e59f3194 	ldr	r3, [pc, #404]	; 43295c <_ZNK10HudElement8setAlphaEv+0x28c>
  4327c4:	e5c42052 	strb	r2, [r4, #82]
  4327c8:	e5841054 	str	r1, [r4, #84]
  4327cc:	e7953003 	ldr	r3, [r5, r3]
  4327d0:	e5c42046 	strb	r2, [r4, #70]
  4327d4:	e5c4204a 	strb	r2, [r4, #74]
  4327d8:	e5c4204e 	strb	r2, [r4, #78]
  4327dc:	e2844044 	add	r4, r4, #68	; 0x44
  4327e0:	e5834000 	str	r4, [r3]
  4327e4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4327e8:	e2033006 	and	r3, r3, #6	; 0x6
  4327ec:	e3530004 	cmp	r3, #4	; 0x4
  4327f0:	13a030ff 	movne	r3, #255	; 0xff
  4327f4:	15843054 	strne	r3, [r4, #84]
  4327f8:	18bd8070 	popne	{r4, r5, r6, pc}
  4327fc:	e5943040 	ldr	r3, [r4, #64]
  432800:	e5942038 	ldr	r2, [r4, #56]
  432804:	e1530002 	cmp	r3, r2
  432808:	3a00003f 	bcc	43290c <_ZNK10HudElement8setAlphaEv+0x23c>
  43280c:	e594303c 	ldr	r3, [r4, #60]
  432810:	e5942054 	ldr	r2, [r4, #84]
  432814:	e3530000 	cmp	r3, #0	; 0x0
  432818:	1e073a10 	fmsrne	s14, r3
  43281c:	e59f313c 	ldr	r3, [pc, #316]	; 432960 <_ZNK10HudElement8setAlphaEv+0x290>
  432820:	0ddf6a4a 	fldseq	s13, [pc, #296]
  432824:	1ef87ac7 	fsitosne	s15, s14
  432828:	1d9f7a48 	fldsne	s14, [pc, #288]
  43282c:	e5941034 	ldr	r1, [r4, #52]
  432830:	e7953003 	ldr	r3, [r5, r3]
  432834:	1ec76a27 	fdivsne	s13, s14, s15
  432838:	ee072a10 	fmsr	s14, r2
  43283c:	e3510000 	cmp	r1, #0	; 0x0
  432840:	eef87ac7 	fsitos	s15, s14
  432844:	ed937a00 	flds	s14, [r3]
  432848:	eeb87ac7 	fsitos	s14, s14
  43284c:	ee467ac7 	fnmacs	s15, s13, s14
  432850:	eefd7ae7 	ftosizs	s15, s15
  432854:	ee173a90 	fmrs	r3, s15
  432858:	edc47a15 	fsts	s15, [r4, #84]
  43285c:	ee172a90 	fmrs	r2, s15
  432860:	da000023 	ble	4328f4 <_ZNK10HudElement8setAlphaEv+0x224>
  432864:	ebfd60a3 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  432868:	ebffc685 	bl	424284 <_ZNK11CHudManager13isInSniperHudEv>
  43286c:	e3500000 	cmp	r0, #0	; 0x0
  432870:	0a000018 	beq	4328d8 <_ZNK10HudElement8setAlphaEv+0x208>
  432874:	e5942054 	ldr	r2, [r4, #84]
  432878:	e35200c8 	cmp	r2, #200	; 0xc8
  43287c:	d3a030c8 	movle	r3, #200	; 0xc8
  432880:	c6ef3072 	uxtbgt	r3, r2
  432884:	d1a02003 	movle	r2, r3
  432888:	d5843054 	strle	r3, [r4, #84]
  43288c:	e5c43047 	strb	r3, [r4, #71]
  432890:	e3e03000 	mvn	r3, #0	; 0x0
  432894:	e5c42053 	strb	r2, [r4, #83]
  432898:	e5c43052 	strb	r3, [r4, #82]
  43289c:	e5c43044 	strb	r3, [r4, #68]
  4328a0:	eaffffa2 	b	432730 <_ZNK10HudElement8setAlphaEv+0x60>
  4328a4:	ebfd6093 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4328a8:	ebffc675 	bl	424284 <_ZNK11CHudManager13isInSniperHudEv>
  4328ac:	e3500000 	cmp	r0, #0	; 0x0
  4328b0:	0a00001d 	beq	43292c <_ZNK10HudElement8setAlphaEv+0x25c>
  4328b4:	e3a010c8 	mov	r1, #200	; 0xc8
  4328b8:	e5841054 	str	r1, [r4, #84]
  4328bc:	e1a02001 	mov	r2, r1
  4328c0:	e3e03000 	mvn	r3, #0	; 0x0
  4328c4:	e5c41047 	strb	r1, [r4, #71]
  4328c8:	e5c43052 	strb	r3, [r4, #82]
  4328cc:	e5c42053 	strb	r2, [r4, #83]
  4328d0:	e5c43044 	strb	r3, [r4, #68]
  4328d4:	eaffff95 	b	432730 <_ZNK10HudElement8setAlphaEv+0x60>
  4328d8:	ebfd6086 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4328dc:	ebffc66e 	bl	42429c <_ZNK11CHudManager13isInCameraHudEv>
  4328e0:	e3500000 	cmp	r0, #0	; 0x0
  4328e4:	1affffe2 	bne	432874 <_ZNK10HudElement8setAlphaEv+0x1a4>
  4328e8:	e5942054 	ldr	r2, [r4, #84]
  4328ec:	e5941034 	ldr	r1, [r4, #52]
  4328f0:	e1a03002 	mov	r3, r2
  4328f4:	e1510003 	cmp	r1, r3
  4328f8:	b6ef3073 	uxtblt	r3, r3
  4328fc:	a1a02001 	movge	r2, r1
  432900:	a6ef3071 	uxtbge	r3, r1
  432904:	a5841054 	strge	r1, [r4, #84]
  432908:	eaffffdf 	b	43288c <_ZNK10HudElement8setAlphaEv+0x1bc>
  43290c:	e59f204c 	ldr	r2, [pc, #76]	; 432960 <_ZNK10HudElement8setAlphaEv+0x290>
  432910:	e3a010ff 	mov	r1, #255	; 0xff
  432914:	e7952002 	ldr	r2, [r5, r2]
  432918:	e5922000 	ldr	r2, [r2]
  43291c:	e5841054 	str	r1, [r4, #84]
  432920:	e0823003 	add	r3, r2, r3
  432924:	e5843040 	str	r3, [r4, #64]
  432928:	e8bd8070 	pop	{r4, r5, r6, pc}
  43292c:	ebfd6071 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  432930:	ebffc659 	bl	42429c <_ZNK11CHudManager13isInCameraHudEv>
  432934:	e3500000 	cmp	r0, #0	; 0x0
  432938:	1affffdd 	bne	4328b4 <_ZNK10HudElement8setAlphaEv+0x1e4>
  43293c:	e5941034 	ldr	r1, [r4, #52]
  432940:	e5841054 	str	r1, [r4, #84]
  432944:	e6ef1071 	uxtb	r1, r1
  432948:	e5942054 	ldr	r2, [r4, #84]
  43294c:	eaffffdb 	b	4328c0 <_ZNK10HudElement8setAlphaEv+0x1f0>
  432950:	437f0000 	.word	0x437f0000
  432954:	00a52dc4 	.word	0x00a52dc4
  432958:	000047e0 	.word	0x000047e0
  43295c:	000020a0 	.word	0x000020a0
  432960:	00000920 	.word	0x00000920
