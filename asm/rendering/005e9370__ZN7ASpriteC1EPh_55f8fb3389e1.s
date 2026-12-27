/* _ZN7ASpriteC1EPh
 * ASprite::ASprite(unsigned char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11731
 * Address: 0x005e9370  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 11731
 * Status: analysis listing
 */

005e9370 <_ZN7ASpriteC1EPh>:
  5e9370:	e59f2054 	ldr	r2, [pc, #84]	; 5e93cc <_ZN7ASpriteC1EPh+0x5c>
  5e9374:	e3a03000 	mov	r3, #0	; 0x0
  5e9378:	e59fc050 	ldr	ip, [pc, #80]	; 5e93d0 <_ZN7ASpriteC1EPh+0x60>
  5e937c:	e08f2002 	add	r2, pc, r2
  5e9380:	e92d4010 	push	{r4, lr}
  5e9384:	e792c00c 	ldr	ip, [r2, ip]
  5e9388:	e3e0e000 	mvn	lr, #0	; 0x0
  5e938c:	e1a04000 	mov	r4, r0
  5e9390:	e580302c 	str	r3, [r0, #44]
  5e9394:	e3a02001 	mov	r2, #1	; 0x1
  5e9398:	e5803004 	str	r3, [r0, #4]
  5e939c:	e28cc008 	add	ip, ip, #8	; 0x8
  5e93a0:	e580e034 	str	lr, [r0, #52]
  5e93a4:	e5c02025 	strb	r2, [r0, #37]
  5e93a8:	e580c000 	str	ip, [r0]
  5e93ac:	e5c0300c 	strb	r3, [r0, #12]
  5e93b0:	e5803010 	str	r3, [r0, #16]
  5e93b4:	e5c03024 	strb	r3, [r0, #36]
  5e93b8:	e5803028 	str	r3, [r0, #40]
  5e93bc:	e580e030 	str	lr, [r0, #48]
  5e93c0:	eb000776 	bl	5eb1a0 <_ZN7ASprite7_setPtrEPh>
  5e93c4:	e1a00004 	mov	r0, r4
  5e93c8:	e8bd8010 	pop	{r4, pc}
  5e93cc:	0089c128 	.word	0x0089c128
  5e93d0:	00000e44 	.word	0x00000e44
