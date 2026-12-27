/* _ZNK11CHudManager21isVehicleButtonActiveEv
 * CHudManager::isVehicleButtonActive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4275
 * Address: 0x004249a0  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 4275
 * Status: analysis listing
 */

004249a0 <_ZNK11CHudManager21isVehicleButtonActiveEv>:
  4249a0:	e92d4010 	push	{r4, lr}
  4249a4:	e5903058 	ldr	r3, [r0, #88]
  4249a8:	e1a00003 	mov	r0, r3
  4249ac:	e5933000 	ldr	r3, [r3]
  4249b0:	e1a0e00f 	mov	lr, pc
  4249b4:	e593f018 	ldr	pc, [r3, #24]
  4249b8:	e8bd8010 	pop	{r4, pc}
