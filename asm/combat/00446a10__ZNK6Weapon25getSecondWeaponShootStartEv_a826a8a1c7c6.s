/* _ZNK6Weapon25getSecondWeaponShootStartEv
 * Weapon::getSecondWeaponShootStart() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13569
 * Address: 0x00446a10  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13569
 * Status: analysis listing
 */

00446a10 <_ZNK6Weapon25getSecondWeaponShootStartEv>:
  446a10:	e92d4010 	push	{r4, lr}
  446a14:	e591316c 	ldr	r3, [r1, #364]
  446a18:	e1a04000 	mov	r4, r0
  446a1c:	e3530000 	cmp	r3, #0	; 0x0
  446a20:	0a000003 	beq	446a34 <_ZNK6Weapon25getSecondWeaponShootStartEv+0x24>
  446a24:	e1a01003 	mov	r1, r3
  446a28:	eb0947ac 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  446a2c:	e1a00004 	mov	r0, r4
  446a30:	e8bd8010 	pop	{r4, pc}
  446a34:	ebffffa6 	bl	4468d4 <_ZNK6Weapon23getSecondWeaponPositionEv>
  446a38:	e1a00004 	mov	r0, r4
  446a3c:	e8bd8010 	pop	{r4, pc}
