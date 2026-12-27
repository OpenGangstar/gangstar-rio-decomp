/* _ZN11CHudManager16deactivateScreenEv
 * CHudManager::deactivateScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22897
 * Address: 0x00424780  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 22897
 * Status: analysis listing
 */

00424780 <_ZN11CHudManager16deactivateScreenEv>:
  424780:	e59030bc 	ldr	r3, [r0, #188]
  424784:	e3a02000 	mov	r2, #0	; 0x0
  424788:	e5c32068 	strb	r2, [r3, #104]
  42478c:	e12fff1e 	bx	lr
