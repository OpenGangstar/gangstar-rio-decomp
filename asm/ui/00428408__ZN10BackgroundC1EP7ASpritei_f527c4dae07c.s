/* _ZN10BackgroundC1EP7ASpritei
 * Background::Background(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 548
 * Address: 0x00428408  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Background
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 548
 * Status: analysis listing
 */

00428408 <_ZN10BackgroundC1EP7ASpritei>:
  428408:	e92d4070 	push	{r4, r5, r6, lr}
  42840c:	e3a03000 	mov	r3, #0	; 0x0
  428410:	e59f5038 	ldr	r5, [pc, #56]	; 428450 <_ZN10BackgroundC1EP7ASpritei+0x48>
  428414:	e1a04000 	mov	r4, r0
  428418:	eb00277b 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  42841c:	e59f3030 	ldr	r3, [pc, #48]	; 428454 <_ZN10BackgroundC1EP7ASpritei+0x4c>
  428420:	e08f5005 	add	r5, pc, r5
  428424:	e3a02000 	mov	r2, #0	; 0x0
  428428:	e1a00004 	mov	r0, r4
  42842c:	e5c42068 	strb	r2, [r4, #104]
  428430:	e7953003 	ldr	r3, [r5, r3]
  428434:	e584206c 	str	r2, [r4, #108]
  428438:	e2832080 	add	r2, r3, #128	; 0x80
  42843c:	e584200c 	str	r2, [r4, #12]
  428440:	e2832008 	add	r2, r3, #8	; 0x8
  428444:	e2833060 	add	r3, r3, #96	; 0x60
  428448:	e884000c 	stm	r4, {r2, r3}
  42844c:	e8bd8070 	pop	{r4, r5, r6, pc}
  428450:	00a5d084 	.word	0x00a5d084
  428454:	00003c98 	.word	0x00003c98
