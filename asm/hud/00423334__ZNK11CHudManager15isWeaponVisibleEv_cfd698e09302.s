/* _ZNK11CHudManager15isWeaponVisibleEv
 * CHudManager::isWeaponVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22979
 * Address: 0x00423334  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 22979
 * Status: analysis listing
 */

00423334 <_ZNK11CHudManager15isWeaponVisibleEv>:
  423334:	e92d4010 	push	{r4, lr}
  423338:	e59030f8 	ldr	r3, [r0, #248]
  42333c:	e1a00003 	mov	r0, r3
  423340:	e5933000 	ldr	r3, [r3]
  423344:	e1a0e00f 	mov	lr, pc
  423348:	e593f018 	ldr	pc, [r3, #24]
  42334c:	e8bd8010 	pop	{r4, pc}
