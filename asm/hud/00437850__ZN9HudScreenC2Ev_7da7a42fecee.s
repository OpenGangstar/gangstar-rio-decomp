/* _ZN9HudScreenC2Ev
 * HudScreen::HudScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29020
 * Address: 0x00437850  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29020
 * Status: analysis listing
 */

00437850 <_ZN9HudScreenC2Ev>:
  437850:	e3a01000 	mov	r1, #0	; 0x0
  437854:	e3a03001 	mov	r3, #1	; 0x1
  437858:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43785c:	e1a02001 	mov	r2, r1
  437860:	e59f50dc 	ldr	r5, [pc, #220]	; 437944 <_ZN9HudScreenC2Ev+0xf4>
  437864:	e1a04000 	mov	r4, r0
  437868:	ebffea67 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  43786c:	e59f10d4 	ldr	r1, [pc, #212]	; 437948 <_ZN9HudScreenC2Ev+0xf8>
  437870:	e08f5005 	add	r5, pc, r5
  437874:	e59f20d0 	ldr	r2, [pc, #208]	; 43794c <_ZN9HudScreenC2Ev+0xfc>
  437878:	e3a03000 	mov	r3, #0	; 0x0
  43787c:	e584309c 	str	r3, [r4, #156]
  437880:	e7957001 	ldr	r7, [r5, r1]
  437884:	e7952002 	ldr	r2, [r5, r2]
  437888:	e5c43068 	strb	r3, [r4, #104]
  43788c:	e2821080 	add	r1, r2, #128	; 0x80
  437890:	e5c43069 	strb	r3, [r4, #105]
  437894:	e584100c 	str	r1, [r4, #12]
  437898:	e2821008 	add	r1, r2, #8	; 0x8
  43789c:	e5c4306a 	strb	r3, [r4, #106]
  4378a0:	e2822060 	add	r2, r2, #96	; 0x60
  4378a4:	e8840006 	stm	r4, {r1, r2}
  4378a8:	e584306c 	str	r3, [r4, #108]
  4378ac:	e5843070 	str	r3, [r4, #112]
  4378b0:	e1c437bc 	strh	r3, [r4, #124]
  4378b4:	e1c437be 	strh	r3, [r4, #126]
  4378b8:	e5843080 	str	r3, [r4, #128]
  4378bc:	e5843084 	str	r3, [r4, #132]
  4378c0:	e5843088 	str	r3, [r4, #136]
  4378c4:	e584308c 	str	r3, [r4, #140]
  4378c8:	e5843090 	str	r3, [r4, #144]
  4378cc:	e5843094 	str	r3, [r4, #148]
  4378d0:	e5843098 	str	r3, [r4, #152]
  4378d4:	e5973000 	ldr	r3, [r7]
  4378d8:	e3130001 	tst	r3, #1	; 0x1
  4378dc:	0a000007 	beq	437900 <_ZN9HudScreenC2Ev+0xb0>
  4378e0:	e59f6068 	ldr	r6, [pc, #104]	; 437950 <_ZN9HudScreenC2Ev+0x100>
  4378e4:	e7953006 	ldr	r3, [r5, r6]
  4378e8:	e1a00004 	mov	r0, r4
  4378ec:	e284200c 	add	r2, r4, #12	; 0xc
  4378f0:	e583210c 	str	r2, [r3, #268]
  4378f4:	eb000206 	bl	438114 <_ZN9HudScreen16setupScreenZonesEv>
  4378f8:	e1a00004 	mov	r0, r4
  4378fc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  437900:	e1a00007 	mov	r0, r7
  437904:	ebfce56b 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  437908:	e3500000 	cmp	r0, #0	; 0x0
  43790c:	0afffff3 	beq	4378e0 <_ZN9HudScreenC2Ev+0x90>
  437910:	e59f6038 	ldr	r6, [pc, #56]	; 437950 <_ZN9HudScreenC2Ev+0x100>
  437914:	e7958006 	ldr	r8, [r5, r6]
  437918:	e1a00008 	mov	r0, r8
  43791c:	ebffa275 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  437920:	e1a00007 	mov	r0, r7
  437924:	ebfce611 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  437928:	e59f3024 	ldr	r3, [pc, #36]	; 437954 <_ZN9HudScreenC2Ev+0x104>
  43792c:	e1a00008 	mov	r0, r8
  437930:	e7951003 	ldr	r1, [r5, r3]
  437934:	e59f301c 	ldr	r3, [pc, #28]	; 437958 <_ZN9HudScreenC2Ev+0x108>
  437938:	e7952003 	ldr	r2, [r5, r3]
  43793c:	ebfce437 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  437940:	eaffffe7 	b	4378e4 <_ZN9HudScreenC2Ev+0x94>
  437944:	00a4dc34 	.word	0x00a4dc34
  437948:	00002200 	.word	0x00002200
  43794c:	00000b90 	.word	0x00000b90
  437950:	00002558 	.word	0x00002558
  437954:	00002714 	.word	0x00002714
  437958:	00001838 	.word	0x00001838
