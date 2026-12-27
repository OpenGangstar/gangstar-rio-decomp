/* _ZN8SpyGaugeC2EP7ASpriteiiiii
 * SpyGauge::SpyGauge(ASprite*, int, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34024
 * Address: 0x0043b4f0  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SpyGauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34024
 * Status: analysis listing
 */

0043b4f0 <_ZN8SpyGaugeC2EP7ASpriteiiiii>:
  43b4f0:	e92d4070 	push	{r4, r5, r6, lr}
  43b4f4:	e24dd008 	sub	sp, sp, #8	; 0x8
  43b4f8:	e1a04000 	mov	r4, r0
  43b4fc:	e1a06003 	mov	r6, r3
  43b500:	e59dc018 	ldr	ip, [sp, #24]
  43b504:	e59f504c 	ldr	r5, [pc, #76]	; 43b558 <_ZN8SpyGaugeC2EP7ASpriteiiiii+0x68>
  43b508:	e58dc000 	str	ip, [sp]
  43b50c:	e3e0c000 	mvn	ip, #0	; 0x0
  43b510:	e58dc004 	str	ip, [sp, #4]
  43b514:	ebffba93 	bl	429f68 <_ZN5GaugeC2EP7ASpriteiiii>
  43b518:	e59d201c 	ldr	r2, [sp, #28]
  43b51c:	e08f5005 	add	r5, pc, r5
  43b520:	e59f3034 	ldr	r3, [pc, #52]	; 43b55c <_ZN8SpyGaugeC2EP7ASpriteiiiii+0x6c>
  43b524:	e1a00004 	mov	r0, r4
  43b528:	e58420cc 	str	r2, [r4, #204]
  43b52c:	e59d2020 	ldr	r2, [sp, #32]
  43b530:	e7953003 	ldr	r3, [r5, r3]
  43b534:	e58460d4 	str	r6, [r4, #212]
  43b538:	e58420d0 	str	r2, [r4, #208]
  43b53c:	e2832080 	add	r2, r3, #128	; 0x80
  43b540:	e584200c 	str	r2, [r4, #12]
  43b544:	e2832008 	add	r2, r3, #8	; 0x8
  43b548:	e2833060 	add	r3, r3, #96	; 0x60
  43b54c:	e884000c 	stm	r4, {r2, r3}
  43b550:	e28dd008 	add	sp, sp, #8	; 0x8
  43b554:	e8bd8070 	pop	{r4, r5, r6, pc}
  43b558:	00a49f88 	.word	0x00a49f88
  43b55c:	00004224 	.word	0x00004224
