/* _Z17InitEncryptionKeyv
 * InitEncryptionKey()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 766
 * Address: 0x00457464  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:InitEncryptionKey
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 766
 * Status: analysis listing
 */

00457464 <_Z17InitEncryptionKeyv>:
  457464:	e59f204c 	ldr	r2, [pc, #76]	; 4574b8 <_Z17InitEncryptionKeyv+0x54>
  457468:	e92d4070 	push	{r4, r5, r6, lr}
  45746c:	e08f2002 	add	r2, pc, r2
  457470:	e59f3044 	ldr	r3, [pc, #68]	; 4574bc <_Z17InitEncryptionKeyv+0x58>
  457474:	e5d22000 	ldrb	r2, [r2]
  457478:	e08f3003 	add	r3, pc, r3
  45747c:	e3520000 	cmp	r2, #0	; 0x0
  457480:	18bd8070 	popne	{r4, r5, r6, pc}
  457484:	e59f4034 	ldr	r4, [pc, #52]	; 4574c0 <_Z17InitEncryptionKeyv+0x5c>
  457488:	e7934004 	ldr	r4, [r3, r4]
  45748c:	e284500f 	add	r5, r4, #15	; 0xf
  457490:	e2444001 	sub	r4, r4, #1	; 0x1
  457494:	ebfc6813 	bl	3714e8 <lrand48@plt>
  457498:	e5e40001 	strb	r0, [r4, #1]!
  45749c:	e1540005 	cmp	r4, r5
  4574a0:	1afffffb 	bne	457494 <_Z17InitEncryptionKeyv+0x30>
  4574a4:	e59f3018 	ldr	r3, [pc, #24]	; 4574c4 <_Z17InitEncryptionKeyv+0x60>
  4574a8:	e3a02001 	mov	r2, #1	; 0x1
  4574ac:	e08f3003 	add	r3, pc, r3
  4574b0:	e5c32000 	strb	r2, [r3]
  4574b4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4574b8:	00bc866c 	.word	0x00bc866c
  4574bc:	00a2e02c 	.word	0x00a2e02c
  4574c0:	000040f0 	.word	0x000040f0
  4574c4:	00bc862c 	.word	0x00bc862c
