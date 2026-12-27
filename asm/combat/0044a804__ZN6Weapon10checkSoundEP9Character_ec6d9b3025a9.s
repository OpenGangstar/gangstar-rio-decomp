/* _ZN6Weapon10checkSoundEP9Character
 * Weapon::checkSound(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7288
 * Address: 0x0044a804  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7288
 * Status: analysis listing
 */

0044a804 <_ZN6Weapon10checkSoundEP9Character>:
  44a804:	e92d4070 	push	{r4, r5, r6, lr}
  44a808:	e1a05001 	mov	r5, r1
  44a80c:	e1a04000 	mov	r4, r0
  44a810:	ebfffdb2 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  44a814:	e3500000 	cmp	r0, #0	; 0x0
  44a818:	1a000002 	bne	44a828 <_ZN6Weapon10checkSoundEP9Character+0x24>
  44a81c:	e594309c 	ldr	r3, [r4, #156]
  44a820:	e3530000 	cmp	r3, #0	; 0x0
  44a824:	da000002 	ble	44a834 <_ZN6Weapon10checkSoundEP9Character+0x30>
  44a828:	e3a03001 	mov	r3, #1	; 0x1
  44a82c:	e5c43188 	strb	r3, [r4, #392]
  44a830:	e8bd8070 	pop	{r4, r5, r6, pc}
  44a834:	e1a00004 	mov	r0, r4
  44a838:	e5951700 	ldr	r1, [r5, #1792]
  44a83c:	ebfffbd5 	bl	449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  44a840:	e3500000 	cmp	r0, #0	; 0x0
  44a844:	1afffff7 	bne	44a828 <_ZN6Weapon10checkSoundEP9Character+0x24>
  44a848:	e1a00004 	mov	r0, r4
  44a84c:	e1a01005 	mov	r1, r5
  44a850:	e8bd4070 	pop	{r4, r5, r6, lr}
  44a854:	eafff280 	b	44725c <_ZN6Weapon12playDrySoundEP9Character>
