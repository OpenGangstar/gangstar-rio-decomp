/* _ZN14ScriptCommands8CineStop11needCleanUpEP11LevelObject
 * ScriptCommands::CineStop::needCleanUp(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27777
 * Address: 0x00604d20  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27777
 * Status: analysis listing
 */

00604d20 <_ZN14ScriptCommands8CineStop11needCleanUpEP11LevelObject>:
  604d20:	e590304c 	ldr	r3, [r0, #76]
  604d24:	e1c321d8 	ldrd	r2, [r3, #24]
  604d28:	e1b010a3 	lsrs	r1, r3, #1
  604d2c:	e1a00062 	rrx	r0, r2
  604d30:	e2000001 	and	r0, r0, #1	; 0x1
  604d34:	e12fff1e 	bx	lr
