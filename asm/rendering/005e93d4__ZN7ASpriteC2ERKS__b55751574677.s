/* _ZN7ASpriteC2ERKS_
 * ASprite::ASprite(ASprite const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29514
 * Address: 0x005e93d4  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 29514
 * Status: analysis listing
 */

005e93d4 <_ZN7ASpriteC2ERKS_>:
  5e93d4:	e59fc054 	ldr	ip, [pc, #84]	; 5e9430 <_ZN7ASpriteC2ERKS_+0x5c>
  5e93d8:	e3a02000 	mov	r2, #0	; 0x0
  5e93dc:	e92d0030 	push	{r4, r5}
  5e93e0:	e59f404c 	ldr	r4, [pc, #76]	; 5e9434 <_ZN7ASpriteC2ERKS_+0x60>
  5e93e4:	e08fc00c 	add	ip, pc, ip
  5e93e8:	e5802004 	str	r2, [r0, #4]
  5e93ec:	e3e05000 	mvn	r5, #0	; 0x0
  5e93f0:	e580202c 	str	r2, [r0, #44]
  5e93f4:	e79c4004 	ldr	r4, [ip, r4]
  5e93f8:	e3a0c001 	mov	ip, #1	; 0x1
  5e93fc:	e5805034 	str	r5, [r0, #52]
  5e9400:	e5c0c025 	strb	ip, [r0, #37]
  5e9404:	e2844008 	add	r4, r4, #8	; 0x8
  5e9408:	e5c0200c 	strb	r2, [r0, #12]
  5e940c:	e5804000 	str	r4, [r0]
  5e9410:	e5802010 	str	r2, [r0, #16]
  5e9414:	e5c02024 	strb	r2, [r0, #36]
  5e9418:	e5802028 	str	r2, [r0, #40]
  5e941c:	e5805030 	str	r5, [r0, #48]
  5e9420:	e5912004 	ldr	r2, [r1, #4]
  5e9424:	e5802004 	str	r2, [r0, #4]
  5e9428:	e8bd0030 	pop	{r4, r5}
  5e942c:	e12fff1e 	bx	lr
  5e9430:	0089c0c0 	.word	0x0089c0c0
  5e9434:	00000e44 	.word	0x00000e44
