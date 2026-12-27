/* _ZN10WeaponItem5EquipEP6Player
 * WeaponItem::Equip(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25023
 * Address: 0x004bb39c  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25023
 * Status: analysis listing
 */

004bb39c <_ZN10WeaponItem5EquipEP6Player>:
  4bb39c:	e92d4070 	push	{r4, r5, r6, lr}
  4bb3a0:	e5d03010 	ldrb	r3, [r0, #16]
  4bb3a4:	e1a05000 	mov	r5, r0
  4bb3a8:	e1a04001 	mov	r4, r1
  4bb3ac:	e3530000 	cmp	r3, #0	; 0x0
  4bb3b0:	08bd8070 	popeq	{r4, r5, r6, pc}
  4bb3b4:	ebfb569a 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4bb3b8:	e5951048 	ldr	r1, [r5, #72]
  4bb3bc:	e1a06000 	mov	r6, r0
  4bb3c0:	ebfe47a8 	bl	44d268 <_ZN13WeaponManager25getWeaponTypeFromMetatypeEi>
  4bb3c4:	e3700001 	cmn	r0, #1	; 0x1
  4bb3c8:	e1a05000 	mov	r5, r0
  4bb3cc:	08bd8070 	popeq	{r4, r5, r6, pc}
  4bb3d0:	e1a00006 	mov	r0, r6
  4bb3d4:	e1a01005 	mov	r1, r5
  4bb3d8:	e5942700 	ldr	r2, [r4, #1792]
  4bb3dc:	ebfe4321 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  4bb3e0:	e3500000 	cmp	r0, #0	; 0x0
  4bb3e4:	08bd8070 	popeq	{r4, r5, r6, pc}
  4bb3e8:	e1a01005 	mov	r1, r5
  4bb3ec:	e5942700 	ldr	r2, [r4, #1792]
  4bb3f0:	e1a00006 	mov	r0, r6
  4bb3f4:	ebfe431b 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  4bb3f8:	ebfe3ac6 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  4bb3fc:	e3500000 	cmp	r0, #0	; 0x0
  4bb400:	18bd8070 	popne	{r4, r5, r6, pc}
  4bb404:	e1a00004 	mov	r0, r4
  4bb408:	e1a01005 	mov	r1, r5
  4bb40c:	e5943000 	ldr	r3, [r4]
  4bb410:	e1a0e00f 	mov	lr, pc
  4bb414:	e593f120 	ldr	pc, [r3, #288]
  4bb418:	e8bd8070 	pop	{r4, r5, r6, pc}
