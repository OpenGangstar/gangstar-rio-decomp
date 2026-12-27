/* _ZNK11CHudManager10isInFlyHudEv
 * CHudManager::isInFlyHud() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20694
 * Address: 0x0042426c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 20694
 * Status: analysis listing
 */

0042426c <_ZNK11CHudManager10isInFlyHudEv>:
  42426c:	e5903010 	ldr	r3, [r0, #16]
  424270:	e5900004 	ldr	r0, [r0, #4]
  424274:	e1500003 	cmp	r0, r3
  424278:	13a00000 	movne	r0, #0	; 0x0
  42427c:	03a00001 	moveq	r0, #1	; 0x1
  424280:	e12fff1e 	bx	lr
