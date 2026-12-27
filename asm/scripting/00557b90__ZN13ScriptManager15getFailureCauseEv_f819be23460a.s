/* _ZN13ScriptManager15getFailureCauseEv
 * ScriptManager::getFailureCause()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4265
 * Address: 0x00557b90  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 4265
 * Status: analysis listing
 */

00557b90 <_ZN13ScriptManager15getFailureCauseEv>:
  557b90:	e59f3008 	ldr	r3, [pc, #8]	; 557ba0 <_ZN13ScriptManager15getFailureCauseEv+0x10>
  557b94:	e79f3003 	ldr	r3, [pc, r3]
  557b98:	e5930000 	ldr	r0, [r3]
  557b9c:	e12fff1e 	bx	lr
  557ba0:	00930c7c 	.word	0x00930c7c
