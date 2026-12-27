/* _ZNK12StateMachine4drawEv
 * StateMachine::draw() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4056
 * Address: 0x003a6608  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4056
 * Status: analysis listing
 */

003a6608 <_ZNK12StateMachine4drawEv>:
  3a6608:	e92d4010 	push	{r4, lr}
  3a660c:	e5903014 	ldr	r3, [r0, #20]
  3a6610:	e5902010 	ldr	r2, [r0, #16]
  3a6614:	e1a04000 	mov	r4, r0
  3a6618:	e0622003 	rsb	r2, r2, r3
  3a661c:	e1b02122 	lsrs	r2, r2, #2
  3a6620:	08bd8010 	popeq	{r4, pc}
  3a6624:	e3a02001 	mov	r2, #1	; 0x1
  3a6628:	e5c0202c 	strb	r2, [r0, #44]
  3a662c:	e5133004 	ldr	r3, [r3, #-4]
  3a6630:	e1a01000 	mov	r1, r0
  3a6634:	e1a00003 	mov	r0, r3
  3a6638:	e5933000 	ldr	r3, [r3]
  3a663c:	e1a0e00f 	mov	lr, pc
  3a6640:	e593f020 	ldr	pc, [r3, #32]
  3a6644:	e3a03000 	mov	r3, #0	; 0x0
  3a6648:	e5c4302c 	strb	r3, [r4, #44]
  3a664c:	e8bd8010 	pop	{r4, pc}
