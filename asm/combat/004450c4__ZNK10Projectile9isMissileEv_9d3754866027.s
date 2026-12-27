/* _ZNK10Projectile9isMissileEv
 * Projectile::isMissile() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12427
 * Address: 0x004450c4  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 12427
 * Status: analysis listing
 */

004450c4 <_ZNK10Projectile9isMissileEv>:
  4450c4:	e5900078 	ldr	r0, [r0, #120]
  4450c8:	e7e00250 	ubfx	r0, r0, #4, #1
  4450cc:	e12fff1e 	bx	lr
