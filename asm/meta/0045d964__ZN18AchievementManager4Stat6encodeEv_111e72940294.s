/* _ZN18AchievementManager4Stat6encodeEv
 * AchievementManager::Stat::encode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12924
 * Address: 0x0045d964  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12924
 * Status: analysis listing
 */

0045d964 <_ZN18AchievementManager4Stat6encodeEv>:
  45d964:	e92d4010 	push	{r4, lr}
  45d968:	e59fe064 	ldr	lr, [pc, #100]	; 45d9d4 <_ZN18AchievementManager4Stat6encodeEv+0x70>
  45d96c:	e1a04000 	mov	r4, r0
  45d970:	e24dd020 	sub	sp, sp, #32	; 0x20
  45d974:	e08fe00e 	add	lr, pc, lr
  45d978:	e28dc004 	add	ip, sp, #4	; 0x4
  45d97c:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  45d980:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  45d984:	e89e0007 	ldm	lr, {r0, r1, r2}
  45d988:	e88c0007 	stm	ip, {r0, r1, r2}
  45d98c:	ebfc4ed5 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  45d990:	e3023493 	movw	r3, #9363	; 0x2493
  45d994:	e3493249 	movt	r3, #37449	; 0x9249
  45d998:	e5942014 	ldr	r2, [r4, #20]
  45d99c:	e0c3c093 	smull	ip, r3, r3, r0
  45d9a0:	e1a01fc0 	asr	r1, r0, #31
  45d9a4:	e0833000 	add	r3, r3, r0
  45d9a8:	e0613143 	rsb	r3, r1, r3, asr #2
  45d9ac:	e0633183 	rsb	r3, r3, r3, lsl #3
  45d9b0:	e0630000 	rsb	r0, r3, r0
  45d9b4:	e28d3020 	add	r3, sp, #32	; 0x20
  45d9b8:	e0830100 	add	r0, r3, r0, lsl #2
  45d9bc:	e510301c 	ldr	r3, [r0, #-28]
  45d9c0:	e0020392 	mul	r2, r2, r3
  45d9c4:	e584300c 	str	r3, [r4, #12]
  45d9c8:	e5842010 	str	r2, [r4, #16]
  45d9cc:	e28dd020 	add	sp, sp, #32	; 0x20
  45d9d0:	e8bd8010 	pop	{r4, pc}
  45d9d4:	008dd1c4 	.word	0x008dd1c4
