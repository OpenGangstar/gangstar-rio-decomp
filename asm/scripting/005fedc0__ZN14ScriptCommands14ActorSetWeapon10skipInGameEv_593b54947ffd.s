/* _ZN14ScriptCommands14ActorSetWeapon10skipInGameEv
 * ScriptCommands::ActorSetWeapon::skipInGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35486
 * Address: 0x005fedc0  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35486
 * Status: analysis listing
 */

005fedc0 <_ZN14ScriptCommands14ActorSetWeapon10skipInGameEv>:
  5fedc0:	e92d4070 	push	{r4, r5, r6, lr}
  5fedc4:	e1a05000 	mov	r5, r0
  5fedc8:	ebf64794 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5fedcc:	e2850014 	add	r0, r5, #20	; 0x14
  5fedd0:	ebfd5dfe 	bl	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fedd4:	e2504000 	subs	r4, r0, #0	; 0x0
  5fedd8:	08bd8070 	popeq	{r4, r5, r6, pc}
  5feddc:	ebf73504 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  5fede0:	e3500000 	cmp	r0, #0	; 0x0
  5fede4:	08bd8070 	popeq	{r4, r5, r6, pc}
  5fede8:	e5943000 	ldr	r3, [r4]
  5fedec:	e1a00004 	mov	r0, r4
  5fedf0:	e1a0e00f 	mov	lr, pc
  5fedf4:	e593f164 	ldr	pc, [r3, #356]
  5fedf8:	ebf92bc7 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  5fedfc:	e5952018 	ldr	r2, [r5, #24]
  5fee00:	e3520000 	cmp	r2, #0	; 0x0
  5fee04:	e585001c 	str	r0, [r5, #28]
  5fee08:	ca00000d 	bgt	5fee44 <_ZN14ScriptCommands14ActorSetWeapon10skipInGameEv+0x84>
  5fee0c:	0a000004 	beq	5fee24 <_ZN14ScriptCommands14ActorSetWeapon10skipInGameEv+0x64>
  5fee10:	e1a00005 	mov	r0, r5
  5fee14:	e1a01004 	mov	r1, r4
  5fee18:	e2622000 	rsb	r2, r2, #0	; 0x0
  5fee1c:	e8bd4070 	pop	{r4, r5, r6, lr}
  5fee20:	ea00005e 	b	5fefa0 <_ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri>
  5fee24:	e1a01004 	mov	r1, r4
  5fee28:	e1a00005 	mov	r0, r5
  5fee2c:	e3a02001 	mov	r2, #1	; 0x1
  5fee30:	eb000007 	bl	5fee54 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri>
  5fee34:	ebf647fa 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5fee38:	e5941700 	ldr	r1, [r4, #1792]
  5fee3c:	e8bd4070 	pop	{r4, r5, r6, lr}
  5fee40:	eaf9317c 	b	44b438 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos>
  5fee44:	e1a00005 	mov	r0, r5
  5fee48:	e1a01004 	mov	r1, r4
  5fee4c:	e8bd4070 	pop	{r4, r5, r6, lr}
  5fee50:	eaffffff 	b	5fee54 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri>
