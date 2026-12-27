/* _ZN10Projectile15notifyDespawnedEP11LevelObject
 * Projectile::notifyDespawned(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32139
 * Address: 0x00445090  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 32139
 * Status: analysis listing
 */

00445090 <_ZN10Projectile15notifyDespawnedEP11LevelObject>:
  445090:	e5903074 	ldr	r3, [r0, #116]
  445094:	e1530001 	cmp	r3, r1
  445098:	03a03000 	moveq	r3, #0	; 0x0
  44509c:	05803074 	streq	r3, [r0, #116]
  4450a0:	e590306c 	ldr	r3, [r0, #108]
  4450a4:	e1530001 	cmp	r3, r1
  4450a8:	03a03000 	moveq	r3, #0	; 0x0
  4450ac:	0580306c 	streq	r3, [r0, #108]
  4450b0:	e12fff1e 	bx	lr
