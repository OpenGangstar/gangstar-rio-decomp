/* _ZN9GS3DStuff5pauseEPK12StateMachine
 * GS3DStuff::pause(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33814
 * Address: 0x003ad28c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 33814
 * Status: analysis listing
 */

003ad28c <_ZN9GS3DStuff5pauseEPK12StateMachine>:
  3ad28c:	e92d4010 	push	{r4, lr}
  3ad290:	ebff8ea6 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3ad294:	e8bd4010 	pop	{r4, lr}
  3ad298:	ea06500d 	b	5412d4 <_ZN12SoundManager14pauseAllSoundsEv>
