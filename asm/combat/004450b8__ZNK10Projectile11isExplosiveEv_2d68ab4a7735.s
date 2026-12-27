/* _ZNK10Projectile11isExplosiveEv
 * Projectile::isExplosive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10835
 * Address: 0x004450b8  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 10835
 * Status: analysis listing
 */

004450b8 <_ZNK10Projectile11isExplosiveEv>:
  4450b8:	e5900078 	ldr	r0, [r0, #120]
  4450bc:	e2000001 	and	r0, r0, #1	; 0x1
  4450c0:	e12fff1e 	bx	lr
