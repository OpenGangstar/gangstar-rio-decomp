/* _ZN7ASpriteC2Ev
 * ASprite::ASprite()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25600
 * Address: 0x005e9254  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 25600
 * Status: analysis listing
 */

005e9254 <_ZN7ASpriteC2Ev>:
  5e9254:	e59f104c 	ldr	r1, [pc, #76]	; 5e92a8 <_ZN7ASpriteC2Ev+0x54>
  5e9258:	e3a02000 	mov	r2, #0	; 0x0
  5e925c:	e59fc048 	ldr	ip, [pc, #72]	; 5e92ac <_ZN7ASpriteC2Ev+0x58>
  5e9260:	e08f1001 	add	r1, pc, r1
  5e9264:	e580202c 	str	r2, [r0, #44]
  5e9268:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5e926c:	e791c00c 	ldr	ip, [r1, ip]
  5e9270:	e3e04000 	mvn	r4, #0	; 0x0
  5e9274:	e3a01001 	mov	r1, #1	; 0x1
  5e9278:	e28cc008 	add	ip, ip, #8	; 0x8
  5e927c:	e5802004 	str	r2, [r0, #4]
  5e9280:	e5804034 	str	r4, [r0, #52]
  5e9284:	e5c01025 	strb	r1, [r0, #37]
  5e9288:	e580c000 	str	ip, [r0]
  5e928c:	e5c0200c 	strb	r2, [r0, #12]
  5e9290:	e5802010 	str	r2, [r0, #16]
  5e9294:	e5c02024 	strb	r2, [r0, #36]
  5e9298:	e5802028 	str	r2, [r0, #40]
  5e929c:	e5804030 	str	r4, [r0, #48]
  5e92a0:	e8bd0010 	pop	{r4}
  5e92a4:	e12fff1e 	bx	lr
  5e92a8:	0089c244 	.word	0x0089c244
  5e92ac:	00000e44 	.word	0x00000e44
