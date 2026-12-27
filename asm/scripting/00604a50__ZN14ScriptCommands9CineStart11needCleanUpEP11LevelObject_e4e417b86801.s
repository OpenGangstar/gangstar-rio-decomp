/* _ZN14ScriptCommands9CineStart11needCleanUpEP11LevelObject
 * ScriptCommands::CineStart::needCleanUp(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5210
 * Address: 0x00604a50  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5210
 * Status: analysis listing
 */

00604a50 <_ZN14ScriptCommands9CineStart11needCleanUpEP11LevelObject>:
  604a50:	e590304c 	ldr	r3, [r0, #76]
  604a54:	e1c321d8 	ldrd	r2, [r3, #24]
  604a58:	e1b010a3 	lsrs	r1, r3, #1
  604a5c:	e1a00062 	rrx	r0, r2
  604a60:	e2000001 	and	r0, r0, #1	; 0x1
  604a64:	e12fff1e 	bx	lr
