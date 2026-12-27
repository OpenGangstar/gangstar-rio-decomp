/* _ZN13ScriptManager5pauseEv
 * ScriptManager::pause()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18002
 * Address: 0x00555360  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 18002
 * Status: analysis listing
 */

00555360 <_ZN13ScriptManager5pauseEv>:
  555360:	e3a03001 	mov	r3, #1	; 0x1
  555364:	e5c03020 	strb	r3, [r0, #32]
  555368:	e12fff1e 	bx	lr
