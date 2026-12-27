/* _ZNK10Projectile8isGuidedEv
 * Projectile::isGuided() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2117
 * Address: 0x004450d0  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 2117
 * Status: analysis listing
 */

004450d0 <_ZNK10Projectile8isGuidedEv>:
  4450d0:	e5900078 	ldr	r0, [r0, #120]
  4450d4:	e7e002d0 	ubfx	r0, r0, #5, #1
  4450d8:	e12fff1e 	bx	lr
