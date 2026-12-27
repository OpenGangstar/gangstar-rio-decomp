/* _ZN10Projectile10NewAndLoadERKN7Structs10ProjectileEb
 * Projectile::NewAndLoad(Structs::Projectile const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22768
 * Address: 0x00443504  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 22768
 * Status: analysis listing
 */

00443504 <_ZN10Projectile10NewAndLoadERKN7Structs10ProjectileEb>:
  443504:	e92d4070 	push	{r4, r5, r6, lr}
  443508:	e1a05000 	mov	r5, r0
  44350c:	e1a00001 	mov	r0, r1
  443510:	ebffff68 	bl	4432b8 <_ZN10Projectile3NewEb>
  443514:	e1a01005 	mov	r1, r5
  443518:	e1a04000 	mov	r4, r0
  44351c:	eb000076 	bl	4436fc <_ZN10Projectile4LoadERKN7Structs10ProjectileE>
  443520:	e1a00004 	mov	r0, r4
  443524:	e5943000 	ldr	r3, [r4]
  443528:	e1a0e00f 	mov	lr, pc
  44352c:	e593f03c 	ldr	pc, [r3, #60]
  443530:	e1a00004 	mov	r0, r4
  443534:	e8bd8070 	pop	{r4, r5, r6, pc}
