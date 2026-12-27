/* _ZN6Weapon13cleanupWeaponEv
 * Weapon::cleanupWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26830
 * Address: 0x0044ae5c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26830
 * Status: analysis listing
 */

0044ae5c <_ZN6Weapon13cleanupWeaponEv>:
  44ae5c:	e92d4010 	push	{r4, lr}
  44ae60:	e1a04000 	mov	r4, r0
  44ae64:	ebfff0f9 	bl	447250 <_ZN6Weapon15cleanShootSoundEv>
  44ae68:	e5943050 	ldr	r3, [r4, #80]
  44ae6c:	e3530050 	cmp	r3, #80	; 0x50
  44ae70:	18bd8010 	popne	{r4, pc}
  44ae74:	e1a00004 	mov	r0, r4
  44ae78:	ebffff25 	bl	44ab14 <_ZN6Weapon26stopChainsawBloodParticlesEv>
  44ae7c:	e1a00004 	mov	r0, r4
  44ae80:	e8bd4010 	pop	{r4, lr}
  44ae84:	eaffffb5 	b	44ad60 <_ZN6Weapon26stopChainsawSmokeParticlesEv>
