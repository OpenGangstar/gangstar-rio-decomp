/* _ZN14ConsumableItem6encodeEv
 * ConsumableItem::encode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8455
 * Address: 0x00486e38  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8455
 * Status: analysis listing
 */

00486e38 <_ZN14ConsumableItem6encodeEv>:
  486e38:	e92d4010 	push	{r4, lr}
  486e3c:	e59fe064 	ldr	lr, [pc, #100]	; 486ea8 <_ZN14ConsumableItem6encodeEv+0x70>
  486e40:	e1a04000 	mov	r4, r0
  486e44:	e24dd020 	sub	sp, sp, #32	; 0x20
  486e48:	e08fe00e 	add	lr, pc, lr
  486e4c:	e28dc004 	add	ip, sp, #4	; 0x4
  486e50:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  486e54:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  486e58:	e89e0007 	ldm	lr, {r0, r1, r2}
  486e5c:	e88c0007 	stm	ip, {r0, r1, r2}
  486e60:	ebfba9a0 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  486e64:	e3023493 	movw	r3, #9363	; 0x2493
  486e68:	e3493249 	movt	r3, #37449	; 0x9249
  486e6c:	e5942010 	ldr	r2, [r4, #16]
  486e70:	e0c3c093 	smull	ip, r3, r3, r0
  486e74:	e1a01fc0 	asr	r1, r0, #31
  486e78:	e0833000 	add	r3, r3, r0
  486e7c:	e0613143 	rsb	r3, r1, r3, asr #2
  486e80:	e0633183 	rsb	r3, r3, r3, lsl #3
  486e84:	e0630000 	rsb	r0, r3, r0
  486e88:	e28d3020 	add	r3, sp, #32	; 0x20
  486e8c:	e0830100 	add	r0, r3, r0, lsl #2
  486e90:	e510301c 	ldr	r3, [r0, #-28]
  486e94:	e0020392 	mul	r2, r2, r3
  486e98:	e5843004 	str	r3, [r4, #4]
  486e9c:	e5842008 	str	r2, [r4, #8]
  486ea0:	e28dd020 	add	sp, sp, #32	; 0x20
  486ea4:	e8bd8010 	pop	{r4, pc}
  486ea8:	008b2768 	.word	0x008b2768
