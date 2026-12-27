/* _ZN8SpyGaugeC1EP7ASpriteiiiii
 * SpyGauge::SpyGauge(ASprite*, int, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15620
 * Address: 0x0043b560  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SpyGauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15620
 * Status: analysis listing
 */

0043b560 <_ZN8SpyGaugeC1EP7ASpriteiiiii>:
  43b560:	e92d4070 	push	{r4, r5, r6, lr}
  43b564:	e24dd008 	sub	sp, sp, #8	; 0x8
  43b568:	e1a04000 	mov	r4, r0
  43b56c:	e1a06003 	mov	r6, r3
  43b570:	e59dc018 	ldr	ip, [sp, #24]
  43b574:	e59f504c 	ldr	r5, [pc, #76]	; 43b5c8 <_ZN8SpyGaugeC1EP7ASpriteiiiii+0x68>
  43b578:	e58dc000 	str	ip, [sp]
  43b57c:	e3e0c000 	mvn	ip, #0	; 0x0
  43b580:	e58dc004 	str	ip, [sp, #4]
  43b584:	ebffba77 	bl	429f68 <_ZN5GaugeC2EP7ASpriteiiii>
  43b588:	e59d201c 	ldr	r2, [sp, #28]
  43b58c:	e08f5005 	add	r5, pc, r5
  43b590:	e59f3034 	ldr	r3, [pc, #52]	; 43b5cc <_ZN8SpyGaugeC1EP7ASpriteiiiii+0x6c>
  43b594:	e1a00004 	mov	r0, r4
  43b598:	e58420cc 	str	r2, [r4, #204]
  43b59c:	e59d2020 	ldr	r2, [sp, #32]
  43b5a0:	e7953003 	ldr	r3, [r5, r3]
  43b5a4:	e58460d4 	str	r6, [r4, #212]
  43b5a8:	e58420d0 	str	r2, [r4, #208]
  43b5ac:	e2832080 	add	r2, r3, #128	; 0x80
  43b5b0:	e584200c 	str	r2, [r4, #12]
  43b5b4:	e2832008 	add	r2, r3, #8	; 0x8
  43b5b8:	e2833060 	add	r3, r3, #96	; 0x60
  43b5bc:	e884000c 	stm	r4, {r2, r3}
  43b5c0:	e28dd008 	add	sp, sp, #8	; 0x8
  43b5c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  43b5c8:	00a49f18 	.word	0x00a49f18
  43b5cc:	00004224 	.word	0x00004224
