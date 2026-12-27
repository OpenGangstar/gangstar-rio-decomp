/* _ZN13AbsorbtionBarC2EP7ASpriteiiii
 * AbsorbtionBar::AbsorbtionBar(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25530
 * Address: 0x004270e4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:AbsorbtionBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25530
 * Status: analysis listing
 */

004270e4 <_ZN13AbsorbtionBarC2EP7ASpriteiiii>:
  4270e4:	e92d4030 	push	{r4, r5, lr}
  4270e8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4270ec:	e59f5040 	ldr	r5, [pc, #64]	; 427134 <_ZN13AbsorbtionBarC2EP7ASpriteiiii+0x50>
  4270f0:	e1a04000 	mov	r4, r0
  4270f4:	e59dc018 	ldr	ip, [sp, #24]
  4270f8:	e08f5005 	add	r5, pc, r5
  4270fc:	e58dc000 	str	ip, [sp]
  427100:	e59dc01c 	ldr	ip, [sp, #28]
  427104:	e58dc004 	str	ip, [sp, #4]
  427108:	eb000b96 	bl	429f68 <_ZN5GaugeC2EP7ASpriteiiii>
  42710c:	e59f3024 	ldr	r3, [pc, #36]	; 427138 <_ZN13AbsorbtionBarC2EP7ASpriteiiii+0x54>
  427110:	e1a00004 	mov	r0, r4
  427114:	e7953003 	ldr	r3, [r5, r3]
  427118:	e2832080 	add	r2, r3, #128	; 0x80
  42711c:	e584200c 	str	r2, [r4, #12]
  427120:	e2832008 	add	r2, r3, #8	; 0x8
  427124:	e2833060 	add	r3, r3, #96	; 0x60
  427128:	e884000c 	stm	r4, {r2, r3}
  42712c:	e28dd00c 	add	sp, sp, #12	; 0xc
  427130:	e8bd8030 	pop	{r4, r5, pc}
  427134:	00a5e3ac 	.word	0x00a5e3ac
  427138:	00003364 	.word	0x00003364
