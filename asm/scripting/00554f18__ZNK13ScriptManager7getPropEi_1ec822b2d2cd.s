/* _ZNK13ScriptManager7getPropEi
 * ScriptManager::getProp(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27753
 * Address: 0x00554f18  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 27753
 * Status: analysis listing
 */

00554f18 <_ZNK13ScriptManager7getPropEi>:
  554f18:	e0811081 	add	r1, r1, r1, lsl #1
  554f1c:	e59004a8 	ldr	r0, [r0, #1192]
  554f20:	e0800101 	add	r0, r0, r1, lsl #2
  554f24:	e12fff1e 	bx	lr
