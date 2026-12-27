/* _ZNK13WeaponManager9hasWeaponEiR11WeaponInfos
 * WeaponManager::hasWeapon(int, WeaponInfos&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13813
 * Address: 0x0044d810  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 13813
 * Status: analysis listing
 */

0044d810 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos>:
  44d810:	e59200b0 	ldr	r0, [r2, #176]
  44d814:	e92d4070 	push	{r4, r5, r6, lr}
  44d818:	e3500000 	cmp	r0, #0	; 0x0
  44d81c:	e1a04002 	mov	r4, r2
  44d820:	e1a05001 	mov	r5, r1
  44d824:	0a000002 	beq	44d834 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos+0x24>
  44d828:	ebfff13b 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44d82c:	e1500005 	cmp	r0, r5
  44d830:	0a00001f 	beq	44d8b4 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos+0xa4>
  44d834:	e59400b4 	ldr	r0, [r4, #180]
  44d838:	e3500000 	cmp	r0, #0	; 0x0
  44d83c:	0a000002 	beq	44d84c <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos+0x3c>
  44d840:	ebfff135 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44d844:	e1500005 	cmp	r0, r5
  44d848:	0a000019 	beq	44d8b4 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos+0xa4>
  44d84c:	e59400b8 	ldr	r0, [r4, #184]
  44d850:	e3500000 	cmp	r0, #0	; 0x0
  44d854:	0a000002 	beq	44d864 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos+0x54>
  44d858:	ebfff12f 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44d85c:	e1500005 	cmp	r0, r5
  44d860:	0a000013 	beq	44d8b4 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos+0xa4>
  44d864:	e59400bc 	ldr	r0, [r4, #188]
  44d868:	e3500000 	cmp	r0, #0	; 0x0
  44d86c:	0a000002 	beq	44d87c <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos+0x6c>
  44d870:	ebfff129 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44d874:	e1500005 	cmp	r0, r5
  44d878:	0a00000d 	beq	44d8b4 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos+0xa4>
  44d87c:	e59400c0 	ldr	r0, [r4, #192]
  44d880:	e3500000 	cmp	r0, #0	; 0x0
  44d884:	0a000002 	beq	44d894 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos+0x84>
  44d888:	ebfff123 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44d88c:	e1500005 	cmp	r0, r5
  44d890:	0a000007 	beq	44d8b4 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos+0xa4>
  44d894:	e59400c4 	ldr	r0, [r4, #196]
  44d898:	e3500000 	cmp	r0, #0	; 0x0
  44d89c:	0a000002 	beq	44d8ac <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos+0x9c>
  44d8a0:	ebfff11d 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44d8a4:	e1500005 	cmp	r0, r5
  44d8a8:	0a000001 	beq	44d8b4 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos+0xa4>
  44d8ac:	e3a00000 	mov	r0, #0	; 0x0
  44d8b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  44d8b4:	e3a00001 	mov	r0, #1	; 0x1
  44d8b8:	e8bd8070 	pop	{r4, r5, r6, pc}
