/* _ZN13ScriptManager15setFailureCauseEi
 * ScriptManager::setFailureCause(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32756
 * Address: 0x00557ba4  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 32756
 * Status: analysis listing
 */

00557ba4 <_ZN13ScriptManager15setFailureCauseEi>:
  557ba4:	e59f3010 	ldr	r3, [pc, #16]	; 557bbc <_ZN13ScriptManager15setFailureCauseEi+0x18>
  557ba8:	e79f3003 	ldr	r3, [pc, r3]
  557bac:	e5932000 	ldr	r2, [r3]
  557bb0:	e1800002 	orr	r0, r0, r2
  557bb4:	e5830000 	str	r0, [r3]
  557bb8:	e12fff1e 	bx	lr
  557bbc:	00930c68 	.word	0x00930c68
