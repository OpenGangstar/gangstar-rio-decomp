/* _ZN14GSMissionIntro6draw2dEPK12StateMachine
 * GSMissionIntro::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13514
 * Address: 0x003c38c4  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMissionIntro
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13514
 * Status: analysis listing
 */

003c38c4 <_ZN14GSMissionIntro6draw2dEPK12StateMachine>:
  3c38c4:	e92d4010 	push	{r4, lr}
  3c38c8:	ebff344f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c38cc:	e5903024 	ldr	r3, [r0, #36]
  3c38d0:	e1a00003 	mov	r0, r3
  3c38d4:	e5933000 	ldr	r3, [r3]
  3c38d8:	e1a0e00f 	mov	lr, pc
  3c38dc:	e593f00c 	ldr	pc, [r3, #12]
  3c38e0:	e8bd8010 	pop	{r4, pc}
