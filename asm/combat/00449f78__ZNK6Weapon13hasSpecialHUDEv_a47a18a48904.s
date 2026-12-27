/* _ZNK6Weapon13hasSpecialHUDEv
 * Weapon::hasSpecialHUD() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2762
 * Address: 0x00449f78  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2762
 * Status: analysis listing
 */

00449f78 <_ZNK6Weapon13hasSpecialHUDEv>:
  449f78:	e92d4010 	push	{r4, lr}
  449f7c:	e1a04000 	mov	r4, r0
  449f80:	ebffff65 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449f84:	e350001a 	cmp	r0, #26	; 0x1a
  449f88:	0a000009 	beq	449fb4 <_ZNK6Weapon13hasSpecialHUDEv+0x3c>
  449f8c:	e1a00004 	mov	r0, r4
  449f90:	ebffff61 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449f94:	e350001f 	cmp	r0, #31	; 0x1f
  449f98:	0a000005 	beq	449fb4 <_ZNK6Weapon13hasSpecialHUDEv+0x3c>
  449f9c:	e1a00004 	mov	r0, r4
  449fa0:	ebffff5d 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449fa4:	e350001b 	cmp	r0, #27	; 0x1b
  449fa8:	13a00000 	movne	r0, #0	; 0x0
  449fac:	03a00001 	moveq	r0, #1	; 0x1
  449fb0:	e8bd8010 	pop	{r4, pc}
  449fb4:	e3a00001 	mov	r0, #1	; 0x1
  449fb8:	e8bd8010 	pop	{r4, pc}
