/* _ZN6CarBarC1EP7ASpriteiii
 * CarBar::CarBar(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22288
 * Address: 0x00428638  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CarBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22288
 * Status: analysis listing
 */

00428638 <_ZN6CarBarC1EP7ASpriteiii>:
  428638:	e92d4030 	push	{r4, r5, lr}
  42863c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  428640:	e3e0c000 	mvn	ip, #0	; 0x0
  428644:	e59f503c 	ldr	r5, [pc, #60]	; 428688 <_ZN6CarBarC1EP7ASpriteiii+0x50>
  428648:	e58dc004 	str	ip, [sp, #4]
  42864c:	e1a04000 	mov	r4, r0
  428650:	e59dc018 	ldr	ip, [sp, #24]
  428654:	e08f5005 	add	r5, pc, r5
  428658:	e58dc000 	str	ip, [sp]
  42865c:	eb000641 	bl	429f68 <_ZN5GaugeC2EP7ASpriteiiii>
  428660:	e59f3024 	ldr	r3, [pc, #36]	; 42868c <_ZN6CarBarC1EP7ASpriteiii+0x54>
  428664:	e1a00004 	mov	r0, r4
  428668:	e7953003 	ldr	r3, [r5, r3]
  42866c:	e2832080 	add	r2, r3, #128	; 0x80
  428670:	e584200c 	str	r2, [r4, #12]
  428674:	e2832008 	add	r2, r3, #8	; 0x8
  428678:	e2833060 	add	r3, r3, #96	; 0x60
  42867c:	e884000c 	stm	r4, {r2, r3}
  428680:	e28dd00c 	add	sp, sp, #12	; 0xc
  428684:	e8bd8030 	pop	{r4, r5, pc}
  428688:	00a5ce50 	.word	0x00a5ce50
  42868c:	00003d00 	.word	0x00003d00
