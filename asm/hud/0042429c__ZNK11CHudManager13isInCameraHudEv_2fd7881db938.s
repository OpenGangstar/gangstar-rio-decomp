/* _ZNK11CHudManager13isInCameraHudEv
 * CHudManager::isInCameraHud() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32897
 * Address: 0x0042429c  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 32897
 * Status: analysis listing
 */

0042429c <_ZNK11CHudManager13isInCameraHudEv>:
  42429c:	e5903018 	ldr	r3, [r0, #24]
  4242a0:	e5900004 	ldr	r0, [r0, #4]
  4242a4:	e1500003 	cmp	r0, r3
  4242a8:	13a00000 	movne	r0, #0	; 0x0
  4242ac:	03a00001 	moveq	r0, #1	; 0x1
  4242b0:	e12fff1e 	bx	lr
