/* _ZN3NPC9setWeaponEi
 * NPC::setWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13955
 * Address: 0x004ab5c0  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13955
 * Status: analysis listing
 */

004ab5c0 <_ZN3NPC9setWeaponEi>:
  4ab5c0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4ab5c4:	e24dd014 	sub	sp, sp, #20	; 0x14
  4ab5c8:	e5903000 	ldr	r3, [r0]
  4ab5cc:	e1a04000 	mov	r4, r0
  4ab5d0:	e1a05001 	mov	r5, r1
  4ab5d4:	e1a0e00f 	mov	lr, pc
  4ab5d8:	e593f164 	ldr	pc, [r3, #356]
  4ab5dc:	e3500000 	cmp	r0, #0	; 0x0
  4ab5e0:	0a00000e 	beq	4ab620 <_ZN3NPC9setWeaponEi+0x60>
  4ab5e4:	e5943000 	ldr	r3, [r4]
  4ab5e8:	e1a00004 	mov	r0, r4
  4ab5ec:	e1a0e00f 	mov	lr, pc
  4ab5f0:	e593f164 	ldr	pc, [r3, #356]
  4ab5f4:	e28d6004 	add	r6, sp, #4	; 0x4
  4ab5f8:	e1a01004 	mov	r1, r4
  4ab5fc:	e5943000 	ldr	r3, [r4]
  4ab600:	e1a07000 	mov	r7, r0
  4ab604:	e1a00006 	mov	r0, r6
  4ab608:	e1a0e00f 	mov	lr, pc
  4ab60c:	e593f06c 	ldr	pc, [r3, #108]
  4ab610:	e1a00007 	mov	r0, r7
  4ab614:	e1a01006 	mov	r1, r6
  4ab618:	e1a02004 	mov	r2, r4
  4ab61c:	ebfe6dbc 	bl	446d14 <_ZN6Weapon14stopShootSoundEN6glitch4core8vector3dIfEEP9Character>
  4ab620:	ebfb95ff 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4ab624:	e1a01004 	mov	r1, r4
  4ab628:	e1a02005 	mov	r2, r5
  4ab62c:	e5943700 	ldr	r3, [r4, #1792]
  4ab630:	ebfe82a8 	bl	44c0d8 <_ZN13WeaponManager10swapWeaponER9CharacteriR11WeaponInfos>
  4ab634:	e5943000 	ldr	r3, [r4]
  4ab638:	e1a00004 	mov	r0, r4
  4ab63c:	e1a0e00f 	mov	lr, pc
  4ab640:	e593f164 	ldr	pc, [r3, #356]
  4ab644:	e5941700 	ldr	r1, [r4, #1792]
  4ab648:	ebfe78c3 	bl	44995c <_ZN6Weapon6reloadEP11WeaponInfos>
  4ab64c:	e3a03000 	mov	r3, #0	; 0x0
  4ab650:	e5c43a54 	strb	r3, [r4, #2644]
  4ab654:	e28dd014 	add	sp, sp, #20	; 0x14
  4ab658:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
