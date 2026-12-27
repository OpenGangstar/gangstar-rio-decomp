/* _ZNK13ScriptManager20getCinematicDurationEv
 * ScriptManager::getCinematicDuration() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5099
 * Address: 0x0055b024  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 5099
 * Status: analysis listing
 */

0055b024 <_ZNK13ScriptManager20getCinematicDurationEv>:
  55b024:	e92d4010 	push	{r4, lr}
  55b028:	e5903548 	ldr	r3, [r0, #1352]
  55b02c:	e1a00003 	mov	r0, r3
  55b030:	e5933000 	ldr	r3, [r3]
  55b034:	e1a0e00f 	mov	lr, pc
  55b038:	e593f038 	ldr	pc, [r3, #56]
  55b03c:	e8bd8010 	pop	{r4, pc}
