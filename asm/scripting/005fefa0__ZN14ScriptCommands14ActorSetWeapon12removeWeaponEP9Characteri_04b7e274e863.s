/* _ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri
 * ScriptCommands::ActorSetWeapon::removeWeapon(Character*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23753
 * Address: 0x005fefa0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23753
 * Status: analysis listing
 */

005fefa0 <_ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri>:
  5fefa0:	e92d4070 	push	{r4, r5, r6, lr}
  5fefa4:	e1a06000 	mov	r6, r0
  5fefa8:	e1a00001 	mov	r0, r1
  5fefac:	e1a04001 	mov	r4, r1
  5fefb0:	e1a05002 	mov	r5, r2
  5fefb4:	ebfdaf4c 	bl	56acec <_ZNK9Character8isPlayerEv>
  5fefb8:	e3500000 	cmp	r0, #0	; 0x0
  5fefbc:	0a000009 	beq	5fefe8 <_ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri+0x48>
  5fefc0:	e3550001 	cmp	r5, #1	; 0x1
  5fefc4:	0a000007 	beq	5fefe8 <_ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri+0x48>
  5fefc8:	ebf64795 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5fefcc:	e1a01005 	mov	r1, r5
  5fefd0:	e5942700 	ldr	r2, [r4, #1792]
  5fefd4:	ebf93133 	bl	44b4a8 <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos>
  5fefd8:	e5943000 	ldr	r3, [r4]
  5fefdc:	e1a00004 	mov	r0, r4
  5fefe0:	e1a0e00f 	mov	lr, pc
  5fefe4:	e593f158 	ldr	pc, [r3, #344]
  5fefe8:	e1a00006 	mov	r0, r6
  5fefec:	e1a01004 	mov	r1, r4
  5feff0:	e1a02005 	mov	r2, r5
  5feff4:	eb000003 	bl	5ff008 <_ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri>
  5feff8:	e1a00004 	mov	r0, r4
  5feffc:	e3a01001 	mov	r1, #1	; 0x1
  5ff000:	e8bd4070 	pop	{r4, r5, r6, lr}
  5ff004:	eafde878 	b	5791ec <_ZN9Character11lowerWeaponEb>
