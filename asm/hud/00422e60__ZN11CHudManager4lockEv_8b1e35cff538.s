/* _ZN11CHudManager4lockEv
 * CHudManager::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23652
 * Address: 0x00422e60  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 23652
 * Status: analysis listing
 */

00422e60 <_ZN11CHudManager4lockEv>:
  422e60:	e3a03001 	mov	r3, #1	; 0x1
  422e64:	e5c03114 	strb	r3, [r0, #276]
  422e68:	e12fff1e 	bx	lr
