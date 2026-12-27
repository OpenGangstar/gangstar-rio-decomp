/* _ZNK13ScriptManager19getScriptNameFromIDEi
 * ScriptManager::getScriptNameFromID(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23083
 * Address: 0x0055b010  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 23083
 * Status: analysis listing
 */

0055b010 <_ZNK13ScriptManager19getScriptNameFromIDEi>:
  55b010:	e5903584 	ldr	r3, [r0, #1412]
  55b014:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  55b018:	e12fff1e 	bx	lr
