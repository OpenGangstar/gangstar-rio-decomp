/* _ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri
 * ScriptCommands::ActorSetWeapon::setWeapon(Character*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30277
 * Address: 0x005fee54  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30277
 * Status: analysis listing
 */

005fee54 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri>:
  5fee54:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5fee58:	e1a06000 	mov	r6, r0
  5fee5c:	e1a00001 	mov	r0, r1
  5fee60:	e1a04001 	mov	r4, r1
  5fee64:	e1a05002 	mov	r5, r2
  5fee68:	ebfe0444 	bl	57ff80 <_ZNK9Character17getPreviousWeaponEv>
  5fee6c:	e3700001 	cmn	r0, #1	; 0x1
  5fee70:	0a000031 	beq	5fef3c <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri+0xe8>
  5fee74:	e1a00004 	mov	r0, r4
  5fee78:	ebfdaf9b 	bl	56acec <_ZNK9Character8isPlayerEv>
  5fee7c:	e3500000 	cmp	r0, #0	; 0x0
  5fee80:	0a00001a 	beq	5feef0 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri+0x9c>
  5fee84:	ebf647e6 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5fee88:	e1a01005 	mov	r1, r5
  5fee8c:	e5942700 	ldr	r2, [r4, #1792]
  5fee90:	e1a07000 	mov	r7, r0
  5fee94:	ebf93473 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  5fee98:	e5963010 	ldr	r3, [r6, #16]
  5fee9c:	e3530000 	cmp	r3, #0	; 0x0
  5feea0:	e1a08000 	mov	r8, r0
  5feea4:	da00000c 	ble	5feedc <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri+0x88>
  5feea8:	ebf92b9f 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  5feeac:	e5942700 	ldr	r2, [r4, #1792]
  5feeb0:	e1a01000 	mov	r1, r0
  5feeb4:	e1a00007 	mov	r0, r7
  5feeb8:	ebf932aa 	bl	44b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  5feebc:	e1a09000 	mov	r9, r0
  5feec0:	e1a00008 	mov	r0, r8
  5feec4:	ebf92b9a 	bl	449d34 <_ZNK6Weapon11getClipSizeEv>
  5feec8:	e5963010 	ldr	r3, [r6, #16]
  5feecc:	e0030093 	mul	r3, r3, r0
  5feed0:	e1a0a000 	mov	sl, r0
  5feed4:	e1590003 	cmp	r9, r3
  5feed8:	ba00000b 	blt	5fef0c <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri+0xb8>
  5feedc:	e1a00004 	mov	r0, r4
  5feee0:	e1a01005 	mov	r1, r5
  5feee4:	e3a02001 	mov	r2, #1	; 0x1
  5feee8:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  5feeec:	eafad533 	b	4b43c0 <_ZN6Player9addWeaponEib>
  5feef0:	e5845a0c 	str	r5, [r4, #2572]
  5feef4:	e1a00004 	mov	r0, r4
  5feef8:	e1a01005 	mov	r1, r5
  5feefc:	e5943000 	ldr	r3, [r4]
  5fef00:	e1a0e00f 	mov	lr, pc
  5fef04:	e593f120 	ldr	pc, [r3, #288]
  5fef08:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5fef0c:	e1a00008 	mov	r0, r8
  5fef10:	ebf92b85 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  5fef14:	e59f3080 	ldr	r3, [pc, #128]	; 5fef9c <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri+0x148>
  5fef18:	e5962010 	ldr	r2, [r6, #16]
  5fef1c:	e79f3003 	ldr	r3, [pc, r3]
  5fef20:	e5933000 	ldr	r3, [r3]
  5fef24:	e0020a92 	mul	r2, r2, sl
  5fef28:	e5933700 	ldr	r3, [r3, #1792]
  5fef2c:	e1a01000 	mov	r1, r0
  5fef30:	e1a00007 	mov	r0, r7
  5fef34:	ebf93298 	bl	44b99c <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos>
  5fef38:	eaffffe7 	b	5feedc <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri+0x88>
  5fef3c:	e1a00004 	mov	r0, r4
  5fef40:	ebfdaf69 	bl	56acec <_ZNK9Character8isPlayerEv>
  5fef44:	e3500000 	cmp	r0, #0	; 0x0
  5fef48:	0a00000f 	beq	5fef8c <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri+0x138>
  5fef4c:	e5943000 	ldr	r3, [r4]
  5fef50:	e1a00004 	mov	r0, r4
  5fef54:	e1a0e00f 	mov	lr, pc
  5fef58:	e593f164 	ldr	pc, [r3, #356]
  5fef5c:	ebf92bf3 	bl	449f30 <_ZNK6Weapon16isVehicleMountedEv>
  5fef60:	e3500000 	cmp	r0, #0	; 0x0
  5fef64:	1affffc2 	bne	5fee74 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri+0x20>
  5fef68:	e5943000 	ldr	r3, [r4]
  5fef6c:	e1a00004 	mov	r0, r4
  5fef70:	e1a0e00f 	mov	lr, pc
  5fef74:	e593f164 	ldr	pc, [r3, #356]
  5fef78:	ebf92b67 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  5fef7c:	e1a01000 	mov	r1, r0
  5fef80:	e1a00004 	mov	r0, r4
  5fef84:	ebfe03ff 	bl	57ff88 <_ZN9Character17setPreviousWeaponEi>
  5fef88:	eaffffb9 	b	5fee74 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri+0x20>
  5fef8c:	e1a00004 	mov	r0, r4
  5fef90:	e5941a0c 	ldr	r1, [r4, #2572]
  5fef94:	ebfe03fb 	bl	57ff88 <_ZN9Character17setPreviousWeaponEi>
  5fef98:	eaffffb5 	b	5fee74 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri+0x20>
  5fef9c:	00889cd0 	.word	0x00889cd0
