/* _ZN6Skills6encodeEv
 * Skills::encode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3486
 * Address: 0x004c8b40  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3486
 * Status: analysis listing
 */

004c8b40 <_ZN6Skills6encodeEv>:
  4c8b40:	e92d4010 	push	{r4, lr}
  4c8b44:	e59fe064 	ldr	lr, [pc, #100]	; 4c8bb0 <_ZN6Skills6encodeEv+0x70>
  4c8b48:	e1a04000 	mov	r4, r0
  4c8b4c:	e24dd020 	sub	sp, sp, #32	; 0x20
  4c8b50:	e08fe00e 	add	lr, pc, lr
  4c8b54:	e28dc004 	add	ip, sp, #4	; 0x4
  4c8b58:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  4c8b5c:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4c8b60:	e89e0007 	ldm	lr, {r0, r1, r2}
  4c8b64:	e88c0007 	stm	ip, {r0, r1, r2}
  4c8b68:	ebfaa25e 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4c8b6c:	e3023493 	movw	r3, #9363	; 0x2493
  4c8b70:	e3493249 	movt	r3, #37449	; 0x9249
  4c8b74:	e1d422b0 	ldrh	r2, [r4, #32]
  4c8b78:	e0c3c093 	smull	ip, r3, r3, r0
  4c8b7c:	e1a01fc0 	asr	r1, r0, #31
  4c8b80:	e0833000 	add	r3, r3, r0
  4c8b84:	e0613143 	rsb	r3, r1, r3, asr #2
  4c8b88:	e0633183 	rsb	r3, r3, r3, lsl #3
  4c8b8c:	e0630000 	rsb	r0, r3, r0
  4c8b90:	e28d3020 	add	r3, sp, #32	; 0x20
  4c8b94:	e0830100 	add	r0, r3, r0, lsl #2
  4c8b98:	e510301c 	ldr	r3, [r0, #-28]
  4c8b9c:	e0020392 	mul	r2, r2, r3
  4c8ba0:	e5843024 	str	r3, [r4, #36]
  4c8ba4:	e5842028 	str	r2, [r4, #40]
  4c8ba8:	e28dd020 	add	sp, sp, #32	; 0x20
  4c8bac:	e8bd8010 	pop	{r4, pc}
  4c8bb0:	0087c4d8 	.word	0x0087c4d8
