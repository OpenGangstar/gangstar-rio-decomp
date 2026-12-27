/* _ZN9GS3DStuff6draw2dEPK12StateMachine
 * GS3DStuff::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22926
 * Address: 0x003b1620  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 22926
 * Status: analysis listing
 */

003b1620 <_ZN9GS3DStuff6draw2dEPK12StateMachine>:
  3b1620:	e59f3010 	ldr	r3, [pc, #16]	; 3b1638 <_ZN9GS3DStuff6draw2dEPK12StateMachine+0x18>
  3b1624:	e79f3003 	ldr	r3, [pc, r3]
  3b1628:	e5933000 	ldr	r3, [r3]
  3b162c:	e3530000 	cmp	r3, #0	; 0x0
  3b1630:	012fff1e 	bxeq	lr
  3b1634:	ea001ade 	b	3b81b4 <_ZN9GS3DStuff15streamingDraw2dEv>
  3b1638:	00ad4c3c 	.word	0x00ad4c3c
