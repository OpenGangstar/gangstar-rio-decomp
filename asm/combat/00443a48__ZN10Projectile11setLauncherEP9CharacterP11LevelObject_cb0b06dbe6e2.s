/* _ZN10Projectile11setLauncherEP9CharacterP11LevelObject
 * Projectile::setLauncher(Character*, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19692
 * Address: 0x00443a48  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 19692
 * Status: analysis listing
 */

00443a48 <_ZN10Projectile11setLauncherEP9CharacterP11LevelObject>:
  443a48:	e92d4070 	push	{r4, r5, r6, lr}
  443a4c:	e1a04000 	mov	r4, r0
  443a50:	e1a05002 	mov	r5, r2
  443a54:	e3a02000 	mov	r2, #0	; 0x0
  443a58:	e5801074 	str	r1, [r0, #116]
  443a5c:	e1a03002 	mov	r3, r2
  443a60:	e591102c 	ldr	r1, [r1, #44]
  443a64:	e590002c 	ldr	r0, [r0, #44]
  443a68:	ebfe754d 	bl	3e0fa4 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  443a6c:	e584506c 	str	r5, [r4, #108]
  443a70:	e8bd8070 	pop	{r4, r5, r6, pc}
