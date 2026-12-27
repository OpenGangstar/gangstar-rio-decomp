/* _ZNK6Weapon19getWeaponShootStartEv
 * Weapon::getWeaponShootStart() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25811
 * Address: 0x004469c4  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25811
 * Status: analysis listing
 */

004469c4 <_ZNK6Weapon19getWeaponShootStartEv>:
  4469c4:	e92d4010 	push	{r4, lr}
  4469c8:	e5913174 	ldr	r3, [r1, #372]
  4469cc:	e1a04000 	mov	r4, r0
  4469d0:	e3530000 	cmp	r3, #0	; 0x0
  4469d4:	0a000003 	beq	4469e8 <_ZNK6Weapon19getWeaponShootStartEv+0x24>
  4469d8:	e1a01003 	mov	r1, r3
  4469dc:	eb0947bf 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4469e0:	e1a00004 	mov	r0, r4
  4469e4:	e8bd8010 	pop	{r4, pc}
  4469e8:	e5913170 	ldr	r3, [r1, #368]
  4469ec:	e3530000 	cmp	r3, #0	; 0x0
  4469f0:	1afffff8 	bne	4469d8 <_ZNK6Weapon19getWeaponShootStartEv+0x14>
  4469f4:	e5913168 	ldr	r3, [r1, #360]
  4469f8:	e3530000 	cmp	r3, #0	; 0x0
  4469fc:	1afffff5 	bne	4469d8 <_ZNK6Weapon19getWeaponShootStartEv+0x14>
  446a00:	e5913000 	ldr	r3, [r1]
  446a04:	e1a0e00f 	mov	lr, pc
  446a08:	e593f06c 	ldr	pc, [r3, #108]
  446a0c:	eafffff3 	b	4469e0 <_ZNK6Weapon19getWeaponShootStartEv+0x1c>
