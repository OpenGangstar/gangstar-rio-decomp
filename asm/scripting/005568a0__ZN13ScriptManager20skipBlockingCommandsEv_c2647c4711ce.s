/* _ZN13ScriptManager20skipBlockingCommandsEv
 * ScriptManager::skipBlockingCommands()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2707
 * Address: 0x005568a0  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 2707
 * Status: analysis listing
 */

005568a0 <_ZN13ScriptManager20skipBlockingCommandsEv>:
  5568a0:	e5903010 	ldr	r3, [r0, #16]
  5568a4:	e2833001 	add	r3, r3, #1	; 0x1
  5568a8:	e5803010 	str	r3, [r0, #16]
  5568ac:	e12fff1e 	bx	lr
