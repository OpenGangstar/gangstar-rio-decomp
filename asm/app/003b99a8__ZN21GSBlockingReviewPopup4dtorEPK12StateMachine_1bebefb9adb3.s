/* _ZN21GSBlockingReviewPopup4dtorEPK12StateMachine
 * GSBlockingReviewPopup::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31145
 * Address: 0x003b99a8  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingReviewPopup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31145
 * Status: analysis listing
 */

003b99a8 <_ZN21GSBlockingReviewPopup4dtorEPK12StateMachine>:
  3b99a8:	e59f3028 	ldr	r3, [pc, #40]	; 3b99d8 <_ZN21GSBlockingReviewPopup4dtorEPK12StateMachine+0x30>
  3b99ac:	e3a02000 	mov	r2, #0	; 0x0
  3b99b0:	e92d4010 	push	{r4, lr}
  3b99b4:	e79f3003 	ldr	r3, [pc, r3]
  3b99b8:	e5c32000 	strb	r2, [r3]
  3b99bc:	ebff5cdb 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3b99c0:	eb0623c7 	bl	5428e4 <_ZN12SoundManager11endCutsceneEv>
  3b99c4:	ebff444b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3b99c8:	eb01a527 	bl	422e6c <_ZN11CHudManager6unlockEv>
  3b99cc:	ebff5c93 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3b99d0:	e8bd4010 	pop	{r4, lr}
  3b99d4:	ea066e64 	b	55536c <_ZN13ScriptManager6resumeEv>
  3b99d8:	00ad0620 	.word	0x00ad0620
