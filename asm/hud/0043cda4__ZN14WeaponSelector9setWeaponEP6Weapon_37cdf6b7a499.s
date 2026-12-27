/* _ZN14WeaponSelector9setWeaponEP6Weapon
 * WeaponSelector::setWeapon(Weapon*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14625
 * Address: 0x0043cda4  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14625
 * Status: analysis listing
 */

0043cda4 <_ZN14WeaponSelector9setWeaponEP6Weapon>:
  43cda4:	e92d4070 	push	{r4, r5, r6, lr}
  43cda8:	e1a04000 	mov	r4, r0
  43cdac:	e59000c0 	ldr	r0, [r0, #192]
  43cdb0:	e1a05001 	mov	r5, r1
  43cdb4:	e3500000 	cmp	r0, #0	; 0x0
  43cdb8:	13510000 	cmpne	r1, #0	; 0x0
  43cdbc:	1a00000b 	bne	43cdf0 <_ZN14WeaponSelector9setWeaponEP6Weapon+0x4c>
  43cdc0:	e3550000 	cmp	r5, #0	; 0x0
  43cdc4:	e58450c0 	str	r5, [r4, #192]
  43cdc8:	08bd8070 	popeq	{r4, r5, r6, pc}
  43cdcc:	e1a00005 	mov	r0, r5
  43cdd0:	eb0033d1 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  43cdd4:	e1a01000 	mov	r1, r0
  43cdd8:	e1a00004 	mov	r0, r4
  43cddc:	eb00000d 	bl	43ce18 <_ZNK14WeaponSelector19translateWeaponTypeEi>
  43cde0:	e3a03001 	mov	r3, #1	; 0x1
  43cde4:	e5c43098 	strb	r3, [r4, #152]
  43cde8:	e5840068 	str	r0, [r4, #104]
  43cdec:	e8bd8070 	pop	{r4, r5, r6, pc}
  43cdf0:	eb0033c9 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  43cdf4:	e1a06000 	mov	r6, r0
  43cdf8:	e1a00005 	mov	r0, r5
  43cdfc:	eb0033c6 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  43ce00:	e1560000 	cmp	r6, r0
  43ce04:	08bd8070 	popeq	{r4, r5, r6, pc}
  43ce08:	e3550000 	cmp	r5, #0	; 0x0
  43ce0c:	e58450c0 	str	r5, [r4, #192]
  43ce10:	1affffed 	bne	43cdcc <_ZN14WeaponSelector9setWeaponEP6Weapon+0x28>
  43ce14:	e8bd8070 	pop	{r4, r5, r6, pc}
