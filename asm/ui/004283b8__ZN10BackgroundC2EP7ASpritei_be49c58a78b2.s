/* _ZN10BackgroundC2EP7ASpritei
 * Background::Background(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12793
 * Address: 0x004283b8  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Background
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12793
 * Status: analysis listing
 */

004283b8 <_ZN10BackgroundC2EP7ASpritei>:
  4283b8:	e92d4070 	push	{r4, r5, r6, lr}
  4283bc:	e3a03000 	mov	r3, #0	; 0x0
  4283c0:	e59f5038 	ldr	r5, [pc, #56]	; 428400 <_ZN10BackgroundC2EP7ASpritei+0x48>
  4283c4:	e1a04000 	mov	r4, r0
  4283c8:	eb00278f 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  4283cc:	e59f3030 	ldr	r3, [pc, #48]	; 428404 <_ZN10BackgroundC2EP7ASpritei+0x4c>
  4283d0:	e08f5005 	add	r5, pc, r5
  4283d4:	e3a02000 	mov	r2, #0	; 0x0
  4283d8:	e1a00004 	mov	r0, r4
  4283dc:	e5c42068 	strb	r2, [r4, #104]
  4283e0:	e7953003 	ldr	r3, [r5, r3]
  4283e4:	e584206c 	str	r2, [r4, #108]
  4283e8:	e2832080 	add	r2, r3, #128	; 0x80
  4283ec:	e584200c 	str	r2, [r4, #12]
  4283f0:	e2832008 	add	r2, r3, #8	; 0x8
  4283f4:	e2833060 	add	r3, r3, #96	; 0x60
  4283f8:	e884000c 	stm	r4, {r2, r3}
  4283fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  428400:	00a5d0d4 	.word	0x00a5d0d4
  428404:	00003c98 	.word	0x00003c98
