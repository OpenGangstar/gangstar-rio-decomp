/* _ZNK13ScriptManager26areBlockingCommandsSkippedEv
 * ScriptManager::areBlockingCommandsSkipped() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10184
 * Address: 0x005568f8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 10184
 * Status: analysis listing
 */

005568f8 <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>:
  5568f8:	e5900010 	ldr	r0, [r0, #16]
  5568fc:	e3500000 	cmp	r0, #0	; 0x0
  556900:	d3a00000 	movle	r0, #0	; 0x0
  556904:	c3a00001 	movgt	r0, #1	; 0x1
  556908:	e12fff1e 	bx	lr
