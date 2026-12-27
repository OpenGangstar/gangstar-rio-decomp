/* _ZN18GSBlockingTutorial4dtorEPK12StateMachine
 * GSBlockingTutorial::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14401
 * Address: 0x003b97d4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingTutorial
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14401
 * Status: analysis listing
 */

003b97d4 <_ZN18GSBlockingTutorial4dtorEPK12StateMachine>:
  3b97d4:	e59f3028 	ldr	r3, [pc, #40]	; 3b9804 <_ZN18GSBlockingTutorial4dtorEPK12StateMachine+0x30>
  3b97d8:	e3a02000 	mov	r2, #0	; 0x0
  3b97dc:	e92d4010 	push	{r4, lr}
  3b97e0:	e79f3003 	ldr	r3, [pc, r3]
  3b97e4:	e5c32000 	strb	r2, [r3]
  3b97e8:	ebff5d50 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b97ec:	eb06243c 	bl	5428e4 <_ZN12SoundManager11endCutsceneEv>
  3b97f0:	ebff44c0 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3b97f4:	eb01a59c 	bl	422e6c <_ZN11CHudManager6unlockEv>
  3b97f8:	ebff5d08 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3b97fc:	e8bd4010 	pop	{r4, lr}
  3b9800:	ea066ed9 	b	55536c <_ZN13ScriptManager6resumeEv>
  3b9804:	00ad07f4 	.word	0x00ad07f4
