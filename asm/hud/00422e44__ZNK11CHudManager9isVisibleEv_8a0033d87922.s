/* _ZNK11CHudManager9isVisibleEv
 * CHudManager::isVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33475
 * Address: 0x00422e44  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 33475
 * Status: analysis listing
 */

00422e44 <_ZNK11CHudManager9isVisibleEv>:
  422e44:	e92d4010 	push	{r4, lr}
  422e48:	e5903004 	ldr	r3, [r0, #4]
  422e4c:	e1a00003 	mov	r0, r3
  422e50:	e5933000 	ldr	r3, [r3]
  422e54:	e1a0e00f 	mov	lr, pc
  422e58:	e593f008 	ldr	pc, [r3, #8]
  422e5c:	e8bd8010 	pop	{r4, pc}
