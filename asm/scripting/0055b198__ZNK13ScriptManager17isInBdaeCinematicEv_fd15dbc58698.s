/* _ZNK13ScriptManager17isInBdaeCinematicEv
 * ScriptManager::isInBdaeCinematic() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24752
 * Address: 0x0055b198  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 24752
 * Status: analysis listing
 */

0055b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>:
  55b198:	e5900540 	ldr	r0, [r0, #1344]
  55b19c:	e2500000 	subs	r0, r0, #0	; 0x0
  55b1a0:	13a00001 	movne	r0, #1	; 0x1
  55b1a4:	e12fff1e 	bx	lr
