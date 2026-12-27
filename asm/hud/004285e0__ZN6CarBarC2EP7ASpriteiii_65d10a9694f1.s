/* _ZN6CarBarC2EP7ASpriteiii
 * CarBar::CarBar(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5983
 * Address: 0x004285e0  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CarBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5983
 * Status: analysis listing
 */

004285e0 <_ZN6CarBarC2EP7ASpriteiii>:
  4285e0:	e92d4030 	push	{r4, r5, lr}
  4285e4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4285e8:	e3e0c000 	mvn	ip, #0	; 0x0
  4285ec:	e59f503c 	ldr	r5, [pc, #60]	; 428630 <_ZN6CarBarC2EP7ASpriteiii+0x50>
  4285f0:	e58dc004 	str	ip, [sp, #4]
  4285f4:	e1a04000 	mov	r4, r0
  4285f8:	e59dc018 	ldr	ip, [sp, #24]
  4285fc:	e08f5005 	add	r5, pc, r5
  428600:	e58dc000 	str	ip, [sp]
  428604:	eb000657 	bl	429f68 <_ZN5GaugeC2EP7ASpriteiiii>
  428608:	e59f3024 	ldr	r3, [pc, #36]	; 428634 <_ZN6CarBarC2EP7ASpriteiii+0x54>
  42860c:	e1a00004 	mov	r0, r4
  428610:	e7953003 	ldr	r3, [r5, r3]
  428614:	e2832080 	add	r2, r3, #128	; 0x80
  428618:	e584200c 	str	r2, [r4, #12]
  42861c:	e2832008 	add	r2, r3, #8	; 0x8
  428620:	e2833060 	add	r3, r3, #96	; 0x60
  428624:	e884000c 	stm	r4, {r2, r3}
  428628:	e28dd00c 	add	sp, sp, #12	; 0xc
  42862c:	e8bd8030 	pop	{r4, r5, pc}
  428630:	00a5cea8 	.word	0x00a5cea8
  428634:	00003d00 	.word	0x00003d00
