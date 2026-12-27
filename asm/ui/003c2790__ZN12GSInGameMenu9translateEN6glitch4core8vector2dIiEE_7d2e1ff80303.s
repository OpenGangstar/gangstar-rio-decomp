/* _ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE
 * GSInGameMenu::translate(glitch::core::vector2d<int>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7115
 * Address: 0x003c2790  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7115
 * Status: analysis listing
 */

003c2790 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE>:
  3c2790:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c2794:	ed907a2a 	flds	s14, [r0, #168]
  3c2798:	eeb87ac7 	fsitos	s14, s14
  3c279c:	edd07a25 	flds	s15, [r0, #148]
  3c27a0:	e59f412c 	ldr	r4, [pc, #300]	; 3c28d4 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE+0x144>
  3c27a4:	e24dd048 	sub	sp, sp, #72	; 0x48
  3c27a8:	e59f7128 	ldr	r7, [pc, #296]	; 3c28d8 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE+0x148>
  3c27ac:	e08f4004 	add	r4, pc, r4
  3c27b0:	e5912000 	ldr	r2, [r1]
  3c27b4:	e5903048 	ldr	r3, [r0, #72]
  3c27b8:	e794c007 	ldr	ip, [r4, r7]
  3c27bc:	e0822003 	add	r2, r2, r3
  3c27c0:	e590304c 	ldr	r3, [r0, #76]
  3c27c4:	ee677a27 	fmuls	s15, s14, s15
  3c27c8:	e59cc000 	ldr	ip, [ip]
  3c27cc:	e5802048 	str	r2, [r0, #72]
  3c27d0:	e5911004 	ldr	r1, [r1, #4]
  3c27d4:	e58dc044 	str	ip, [sp, #68]
  3c27d8:	e0811003 	add	r1, r1, r3
  3c27dc:	e580104c 	str	r1, [r0, #76]
  3c27e0:	eefd7ae7 	ftosizs	s15, s15
  3c27e4:	ee173a90 	fmrs	r3, s15
  3c27e8:	e1530002 	cmp	r3, r2
  3c27ec:	b1a0c003 	movlt	ip, r3
  3c27f0:	ba000002 	blt	3c2800 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE+0x70>
  3c27f4:	e263c000 	rsb	ip, r3, #0	; 0x0
  3c27f8:	e15c0002 	cmp	ip, r2
  3c27fc:	b1a0c002 	movlt	ip, r2
  3c2800:	e0832fa3 	add	r2, r3, r3, lsr #31
  3c2804:	e580c048 	str	ip, [r0, #72]
  3c2808:	e1a020c2 	asr	r2, r2, #1
  3c280c:	e1520001 	cmp	r2, r1
  3c2810:	ba000002 	blt	3c2820 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE+0x90>
  3c2814:	e2632000 	rsb	r2, r3, #0	; 0x0
  3c2818:	e1520001 	cmp	r2, r1
  3c281c:	b1a02001 	movlt	r2, r1
  3c2820:	ee05ca90 	fmsr	s11, ip
  3c2824:	eeb86be5 	fsitod	d6, s11
  3c2828:	ee052a90 	fmsr	s11, r2
  3c282c:	e28d1018 	add	r1, sp, #24	; 0x18
  3c2830:	e580204c 	str	r2, [r0, #76]
  3c2834:	e3a08002 	mov	r8, #2	; 0x2
  3c2838:	e3a00000 	mov	r0, #0	; 0x0
  3c283c:	e5cd8000 	strb	r8, [sp]
  3c2840:	e5cd000d 	strb	r0, [sp, #13]
  3c2844:	e28d3004 	add	r3, sp, #4	; 0x4
  3c2848:	e5cd0001 	strb	r0, [sp, #1]
  3c284c:	e28d6020 	add	r6, sp, #32	; 0x20
  3c2850:	e5cd800c 	strb	r8, [sp, #12]
  3c2854:	e1a0500d 	mov	r5, sp
  3c2858:	eeb87be5 	fsitod	d7, s11
  3c285c:	ed8d6b06 	vstr	d6, [sp, #24]
  3c2860:	e8910003 	ldm	r1, {r0, r1}
  3c2864:	e8830003 	stm	r3, {r0, r1}
  3c2868:	ed8d7b04 	vstr	d7, [sp, #16]
  3c286c:	ed8d7b06 	vstr	d7, [sp, #24]
  3c2870:	ebff3865 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c2874:	e5903018 	ldr	r3, [r0, #24]
  3c2878:	e1a00006 	mov	r0, r6
  3c287c:	e5931004 	ldr	r1, [r3, #4]
  3c2880:	eb196ee0 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  3c2884:	e59f1050 	ldr	r1, [pc, #80]	; 3c28dc <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE+0x14c>
  3c2888:	e1a03008 	mov	r3, r8
  3c288c:	e1a0200d 	mov	r2, sp
  3c2890:	e08f1001 	add	r1, pc, r1
  3c2894:	e1a00006 	mov	r0, r6
  3c2898:	eb1760a3 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  3c289c:	e1a00006 	mov	r0, r6
  3c28a0:	eb175c50 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  3c28a4:	e28d000c 	add	r0, sp, #12	; 0xc
  3c28a8:	eb195806 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  3c28ac:	e1a0000d 	mov	r0, sp
  3c28b0:	eb195804 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  3c28b4:	e7943007 	ldr	r3, [r4, r7]
  3c28b8:	e59d2044 	ldr	r2, [sp, #68]
  3c28bc:	e5933000 	ldr	r3, [r3]
  3c28c0:	e1520003 	cmp	r2, r3
  3c28c4:	1a000001 	bne	3c28d0 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE+0x140>
  3c28c8:	e28dd048 	add	sp, sp, #72	; 0x48
  3c28cc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c28d0:	ebfeb855 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3c28d4:	00ac2cf8 	.word	0x00ac2cf8
  3c28d8:	00004038 	.word	0x00004038
  3c28dc:	0096aeec 	.word	0x0096aeec
