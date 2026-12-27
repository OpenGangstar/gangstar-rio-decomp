/* _ZN15CControlManager14isInTransitionEv
 * CControlManager::isInTransition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26286
 * Address: 0x0043e4d4  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 26286
 * Status: analysis listing
 */

0043e4d4 <_ZN15CControlManager14isInTransitionEv>:
  43e4d4:	e5900024 	ldr	r0, [r0, #36]
  43e4d8:	e2500003 	subs	r0, r0, #3	; 0x3
  43e4dc:	13a00001 	movne	r0, #1	; 0x1
  43e4e0:	e12fff1e 	bx	lr
