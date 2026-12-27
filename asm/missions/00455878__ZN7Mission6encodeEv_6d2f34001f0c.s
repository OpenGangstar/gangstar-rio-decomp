/* _ZN7Mission6encodeEv
 * Mission::encode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32783
 * Address: 0x00455878  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 32783
 * Status: analysis listing
 */

00455878 <_ZN7Mission6encodeEv>:
  455878:	e92d4030 	push	{r4, r5, lr}
  45587c:	e59fe07c 	ldr	lr, [pc, #124]	; 455900 <_ZN7Mission6encodeEv+0x88>
  455880:	e1a04000 	mov	r4, r0
  455884:	e24dd024 	sub	sp, sp, #36	; 0x24
  455888:	e08fe00e 	add	lr, pc, lr
  45588c:	e28dc004 	add	ip, sp, #4	; 0x4
  455890:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  455894:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  455898:	e89e0007 	ldm	lr, {r0, r1, r2}
  45589c:	e88c0007 	stm	ip, {r0, r1, r2}
  4558a0:	ebfc6f10 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4558a4:	e3022493 	movw	r2, #9363	; 0x2493
  4558a8:	e3492249 	movt	r2, #37449	; 0x9249
  4558ac:	e594502c 	ldr	r5, [r4, #44]
  4558b0:	e594c034 	ldr	ip, [r4, #52]
  4558b4:	e0c21092 	smull	r1, r2, r2, r0
  4558b8:	e1a03fc0 	asr	r3, r0, #31
  4558bc:	e5941038 	ldr	r1, [r4, #56]
  4558c0:	e0822000 	add	r2, r2, r0
  4558c4:	e0632142 	rsb	r2, r3, r2, asr #2
  4558c8:	e28d3020 	add	r3, sp, #32	; 0x20
  4558cc:	e0622182 	rsb	r2, r2, r2, lsl #3
  4558d0:	e0620000 	rsb	r0, r2, r0
  4558d4:	e0830100 	add	r0, r3, r0, lsl #2
  4558d8:	e510301c 	ldr	r3, [r0, #-28]
  4558dc:	e0010391 	mul	r1, r1, r3
  4558e0:	e5843004 	str	r3, [r4, #4]
  4558e4:	e0020395 	mul	r2, r5, r3
  4558e8:	e003039c 	mul	r3, ip, r3
  4558ec:	e5841010 	str	r1, [r4, #16]
  4558f0:	e5842008 	str	r2, [r4, #8]
  4558f4:	e584300c 	str	r3, [r4, #12]
  4558f8:	e28dd024 	add	sp, sp, #36	; 0x24
  4558fc:	e8bd8030 	pop	{r4, r5, pc}
  455900:	008e5294 	.word	0x008e5294
