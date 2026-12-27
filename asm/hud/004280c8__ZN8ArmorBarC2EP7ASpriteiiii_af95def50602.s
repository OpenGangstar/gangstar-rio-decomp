/* _ZN8ArmorBarC2EP7ASpriteiiii
 * ArmorBar::ArmorBar(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16572
 * Address: 0x004280c8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16572
 * Status: analysis listing
 */

004280c8 <_ZN8ArmorBarC2EP7ASpriteiiii>:
  4280c8:	e92d4030 	push	{r4, r5, lr}
  4280cc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4280d0:	e59f5040 	ldr	r5, [pc, #64]	; 428118 <_ZN8ArmorBarC2EP7ASpriteiiii+0x50>
  4280d4:	e1a04000 	mov	r4, r0
  4280d8:	e59dc018 	ldr	ip, [sp, #24]
  4280dc:	e08f5005 	add	r5, pc, r5
  4280e0:	e58dc000 	str	ip, [sp]
  4280e4:	e59dc01c 	ldr	ip, [sp, #28]
  4280e8:	e58dc004 	str	ip, [sp, #4]
  4280ec:	eb00079d 	bl	429f68 <_ZN5GaugeC2EP7ASpriteiiii>
  4280f0:	e59f3024 	ldr	r3, [pc, #36]	; 42811c <_ZN8ArmorBarC2EP7ASpriteiiii+0x54>
  4280f4:	e1a00004 	mov	r0, r4
  4280f8:	e7953003 	ldr	r3, [r5, r3]
  4280fc:	e2832080 	add	r2, r3, #128	; 0x80
  428100:	e584200c 	str	r2, [r4, #12]
  428104:	e2832008 	add	r2, r3, #8	; 0x8
  428108:	e2833060 	add	r3, r3, #96	; 0x60
  42810c:	e884000c 	stm	r4, {r2, r3}
  428110:	e28dd00c 	add	sp, sp, #12	; 0xc
  428114:	e8bd8030 	pop	{r4, r5, pc}
  428118:	00a5d3c8 	.word	0x00a5d3c8
  42811c:	00002000 	.word	0x00002000
