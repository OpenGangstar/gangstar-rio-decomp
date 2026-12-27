/* _ZN14ScriptCommands17ActorReloadWeapon5setupEv
 * ScriptCommands::ActorReloadWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19491
 * Address: 0x006009b8  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19491
 * Status: analysis listing
 */

006009b8 <_ZN14ScriptCommands17ActorReloadWeapon5setupEv>:
  6009b8:	e92d4010 	push	{r4, lr}
  6009bc:	e2801010 	add	r1, r0, #16	; 0x10
  6009c0:	e5900004 	ldr	r0, [r0, #4]
  6009c4:	ebfa082c 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6009c8:	e1a04000 	mov	r4, r0
  6009cc:	ebfda8cc 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  6009d0:	e3500000 	cmp	r0, #0	; 0x0
  6009d4:	18bd8010 	popne	{r4, pc}
  6009d8:	e5943000 	ldr	r3, [r4]
  6009dc:	e1a00004 	mov	r0, r4
  6009e0:	e1a0e00f 	mov	lr, pc
  6009e4:	e593f164 	ldr	pc, [r3, #356]
  6009e8:	e3500000 	cmp	r0, #0	; 0x0
  6009ec:	08bd8010 	popeq	{r4, pc}
  6009f0:	e5943000 	ldr	r3, [r4]
  6009f4:	e1a00004 	mov	r0, r4
  6009f8:	e1a0e00f 	mov	lr, pc
  6009fc:	e593f164 	ldr	pc, [r3, #356]
  600a00:	e5941700 	ldr	r1, [r4, #1792]
  600a04:	ebf923d4 	bl	44995c <_ZN6Weapon6reloadEP11WeaponInfos>
  600a08:	e5943000 	ldr	r3, [r4]
  600a0c:	e1a00004 	mov	r0, r4
  600a10:	e1a0e00f 	mov	lr, pc
  600a14:	e593f164 	ldr	pc, [r3, #356]
  600a18:	ebf924bf 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  600a1c:	e3500021 	cmp	r0, #33	; 0x21
  600a20:	0a00001b 	beq	600a94 <_ZN14ScriptCommands17ActorReloadWeapon5setupEv+0xdc>
  600a24:	e5943000 	ldr	r3, [r4]
  600a28:	e1a00004 	mov	r0, r4
  600a2c:	e1a0e00f 	mov	lr, pc
  600a30:	e593f164 	ldr	pc, [r3, #356]
  600a34:	ebf924b8 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  600a38:	e3500022 	cmp	r0, #34	; 0x22
  600a3c:	0a000014 	beq	600a94 <_ZN14ScriptCommands17ActorReloadWeapon5setupEv+0xdc>
  600a40:	e5943000 	ldr	r3, [r4]
  600a44:	e1a00004 	mov	r0, r4
  600a48:	e1a0e00f 	mov	lr, pc
  600a4c:	e593f164 	ldr	pc, [r3, #356]
  600a50:	ebf924b1 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  600a54:	e350001c 	cmp	r0, #28	; 0x1c
  600a58:	0a00000d 	beq	600a94 <_ZN14ScriptCommands17ActorReloadWeapon5setupEv+0xdc>
  600a5c:	e5943000 	ldr	r3, [r4]
  600a60:	e1a00004 	mov	r0, r4
  600a64:	e1a0e00f 	mov	lr, pc
  600a68:	e593f164 	ldr	pc, [r3, #356]
  600a6c:	ebf924aa 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  600a70:	e350001d 	cmp	r0, #29	; 0x1d
  600a74:	0a000006 	beq	600a94 <_ZN14ScriptCommands17ActorReloadWeapon5setupEv+0xdc>
  600a78:	e5943000 	ldr	r3, [r4]
  600a7c:	e1a00004 	mov	r0, r4
  600a80:	e1a0e00f 	mov	lr, pc
  600a84:	e593f164 	ldr	pc, [r3, #356]
  600a88:	ebf924a3 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  600a8c:	e350001e 	cmp	r0, #30	; 0x1e
  600a90:	18bd8010 	popne	{r4, pc}
  600a94:	e5943000 	ldr	r3, [r4]
  600a98:	e1a00004 	mov	r0, r4
  600a9c:	e1a0e00f 	mov	lr, pc
  600aa0:	e593f164 	ldr	pc, [r3, #356]
  600aa4:	e5941700 	ldr	r1, [r4, #1792]
  600aa8:	e8bd4010 	pop	{r4, lr}
  600aac:	eaf923f0 	b	449a74 <_ZN6Weapon16reloadProjectileEP11WeaponInfos>
