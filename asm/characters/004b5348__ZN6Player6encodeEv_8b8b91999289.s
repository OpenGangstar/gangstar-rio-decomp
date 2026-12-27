/* _ZN6Player6encodeEv
 * Player::encode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15994
 * Address: 0x004b5348  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 15994
 * Status: analysis listing
 */

004b5348 <_ZN6Player6encodeEv>:
  4b5348:	e92d4030 	push	{r4, r5, lr}
  4b534c:	e59fe07c 	ldr	lr, [pc, #124]	; 4b53d0 <_ZN6Player6encodeEv+0x88>
  4b5350:	e1a04000 	mov	r4, r0
  4b5354:	e24dd024 	sub	sp, sp, #36	; 0x24
  4b5358:	e08fe00e 	add	lr, pc, lr
  4b535c:	e28dc004 	add	ip, sp, #4	; 0x4
  4b5360:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  4b5364:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4b5368:	e89e0007 	ldm	lr, {r0, r1, r2}
  4b536c:	e88c0007 	stm	ip, {r0, r1, r2}
  4b5370:	ebfaf05c 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4b5374:	e3022493 	movw	r2, #9363	; 0x2493
  4b5378:	e3492249 	movt	r2, #37449	; 0x9249
  4b537c:	e5945c10 	ldr	r5, [r4, #3088]
  4b5380:	e594cc18 	ldr	ip, [r4, #3096]
  4b5384:	e0c21092 	smull	r1, r2, r2, r0
  4b5388:	e1a03fc0 	asr	r3, r0, #31
  4b538c:	e5941b3c 	ldr	r1, [r4, #2876]
  4b5390:	e0822000 	add	r2, r2, r0
  4b5394:	e0632142 	rsb	r2, r3, r2, asr #2
  4b5398:	e28d3020 	add	r3, sp, #32	; 0x20
  4b539c:	e0622182 	rsb	r2, r2, r2, lsl #3
  4b53a0:	e0620000 	rsb	r0, r2, r0
  4b53a4:	e0830100 	add	r0, r3, r0, lsl #2
  4b53a8:	e510301c 	ldr	r3, [r0, #-28]
  4b53ac:	e0010391 	mul	r1, r1, r3
  4b53b0:	e5843b74 	str	r3, [r4, #2932]
  4b53b4:	e0020395 	mul	r2, r5, r3
  4b53b8:	e003039c 	mul	r3, ip, r3
  4b53bc:	e5841b80 	str	r1, [r4, #2944]
  4b53c0:	e5842b78 	str	r2, [r4, #2936]
  4b53c4:	e5843b7c 	str	r3, [r4, #2940]
  4b53c8:	e28dd024 	add	sp, sp, #36	; 0x24
  4b53cc:	e8bd8030 	pop	{r4, r5, pc}
  4b53d0:	0088fd74 	.word	0x0088fd74
