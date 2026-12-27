/* _ZN14ScriptCommands22SystemWaitForStreaming11needCleanUpEP11LevelObject
 * ScriptCommands::SystemWaitForStreaming::needCleanUp(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35898
 * Address: 0x00613318  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35898
 * Status: analysis listing
 */

00613318 <_ZN14ScriptCommands22SystemWaitForStreaming11needCleanUpEP11LevelObject>:
  613318:	e590304c 	ldr	r3, [r0, #76]
  61331c:	e1c321d8 	ldrd	r2, [r3, #24]
  613320:	e1b010a3 	lsrs	r1, r3, #1
  613324:	e1a00062 	rrx	r0, r2
  613328:	e2000001 	and	r0, r0, #1	; 0x1
  61332c:	e12fff1e 	bx	lr
