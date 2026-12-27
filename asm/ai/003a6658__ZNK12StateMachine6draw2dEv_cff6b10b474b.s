/* _ZNK12StateMachine6draw2dEv
 * StateMachine::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8116
 * Address: 0x003a6658  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8116
 * Status: analysis listing
 */

003a6658 <_ZNK12StateMachine6draw2dEv>:
  3a6658:	e92d4010 	push	{r4, lr}
  3a665c:	e5903014 	ldr	r3, [r0, #20]
  3a6660:	e5902010 	ldr	r2, [r0, #16]
  3a6664:	e1a04000 	mov	r4, r0
  3a6668:	e0622003 	rsb	r2, r2, r3
  3a666c:	e1b02122 	lsrs	r2, r2, #2
  3a6670:	08bd8010 	popeq	{r4, pc}
  3a6674:	e3a02001 	mov	r2, #1	; 0x1
  3a6678:	e5c0202c 	strb	r2, [r0, #44]
  3a667c:	e5133004 	ldr	r3, [r3, #-4]
  3a6680:	e1a01000 	mov	r1, r0
  3a6684:	e1a00003 	mov	r0, r3
  3a6688:	e5933000 	ldr	r3, [r3]
  3a668c:	e1a0e00f 	mov	lr, pc
  3a6690:	e593f024 	ldr	pc, [r3, #36]
  3a6694:	e3a03000 	mov	r3, #0	; 0x0
  3a6698:	e5c4302c 	strb	r3, [r4, #44]
  3a669c:	e8bd8010 	pop	{r4, pc}
