/* _ZNK11CHudManager14isInJetpackHudEv
 * CHudManager::isInJetpackHud() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30173
 * Address: 0x004242b4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 30173
 * Status: analysis listing
 */

004242b4 <_ZNK11CHudManager14isInJetpackHudEv>:
  4242b4:	e590301c 	ldr	r3, [r0, #28]
  4242b8:	e5900004 	ldr	r0, [r0, #4]
  4242bc:	e1500003 	cmp	r0, r3
  4242c0:	13a00000 	movne	r0, #0	; 0x0
  4242c4:	03a00001 	moveq	r0, #1	; 0x1
  4242c8:	e12fff1e 	bx	lr
