/* _ZNK10Projectile11isProximityEv
 * Projectile::isProximity() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18274
 * Address: 0x004450dc  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 18274
 * Status: analysis listing
 */

004450dc <_ZNK10Projectile11isProximityEv>:
  4450dc:	e5900078 	ldr	r0, [r0, #120]
  4450e0:	e7e001d0 	ubfx	r0, r0, #3, #1
  4450e4:	e12fff1e 	bx	lr
