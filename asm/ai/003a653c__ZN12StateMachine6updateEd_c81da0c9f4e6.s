/* _ZN12StateMachine6updateEd
 * StateMachine::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29791
 * Address: 0x003a653c  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29791
 * Status: analysis listing
 */

003a653c <_ZN12StateMachine6updateEd>:
  3a653c:	e92d4070 	push	{r4, r5, r6, lr}
  3a6540:	e1c022f0 	strd	r2, [r0, #32]
  3a6544:	e5902014 	ldr	r2, [r0, #20]
  3a6548:	e5903010 	ldr	r3, [r0, #16]
  3a654c:	e1a04000 	mov	r4, r0
  3a6550:	e0631002 	rsb	r1, r3, r2
  3a6554:	e1b01121 	lsrs	r1, r1, #2
  3a6558:	08bd8070 	popeq	{r4, r5, r6, pc}
  3a655c:	e59f1090 	ldr	r1, [pc, #144]	; 3a65f4 <_ZN12StateMachine6updateEd+0xb8>
  3a6560:	e79f1001 	ldr	r1, [pc, r1]
  3a6564:	e5d11000 	ldrb	r1, [r1]
  3a6568:	e3510000 	cmp	r1, #0	; 0x0
  3a656c:	0a00000f 	beq	3a65b0 <_ZN12StateMachine6updateEd+0x74>
  3a6570:	e3a02000 	mov	r2, #0	; 0x0
  3a6574:	e1a05002 	mov	r5, r2
  3a6578:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3a657c:	e1a01004 	mov	r1, r4
  3a6580:	e2855001 	add	r5, r5, #1	; 0x1
  3a6584:	e1a00003 	mov	r0, r3
  3a6588:	e5933000 	ldr	r3, [r3]
  3a658c:	e1a0e00f 	mov	lr, pc
  3a6590:	e593f01c 	ldr	pc, [r3, #28]
  3a6594:	e5943010 	ldr	r3, [r4, #16]
  3a6598:	e5941014 	ldr	r1, [r4, #20]
  3a659c:	e1a02005 	mov	r2, r5
  3a65a0:	e0631001 	rsb	r1, r3, r1
  3a65a4:	e1550141 	cmp	r5, r1, asr #2
  3a65a8:	3afffff2 	bcc	3a6578 <_ZN12StateMachine6updateEd+0x3c>
  3a65ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a65b0:	e59f1040 	ldr	r1, [pc, #64]	; 3a65f8 <_ZN12StateMachine6updateEd+0xbc>
  3a65b4:	e79f1001 	ldr	r1, [pc, r1]
  3a65b8:	e5d11000 	ldrb	r1, [r1]
  3a65bc:	e3510000 	cmp	r1, #0	; 0x0
  3a65c0:	1affffea 	bne	3a6570 <_ZN12StateMachine6updateEd+0x34>
  3a65c4:	e59f1030 	ldr	r1, [pc, #48]	; 3a65fc <_ZN12StateMachine6updateEd+0xc0>
  3a65c8:	e79f1001 	ldr	r1, [pc, r1]
  3a65cc:	e5d11000 	ldrb	r1, [r1]
  3a65d0:	e3510000 	cmp	r1, #0	; 0x0
  3a65d4:	1affffe5 	bne	3a6570 <_ZN12StateMachine6updateEd+0x34>
  3a65d8:	e5123004 	ldr	r3, [r2, #-4]
  3a65dc:	e1a01000 	mov	r1, r0
  3a65e0:	e1a00003 	mov	r0, r3
  3a65e4:	e5933000 	ldr	r3, [r3]
  3a65e8:	e1a0e00f 	mov	lr, pc
  3a65ec:	e593f01c 	ldr	pc, [r3, #28]
  3a65f0:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a65f4:	00ae35e0 	.word	0x00ae35e0
  3a65f8:	00ae0a78 	.word	0x00ae0a78
  3a65fc:	00ae2070 	.word	0x00ae2070
