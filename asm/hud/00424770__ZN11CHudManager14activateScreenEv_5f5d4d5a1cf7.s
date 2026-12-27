/* _ZN11CHudManager14activateScreenEv
 * CHudManager::activateScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8776
 * Address: 0x00424770  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 8776
 * Status: analysis listing
 */

00424770 <_ZN11CHudManager14activateScreenEv>:
  424770:	e59030bc 	ldr	r3, [r0, #188]
  424774:	e3a02001 	mov	r2, #1	; 0x1
  424778:	e5c32068 	strb	r2, [r3, #104]
  42477c:	e12fff1e 	bx	lr
