/* _ZNK11CHudManager19isCoverButtonActiveEv
 * CHudManager::isCoverButtonActive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9438
 * Address: 0x004249bc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 9438
 * Status: analysis listing
 */

004249bc <_ZNK11CHudManager19isCoverButtonActiveEv>:
  4249bc:	e92d4010 	push	{r4, lr}
  4249c0:	e5903084 	ldr	r3, [r0, #132]
  4249c4:	e1a00003 	mov	r0, r3
  4249c8:	e5933000 	ldr	r3, [r3]
  4249cc:	e1a0e00f 	mov	lr, pc
  4249d0:	e593f018 	ldr	pc, [r3, #24]
  4249d4:	e8bd8010 	pop	{r4, pc}
