/* _ZN9HealthBarC1EP7ASpriteiiii
 * HealthBar::HealthBar(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28695
 * Address: 0x00431ab4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28695
 * Status: analysis listing
 */

00431ab4 <_ZN9HealthBarC1EP7ASpriteiiii>:
  431ab4:	e92d4030 	push	{r4, r5, lr}
  431ab8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  431abc:	e59f5040 	ldr	r5, [pc, #64]	; 431b04 <_ZN9HealthBarC1EP7ASpriteiiii+0x50>
  431ac0:	e1a04000 	mov	r4, r0
  431ac4:	e59dc018 	ldr	ip, [sp, #24]
  431ac8:	e08f5005 	add	r5, pc, r5
  431acc:	e58dc000 	str	ip, [sp]
  431ad0:	e59dc01c 	ldr	ip, [sp, #28]
  431ad4:	e58dc004 	str	ip, [sp, #4]
  431ad8:	ebffe122 	bl	429f68 <_ZN5GaugeC2EP7ASpriteiiii>
  431adc:	e59f3024 	ldr	r3, [pc, #36]	; 431b08 <_ZN9HealthBarC1EP7ASpriteiiii+0x54>
  431ae0:	e1a00004 	mov	r0, r4
  431ae4:	e7953003 	ldr	r3, [r5, r3]
  431ae8:	e2832080 	add	r2, r3, #128	; 0x80
  431aec:	e584200c 	str	r2, [r4, #12]
  431af0:	e2832008 	add	r2, r3, #8	; 0x8
  431af4:	e2833060 	add	r3, r3, #96	; 0x60
  431af8:	e884000c 	stm	r4, {r2, r3}
  431afc:	e28dd00c 	add	sp, sp, #12	; 0xc
  431b00:	e8bd8030 	pop	{r4, r5, pc}
  431b04:	00a539dc 	.word	0x00a539dc
  431b08:	00003d10 	.word	0x00003d10
