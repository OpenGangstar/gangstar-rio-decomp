/* _ZN13AbsorbtionBarC1EP7ASpriteiiii
 * AbsorbtionBar::AbsorbtionBar(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18723
 * Address: 0x0042713c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:AbsorbtionBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18723
 * Status: analysis listing
 */

0042713c <_ZN13AbsorbtionBarC1EP7ASpriteiiii>:
  42713c:	e92d4030 	push	{r4, r5, lr}
  427140:	e24dd00c 	sub	sp, sp, #12	; 0xc
  427144:	e59f5040 	ldr	r5, [pc, #64]	; 42718c <_ZN13AbsorbtionBarC1EP7ASpriteiiii+0x50>
  427148:	e1a04000 	mov	r4, r0
  42714c:	e59dc018 	ldr	ip, [sp, #24]
  427150:	e08f5005 	add	r5, pc, r5
  427154:	e58dc000 	str	ip, [sp]
  427158:	e59dc01c 	ldr	ip, [sp, #28]
  42715c:	e58dc004 	str	ip, [sp, #4]
  427160:	eb000b80 	bl	429f68 <_ZN5GaugeC2EP7ASpriteiiii>
  427164:	e59f3024 	ldr	r3, [pc, #36]	; 427190 <_ZN13AbsorbtionBarC1EP7ASpriteiiii+0x54>
  427168:	e1a00004 	mov	r0, r4
  42716c:	e7953003 	ldr	r3, [r5, r3]
  427170:	e2832080 	add	r2, r3, #128	; 0x80
  427174:	e584200c 	str	r2, [r4, #12]
  427178:	e2832008 	add	r2, r3, #8	; 0x8
  42717c:	e2833060 	add	r3, r3, #96	; 0x60
  427180:	e884000c 	stm	r4, {r2, r3}
  427184:	e28dd00c 	add	sp, sp, #12	; 0xc
  427188:	e8bd8030 	pop	{r4, r5, pc}
  42718c:	00a5e354 	.word	0x00a5e354
  427190:	00003364 	.word	0x00003364
