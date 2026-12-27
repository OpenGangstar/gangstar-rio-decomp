/* _ZNK11CHudManager13isInSniperHudEv
 * CHudManager::isInSniperHud() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15375
 * Address: 0x00424284  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 15375
 * Status: analysis listing
 */

00424284 <_ZNK11CHudManager13isInSniperHudEv>:
  424284:	e5903014 	ldr	r3, [r0, #20]
  424288:	e5900004 	ldr	r0, [r0, #4]
  42428c:	e1500003 	cmp	r0, r3
  424290:	13a00000 	movne	r0, #0	; 0x0
  424294:	03a00001 	moveq	r0, #1	; 0x1
  424298:	e12fff1e 	bx	lr
