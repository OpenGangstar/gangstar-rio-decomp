/* _ZN15CControlManager4lockEv
 * CControlManager::lock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16179
 * Address: 0x0043e754  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 16179
 * Status: analysis listing
 */

0043e754 <_ZN15CControlManager4lockEv>:
  43e754:	e3a03001 	mov	r3, #1	; 0x1
  43e758:	e5c03020 	strb	r3, [r0, #32]
  43e75c:	e12fff1e 	bx	lr
