/* _ZN7ASpriteC1Ev
 * ASprite::ASprite()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34515
 * Address: 0x005e92b0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 34515
 * Status: analysis listing
 */

005e92b0 <_ZN7ASpriteC1Ev>:
  5e92b0:	e59f104c 	ldr	r1, [pc, #76]	; 5e9304 <_ZN7ASpriteC1Ev+0x54>
  5e92b4:	e3a02000 	mov	r2, #0	; 0x0
  5e92b8:	e59fc048 	ldr	ip, [pc, #72]	; 5e9308 <_ZN7ASpriteC1Ev+0x58>
  5e92bc:	e08f1001 	add	r1, pc, r1
  5e92c0:	e580202c 	str	r2, [r0, #44]
  5e92c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5e92c8:	e791c00c 	ldr	ip, [r1, ip]
  5e92cc:	e3e04000 	mvn	r4, #0	; 0x0
  5e92d0:	e3a01001 	mov	r1, #1	; 0x1
  5e92d4:	e28cc008 	add	ip, ip, #8	; 0x8
  5e92d8:	e5802004 	str	r2, [r0, #4]
  5e92dc:	e5804034 	str	r4, [r0, #52]
  5e92e0:	e5c01025 	strb	r1, [r0, #37]
  5e92e4:	e580c000 	str	ip, [r0]
  5e92e8:	e5c0200c 	strb	r2, [r0, #12]
  5e92ec:	e5802010 	str	r2, [r0, #16]
  5e92f0:	e5c02024 	strb	r2, [r0, #36]
  5e92f4:	e5802028 	str	r2, [r0, #40]
  5e92f8:	e5804030 	str	r4, [r0, #48]
  5e92fc:	e8bd0010 	pop	{r4}
  5e9300:	e12fff1e 	bx	lr
  5e9304:	0089c1e8 	.word	0x0089c1e8
  5e9308:	00000e44 	.word	0x00000e44
