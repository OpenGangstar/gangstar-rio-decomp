/* _ZN9HudScreenC1Ev
 * HudScreen::HudScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29542
 * Address: 0x0043795c  Size: 0x10c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29542
 * Status: analysis listing
 */

0043795c <_ZN9HudScreenC1Ev>:
  43795c:	e3a01000 	mov	r1, #0	; 0x0
  437960:	e3a03001 	mov	r3, #1	; 0x1
  437964:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  437968:	e1a02001 	mov	r2, r1
  43796c:	e59f50dc 	ldr	r5, [pc, #220]	; 437a50 <_ZN9HudScreenC1Ev+0xf4>
  437970:	e1a04000 	mov	r4, r0
  437974:	ebffea24 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  437978:	e59f10d4 	ldr	r1, [pc, #212]	; 437a54 <_ZN9HudScreenC1Ev+0xf8>
  43797c:	e08f5005 	add	r5, pc, r5
  437980:	e59f20d0 	ldr	r2, [pc, #208]	; 437a58 <_ZN9HudScreenC1Ev+0xfc>
  437984:	e3a03000 	mov	r3, #0	; 0x0
  437988:	e584309c 	str	r3, [r4, #156]
  43798c:	e7957001 	ldr	r7, [r5, r1]
  437990:	e7952002 	ldr	r2, [r5, r2]
  437994:	e5c43068 	strb	r3, [r4, #104]
  437998:	e2821080 	add	r1, r2, #128	; 0x80
  43799c:	e5c43069 	strb	r3, [r4, #105]
  4379a0:	e584100c 	str	r1, [r4, #12]
  4379a4:	e2821008 	add	r1, r2, #8	; 0x8
  4379a8:	e5c4306a 	strb	r3, [r4, #106]
  4379ac:	e2822060 	add	r2, r2, #96	; 0x60
  4379b0:	e8840006 	stm	r4, {r1, r2}
  4379b4:	e584306c 	str	r3, [r4, #108]
  4379b8:	e5843070 	str	r3, [r4, #112]
  4379bc:	e1c437bc 	strh	r3, [r4, #124]
  4379c0:	e1c437be 	strh	r3, [r4, #126]
  4379c4:	e5843080 	str	r3, [r4, #128]
  4379c8:	e5843084 	str	r3, [r4, #132]
  4379cc:	e5843088 	str	r3, [r4, #136]
  4379d0:	e584308c 	str	r3, [r4, #140]
  4379d4:	e5843090 	str	r3, [r4, #144]
  4379d8:	e5843094 	str	r3, [r4, #148]
  4379dc:	e5843098 	str	r3, [r4, #152]
  4379e0:	e5973000 	ldr	r3, [r7]
  4379e4:	e3130001 	tst	r3, #1	; 0x1
  4379e8:	0a000007 	beq	437a0c <_ZN9HudScreenC1Ev+0xb0>
  4379ec:	e59f6068 	ldr	r6, [pc, #104]	; 437a5c <_ZN9HudScreenC1Ev+0x100>
  4379f0:	e7953006 	ldr	r3, [r5, r6]
  4379f4:	e1a00004 	mov	r0, r4
  4379f8:	e284200c 	add	r2, r4, #12	; 0xc
  4379fc:	e583210c 	str	r2, [r3, #268]
  437a00:	eb0001c3 	bl	438114 <_ZN9HudScreen16setupScreenZonesEv>
  437a04:	e1a00004 	mov	r0, r4
  437a08:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  437a0c:	e1a00007 	mov	r0, r7
  437a10:	ebfce528 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  437a14:	e3500000 	cmp	r0, #0	; 0x0
  437a18:	0afffff3 	beq	4379ec <_ZN9HudScreenC1Ev+0x90>
  437a1c:	e59f6038 	ldr	r6, [pc, #56]	; 437a5c <_ZN9HudScreenC1Ev+0x100>
  437a20:	e7958006 	ldr	r8, [r5, r6]
  437a24:	e1a00008 	mov	r0, r8
  437a28:	ebffa232 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  437a2c:	e1a00007 	mov	r0, r7
  437a30:	ebfce5ce 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  437a34:	e59f3024 	ldr	r3, [pc, #36]	; 437a60 <_ZN9HudScreenC1Ev+0x104>
  437a38:	e1a00008 	mov	r0, r8
  437a3c:	e7951003 	ldr	r1, [r5, r3]
  437a40:	e59f301c 	ldr	r3, [pc, #28]	; 437a64 <_ZN9HudScreenC1Ev+0x108>
  437a44:	e7952003 	ldr	r2, [r5, r3]
  437a48:	ebfce3f4 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  437a4c:	eaffffe7 	b	4379f0 <_ZN9HudScreenC1Ev+0x94>
  437a50:	00a4db28 	.word	0x00a4db28
  437a54:	00002200 	.word	0x00002200
  437a58:	00000b90 	.word	0x00000b90
  437a5c:	00002558 	.word	0x00002558
  437a60:	00002714 	.word	0x00002714
  437a64:	00001838 	.word	0x00001838
