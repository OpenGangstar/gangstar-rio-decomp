/* _ZN13ScriptManager17clearFailureCauseEv
 * ScriptManager::clearFailureCause()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9891
 * Address: 0x00557bc0  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 9891
 * Status: analysis listing
 */

00557bc0 <_ZN13ScriptManager17clearFailureCauseEv>:
  557bc0:	e59f300c 	ldr	r3, [pc, #12]	; 557bd4 <_ZN13ScriptManager17clearFailureCauseEv+0x14>
  557bc4:	e3a02000 	mov	r2, #0	; 0x0
  557bc8:	e79f3003 	ldr	r3, [pc, r3]
  557bcc:	e5832000 	str	r2, [r3]
  557bd0:	e12fff1e 	bx	lr
  557bd4:	00930c48 	.word	0x00930c48
