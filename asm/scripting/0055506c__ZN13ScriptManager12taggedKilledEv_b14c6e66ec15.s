/* _ZN13ScriptManager12taggedKilledEv
 * ScriptManager::taggedKilled()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12045
 * Address: 0x0055506c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 12045
 * Status: analysis listing
 */

0055506c <_ZN13ScriptManager12taggedKilledEv>:
  55506c:	e5903024 	ldr	r3, [r0, #36]
  555070:	e3530000 	cmp	r3, #0	; 0x0
  555074:	c2433001 	subgt	r3, r3, #1	; 0x1
  555078:	c5803024 	strgt	r3, [r0, #36]
  55507c:	e12fff1e 	bx	lr
