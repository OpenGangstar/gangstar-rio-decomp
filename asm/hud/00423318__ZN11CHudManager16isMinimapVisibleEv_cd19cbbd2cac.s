/* _ZN11CHudManager16isMinimapVisibleEv
 * CHudManager::isMinimapVisible()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19901
 * Address: 0x00423318  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 19901
 * Status: analysis listing
 */

00423318 <_ZN11CHudManager16isMinimapVisibleEv>:
  423318:	e92d4010 	push	{r4, lr}
  42331c:	e59030c8 	ldr	r3, [r0, #200]
  423320:	e1a00003 	mov	r0, r3
  423324:	e5933000 	ldr	r3, [r3]
  423328:	e1a0e00f 	mov	lr, pc
  42332c:	e593f018 	ldr	pc, [r3, #24]
  423330:	e8bd8010 	pop	{r4, pc}
