/* _ZNK11CHudManager12isInDriveHudEv
 * CHudManager::isInDriveHud() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19362
 * Address: 0x00424254  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 19362
 * Status: analysis listing
 */

00424254 <_ZNK11CHudManager12isInDriveHudEv>:
  424254:	e590300c 	ldr	r3, [r0, #12]
  424258:	e5900004 	ldr	r0, [r0, #4]
  42425c:	e1500003 	cmp	r0, r3
  424260:	13a00000 	movne	r0, #0	; 0x0
  424264:	03a00001 	moveq	r0, #1	; 0x1
  424268:	e12fff1e 	bx	lr
