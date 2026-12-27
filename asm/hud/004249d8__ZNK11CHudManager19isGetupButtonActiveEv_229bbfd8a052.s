/* _ZNK11CHudManager19isGetupButtonActiveEv
 * CHudManager::isGetupButtonActive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36006
 * Address: 0x004249d8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 36006
 * Status: analysis listing
 */

004249d8 <_ZNK11CHudManager19isGetupButtonActiveEv>:
  4249d8:	e92d4010 	push	{r4, lr}
  4249dc:	e5903088 	ldr	r3, [r0, #136]
  4249e0:	e1a00003 	mov	r0, r3
  4249e4:	e5933000 	ldr	r3, [r3]
  4249e8:	e1a0e00f 	mov	lr, pc
  4249ec:	e593f018 	ldr	pc, [r3, #24]
  4249f0:	e8bd8010 	pop	{r4, pc}
