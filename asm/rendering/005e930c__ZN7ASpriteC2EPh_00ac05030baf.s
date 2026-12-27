/* _ZN7ASpriteC2EPh
 * ASprite::ASprite(unsigned char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28161
 * Address: 0x005e930c  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 28161
 * Status: analysis listing
 */

005e930c <_ZN7ASpriteC2EPh>:
  5e930c:	e59f2054 	ldr	r2, [pc, #84]	; 5e9368 <_ZN7ASpriteC2EPh+0x5c>
  5e9310:	e3a03000 	mov	r3, #0	; 0x0
  5e9314:	e59fc050 	ldr	ip, [pc, #80]	; 5e936c <_ZN7ASpriteC2EPh+0x60>
  5e9318:	e08f2002 	add	r2, pc, r2
  5e931c:	e92d4010 	push	{r4, lr}
  5e9320:	e792c00c 	ldr	ip, [r2, ip]
  5e9324:	e3e0e000 	mvn	lr, #0	; 0x0
  5e9328:	e1a04000 	mov	r4, r0
  5e932c:	e580302c 	str	r3, [r0, #44]
  5e9330:	e3a02001 	mov	r2, #1	; 0x1
  5e9334:	e5803004 	str	r3, [r0, #4]
  5e9338:	e28cc008 	add	ip, ip, #8	; 0x8
  5e933c:	e580e034 	str	lr, [r0, #52]
  5e9340:	e5c02025 	strb	r2, [r0, #37]
  5e9344:	e580c000 	str	ip, [r0]
  5e9348:	e5c0300c 	strb	r3, [r0, #12]
  5e934c:	e5803010 	str	r3, [r0, #16]
  5e9350:	e5c03024 	strb	r3, [r0, #36]
  5e9354:	e5803028 	str	r3, [r0, #40]
  5e9358:	e580e030 	str	lr, [r0, #48]
  5e935c:	eb00078f 	bl	5eb1a0 <_ZN7ASprite7_setPtrEPh>
  5e9360:	e1a00004 	mov	r0, r4
  5e9364:	e8bd8010 	pop	{r4, pc}
  5e9368:	0089c18c 	.word	0x0089c18c
  5e936c:	00000e44 	.word	0x00000e44
