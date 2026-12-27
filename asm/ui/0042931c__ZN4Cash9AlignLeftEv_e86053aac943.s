/* _ZN4Cash9AlignLeftEv
 * Cash::AlignLeft()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12612
 * Address: 0x0042931c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12612
 * Status: analysis listing
 */

0042931c <_ZN4Cash9AlignLeftEv>:
  42931c:	e92d4010 	push	{r4, lr}
  429320:	e3a03001 	mov	r3, #1	; 0x1
  429324:	e5c03088 	strb	r3, [r0, #136]
  429328:	e24dd008 	sub	sp, sp, #8	; 0x8
  42932c:	e59f302c 	ldr	r3, [pc, #44]	; 429360 <_ZN4Cash9AlignLeftEv+0x44>
  429330:	e1a04000 	mov	r4, r0
  429334:	e1a0200d 	mov	r2, sp
  429338:	e28d1004 	add	r1, sp, #4	; 0x4
  42933c:	e79f3003 	ldr	r3, [pc, r3]
  429340:	e5930000 	ldr	r0, [r3]
  429344:	ebfdbec7 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  429348:	e5943080 	ldr	r3, [r4, #128]
  42934c:	e59d2004 	ldr	r2, [sp, #4]
  429350:	e0633002 	rsb	r3, r3, r2
  429354:	e5843080 	str	r3, [r4, #128]
  429358:	e28dd008 	add	sp, sp, #8	; 0x8
  42935c:	e8bd8010 	pop	{r4, pc}
  429360:	00a60948 	.word	0x00a60948
