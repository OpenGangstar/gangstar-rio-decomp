/* _ZN12StateMachine8popStateEv
 * StateMachine::popState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6004
 * Address: 0x003a6400  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6004
 * Status: analysis listing
 */

003a6400 <_ZN12StateMachine8popStateEv>:
  3a6400:	e92d4010 	push	{r4, lr}
  3a6404:	e5903014 	ldr	r3, [r0, #20]
  3a6408:	e5902010 	ldr	r2, [r0, #16]
  3a640c:	e1a04000 	mov	r4, r0
  3a6410:	e0622003 	rsb	r2, r2, r3
  3a6414:	e1b02122 	lsrs	r2, r2, #2
  3a6418:	08bd8010 	popeq	{r4, pc}
  3a641c:	e5133004 	ldr	r3, [r3, #-4]
  3a6420:	e1a01000 	mov	r1, r0
  3a6424:	e1a00003 	mov	r0, r3
  3a6428:	e5933000 	ldr	r3, [r3]
  3a642c:	e1a0e00f 	mov	lr, pc
  3a6430:	e593f010 	ldr	pc, [r3, #16]
  3a6434:	e5943014 	ldr	r3, [r4, #20]
  3a6438:	e2432004 	sub	r2, r3, #4	; 0x4
  3a643c:	e5133004 	ldr	r3, [r3, #-4]
  3a6440:	e3530000 	cmp	r3, #0	; 0x0
  3a6444:	0a000005 	beq	3a6460 <_ZN12StateMachine8popStateEv+0x60>
  3a6448:	e1a00003 	mov	r0, r3
  3a644c:	e5933000 	ldr	r3, [r3]
  3a6450:	e1a0e00f 	mov	lr, pc
  3a6454:	e593f004 	ldr	pc, [r3, #4]
  3a6458:	e5942014 	ldr	r2, [r4, #20]
  3a645c:	e2422004 	sub	r2, r2, #4	; 0x4
  3a6460:	e5943010 	ldr	r3, [r4, #16]
  3a6464:	e5842014 	str	r2, [r4, #20]
  3a6468:	e0633002 	rsb	r3, r3, r2
  3a646c:	e1b03123 	lsrs	r3, r3, #2
  3a6470:	08bd8010 	popeq	{r4, pc}
  3a6474:	e5123004 	ldr	r3, [r2, #-4]
  3a6478:	e1a01004 	mov	r1, r4
  3a647c:	e1a00003 	mov	r0, r3
  3a6480:	e5933000 	ldr	r3, [r3]
  3a6484:	e1a0e00f 	mov	lr, pc
  3a6488:	e593f018 	ldr	pc, [r3, #24]
  3a648c:	e8bd8010 	pop	{r4, pc}
