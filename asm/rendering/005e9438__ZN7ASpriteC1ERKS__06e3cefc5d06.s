/* _ZN7ASpriteC1ERKS_
 * ASprite::ASprite(ASprite const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21660
 * Address: 0x005e9438  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 21660
 * Status: analysis listing
 */

005e9438 <_ZN7ASpriteC1ERKS_>:
  5e9438:	e59fc054 	ldr	ip, [pc, #84]	; 5e9494 <_ZN7ASpriteC1ERKS_+0x5c>
  5e943c:	e3a02000 	mov	r2, #0	; 0x0
  5e9440:	e92d0030 	push	{r4, r5}
  5e9444:	e59f404c 	ldr	r4, [pc, #76]	; 5e9498 <_ZN7ASpriteC1ERKS_+0x60>
  5e9448:	e08fc00c 	add	ip, pc, ip
  5e944c:	e5802004 	str	r2, [r0, #4]
  5e9450:	e3e05000 	mvn	r5, #0	; 0x0
  5e9454:	e580202c 	str	r2, [r0, #44]
  5e9458:	e79c4004 	ldr	r4, [ip, r4]
  5e945c:	e3a0c001 	mov	ip, #1	; 0x1
  5e9460:	e5805034 	str	r5, [r0, #52]
  5e9464:	e5c0c025 	strb	ip, [r0, #37]
  5e9468:	e2844008 	add	r4, r4, #8	; 0x8
  5e946c:	e5c0200c 	strb	r2, [r0, #12]
  5e9470:	e5804000 	str	r4, [r0]
  5e9474:	e5802010 	str	r2, [r0, #16]
  5e9478:	e5c02024 	strb	r2, [r0, #36]
  5e947c:	e5802028 	str	r2, [r0, #40]
  5e9480:	e5805030 	str	r5, [r0, #48]
  5e9484:	e5912004 	ldr	r2, [r1, #4]
  5e9488:	e5802004 	str	r2, [r0, #4]
  5e948c:	e8bd0030 	pop	{r4, r5}
  5e9490:	e12fff1e 	bx	lr
  5e9494:	0089c05c 	.word	0x0089c05c
  5e9498:	00000e44 	.word	0x00000e44
