/* _ZNK10Projectile9canBounceEv
 * Projectile::canBounce() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6717
 * Address: 0x004450e8  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 6717
 * Status: analysis listing
 */

004450e8 <_ZNK10Projectile9canBounceEv>:
  4450e8:	e5900078 	ldr	r0, [r0, #120]
  4450ec:	e7e00150 	ubfx	r0, r0, #2, #1
  4450f0:	e12fff1e 	bx	lr
