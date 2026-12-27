/* _ZN8ArmorBarC1EP7ASpriteiiii
 * ArmorBar::ArmorBar(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5588
 * Address: 0x00428120  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5588
 * Status: analysis listing
 */

00428120 <_ZN8ArmorBarC1EP7ASpriteiiii>:
  428120:	e92d4030 	push	{r4, r5, lr}
  428124:	e24dd00c 	sub	sp, sp, #12	; 0xc
  428128:	e59f5040 	ldr	r5, [pc, #64]	; 428170 <_ZN8ArmorBarC1EP7ASpriteiiii+0x50>
  42812c:	e1a04000 	mov	r4, r0
  428130:	e59dc018 	ldr	ip, [sp, #24]
  428134:	e08f5005 	add	r5, pc, r5
  428138:	e58dc000 	str	ip, [sp]
  42813c:	e59dc01c 	ldr	ip, [sp, #28]
  428140:	e58dc004 	str	ip, [sp, #4]
  428144:	eb000787 	bl	429f68 <_ZN5GaugeC2EP7ASpriteiiii>
  428148:	e59f3024 	ldr	r3, [pc, #36]	; 428174 <_ZN8ArmorBarC1EP7ASpriteiiii+0x54>
  42814c:	e1a00004 	mov	r0, r4
  428150:	e7953003 	ldr	r3, [r5, r3]
  428154:	e2832080 	add	r2, r3, #128	; 0x80
  428158:	e584200c 	str	r2, [r4, #12]
  42815c:	e2832008 	add	r2, r3, #8	; 0x8
  428160:	e2833060 	add	r3, r3, #96	; 0x60
  428164:	e884000c 	stm	r4, {r2, r3}
  428168:	e28dd00c 	add	sp, sp, #12	; 0xc
  42816c:	e8bd8030 	pop	{r4, r5, pc}
  428170:	00a5d370 	.word	0x00a5d370
  428174:	00002000 	.word	0x00002000
