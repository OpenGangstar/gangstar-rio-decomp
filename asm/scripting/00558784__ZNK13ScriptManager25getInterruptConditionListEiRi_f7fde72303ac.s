/* _ZNK13ScriptManager25getInterruptConditionListEiRi
 * ScriptManager::getInterruptConditionList(int, int&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2438
 * Address: 0x00558784  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 2438
 * Status: analysis listing
 */

00558784 <_ZNK13ScriptManager25getInterruptConditionListEiRi>:
  558784:	e5903580 	ldr	r3, [r0, #1408]
  558788:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  55878c:	e5823000 	str	r3, [r2]
  558790:	e590357c 	ldr	r3, [r0, #1404]
  558794:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  558798:	e12fff1e 	bx	lr
