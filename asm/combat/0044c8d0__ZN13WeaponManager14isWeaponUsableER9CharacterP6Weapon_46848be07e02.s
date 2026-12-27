/* _ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon
 * WeaponManager::isWeaponUsable(Character&, Weapon*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18718
 * Address: 0x0044c8d0  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 18718
 * Status: analysis listing
 */

0044c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>:
  44c8d0:	e92d4070 	push	{r4, r5, r6, lr}
  44c8d4:	e1a00002 	mov	r0, r2
  44c8d8:	e1a04002 	mov	r4, r2
  44c8dc:	e1a05001 	mov	r5, r1
  44c8e0:	ebfff57e 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  44c8e4:	e3500000 	cmp	r0, #0	; 0x0
  44c8e8:	1a000002 	bne	44c8f8 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0x28>
  44c8ec:	e594309c 	ldr	r3, [r4, #156]
  44c8f0:	e3530000 	cmp	r3, #0	; 0x0
  44c8f4:	0a000017 	beq	44c958 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0x88>
  44c8f8:	e1a00005 	mov	r0, r5
  44c8fc:	eb047900 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  44c900:	e3500000 	cmp	r0, #0	; 0x0
  44c904:	1a00001a 	bne	44c974 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0xa4>
  44c908:	e5d5361f 	ldrb	r3, [r5, #1567]
  44c90c:	e3530000 	cmp	r3, #0	; 0x0
  44c910:	0a00000b 	beq	44c944 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0x74>
  44c914:	e1a00005 	mov	r0, r5
  44c918:	eb05166b 	bl	5922cc <_ZNK9Character10isInTurretEv>
  44c91c:	e3500000 	cmp	r0, #0	; 0x0
  44c920:	0a000018 	beq	44c988 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0xb8>
  44c924:	e1a00004 	mov	r0, r4
  44c928:	ebfff583 	bl	449f3c <_ZNK6Weapon18isUseableInVehicleEv>
  44c92c:	e3500000 	cmp	r0, #0	; 0x0
  44c930:	13a00001 	movne	r0, #1	; 0x1
  44c934:	18bd8070 	popne	{r4, r5, r6, pc}
  44c938:	e1a00004 	mov	r0, r4
  44c93c:	e8bd4070 	pop	{r4, r5, r6, lr}
  44c940:	eafff580 	b	449f48 <_ZNK6Weapon17isUseableInTurretEv>
  44c944:	e1a00004 	mov	r0, r4
  44c948:	ebfff578 	bl	449f30 <_ZNK6Weapon16isVehicleMountedEv>
  44c94c:	e2200001 	eor	r0, r0, #1	; 0x1
  44c950:	e6ef0070 	uxtb	r0, r0
  44c954:	e8bd8070 	pop	{r4, r5, r6, pc}
  44c958:	e1a00004 	mov	r0, r4
  44c95c:	e5951700 	ldr	r1, [r5, #1792]
  44c960:	ebfff38c 	bl	449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>
  44c964:	e3500000 	cmp	r0, #0	; 0x0
  44c968:	1affffe2 	bne	44c8f8 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0x28>
  44c96c:	e3a00000 	mov	r0, #0	; 0x0
  44c970:	e8bd8070 	pop	{r4, r5, r6, pc}
  44c974:	e1a00004 	mov	r0, r4
  44c978:	ebfff578 	bl	449f60 <_ZNK6Weapon20isNotUseableByPlayerEv>
  44c97c:	e3500000 	cmp	r0, #0	; 0x0
  44c980:	1afffff9 	bne	44c96c <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0x9c>
  44c984:	eaffffdf 	b	44c908 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0x38>
  44c988:	e5953000 	ldr	r3, [r5]
  44c98c:	e1a00005 	mov	r0, r5
  44c990:	e1a0e00f 	mov	lr, pc
  44c994:	e593f140 	ldr	pc, [r3, #320]
  44c998:	e3500000 	cmp	r0, #0	; 0x0
  44c99c:	0a000015 	beq	44c9f8 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0x128>
  44c9a0:	e5953000 	ldr	r3, [r5]
  44c9a4:	e1a00005 	mov	r0, r5
  44c9a8:	e1a0e00f 	mov	lr, pc
  44c9ac:	e593f140 	ldr	pc, [r3, #320]
  44c9b0:	e5900050 	ldr	r0, [r0, #80]
  44c9b4:	eb063806 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  44c9b8:	e3500000 	cmp	r0, #0	; 0x0
  44c9bc:	1affffea 	bne	44c96c <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0x9c>
  44c9c0:	e5953000 	ldr	r3, [r5]
  44c9c4:	e1a00005 	mov	r0, r5
  44c9c8:	e1a0e00f 	mov	lr, pc
  44c9cc:	e593f140 	ldr	pc, [r3, #320]
  44c9d0:	e59f302c 	ldr	r3, [pc, #44]	; 44ca04 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0x134>
  44c9d4:	e79f3003 	ldr	r3, [pc, r3]
  44c9d8:	e5933010 	ldr	r3, [r3, #16]
  44c9dc:	e5902050 	ldr	r2, [r0, #80]
  44c9e0:	e1a01302 	lsl	r1, r2, #6
  44c9e4:	e0412182 	sub	r2, r1, r2, lsl #3
  44c9e8:	e0833002 	add	r3, r3, r2
  44c9ec:	e5933010 	ldr	r3, [r3, #16]
  44c9f0:	e3530007 	cmp	r3, #7	; 0x7
  44c9f4:	0affffdc 	beq	44c96c <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon+0x9c>
  44c9f8:	e1a00004 	mov	r0, r4
  44c9fc:	e8bd4070 	pop	{r4, r5, r6, lr}
  44ca00:	eafff54d 	b	449f3c <_ZNK6Weapon18isUseableInVehicleEv>
  44ca04:	00a3c0d0 	.word	0x00a3c0d0
