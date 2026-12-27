/* _ZN4Race6encodeEv
 * Race::encode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28307
 * Address: 0x004573f0  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28307
 * Status: analysis listing
 */

004573f0 <_ZN4Race6encodeEv>:
  4573f0:	e92d4010 	push	{r4, lr}
  4573f4:	e59fe064 	ldr	lr, [pc, #100]	; 457460 <_ZN4Race6encodeEv+0x70>
  4573f8:	e1a04000 	mov	r4, r0
  4573fc:	e24dd020 	sub	sp, sp, #32	; 0x20
  457400:	e08fe00e 	add	lr, pc, lr
  457404:	e28dc004 	add	ip, sp, #4	; 0x4
  457408:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  45740c:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  457410:	e89e0007 	ldm	lr, {r0, r1, r2}
  457414:	e88c0007 	stm	ip, {r0, r1, r2}
  457418:	ebfc6832 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  45741c:	e3023493 	movw	r3, #9363	; 0x2493
  457420:	e3493249 	movt	r3, #37449	; 0x9249
  457424:	e5942028 	ldr	r2, [r4, #40]
  457428:	e0c3c093 	smull	ip, r3, r3, r0
  45742c:	e1a01fc0 	asr	r1, r0, #31
  457430:	e0833000 	add	r3, r3, r0
  457434:	e0613143 	rsb	r3, r1, r3, asr #2
  457438:	e0633183 	rsb	r3, r3, r3, lsl #3
  45743c:	e0630000 	rsb	r0, r3, r0
  457440:	e28d3020 	add	r3, sp, #32	; 0x20
  457444:	e0830100 	add	r0, r3, r0, lsl #2
  457448:	e510301c 	ldr	r3, [r0, #-28]
  45744c:	e0020392 	mul	r2, r2, r3
  457450:	e584302c 	str	r3, [r4, #44]
  457454:	e5842030 	str	r2, [r4, #48]
  457458:	e28dd020 	add	sp, sp, #32	; 0x20
  45745c:	e8bd8010 	pop	{r4, pc}
  457460:	008e23e4 	.word	0x008e23e4
