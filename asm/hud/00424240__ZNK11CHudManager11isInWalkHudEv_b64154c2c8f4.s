/* _ZNK11CHudManager11isInWalkHudEv
 * CHudManager::isInWalkHud() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14865
 * Address: 0x00424240  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 14865
 * Status: analysis listing
 */

00424240 <_ZNK11CHudManager11isInWalkHudEv>:
  424240:	e9900009 	ldmib	r0, {r0, r3}
  424244:	e1500003 	cmp	r0, r3
  424248:	13a00000 	movne	r0, #0	; 0x0
  42424c:	03a00001 	moveq	r0, #1	; 0x1
  424250:	e12fff1e 	bx	lr
