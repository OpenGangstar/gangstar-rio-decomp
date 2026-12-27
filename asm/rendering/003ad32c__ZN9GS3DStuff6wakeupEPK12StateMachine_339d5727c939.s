/* _ZN9GS3DStuff6wakeupEPK12StateMachine
 * GS3DStuff::wakeup(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5556
 * Address: 0x003ad32c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 5556
 * Status: analysis listing
 */

003ad32c <_ZN9GS3DStuff6wakeupEPK12StateMachine>:
  3ad32c:	e59f204c 	ldr	r2, [pc, #76]	; 3ad380 <_ZN9GS3DStuff6wakeupEPK12StateMachine+0x54>
  3ad330:	e3073abc 	movw	r3, #31420	; 0x7abc
  3ad334:	e92d4010 	push	{r4, lr}
  3ad338:	e79f2002 	ldr	r2, [pc, r2]
  3ad33c:	e3403001 	movt	r3, #1	; 0x1
  3ad340:	e5922000 	ldr	r2, [r2]
  3ad344:	e7923003 	ldr	r3, [r2, r3]
  3ad348:	e593301c 	ldr	r3, [r3, #28]
  3ad34c:	e1a00003 	mov	r0, r3
  3ad350:	e5933000 	ldr	r3, [r3]
  3ad354:	e1a0e00f 	mov	lr, pc
  3ad358:	e593f00c 	ldr	pc, [r3, #12]
  3ad35c:	e59f3020 	ldr	r3, [pc, #32]	; 3ad384 <_ZN9GS3DStuff6wakeupEPK12StateMachine+0x58>
  3ad360:	e79f3003 	ldr	r3, [pc, r3]
  3ad364:	e2402001 	sub	r2, r0, #1	; 0x1
  3ad368:	e5930000 	ldr	r0, [r3]
  3ad36c:	e59f3014 	ldr	r3, [pc, #20]	; 3ad388 <_ZN9GS3DStuff6wakeupEPK12StateMachine+0x5c>
  3ad370:	e79f3003 	ldr	r3, [pc, r3]
  3ad374:	e5832000 	str	r2, [r3]
  3ad378:	e8bd4010 	pop	{r4, lr}
  3ad37c:	ea060885 	b	52f598 <_ZN15TouchScreenBase5clearEv>
  3ad380:	00adc94c 	.word	0x00adc94c
  3ad384:	00ad8798 	.word	0x00ad8798
  3ad388:	00ada804 	.word	0x00ada804
