/* _ZN15CControlManager6unlockEv
 * CControlManager::unlock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10006
 * Address: 0x0043e760  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 10006
 * Status: analysis listing
 */

0043e760 <_ZN15CControlManager6unlockEv>:
  43e760:	e3a03000 	mov	r3, #0	; 0x0
  43e764:	e5c03020 	strb	r3, [r0, #32]
  43e768:	e12fff1e 	bx	lr
