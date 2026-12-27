/* _ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri
 * ScriptCommands::ActorSetWeapon::restorePreviousWeapon(Character*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35690
 * Address: 0x005ff008  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35690
 * Status: analysis listing
 */

005ff008 <_ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri>:
  5ff008:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5ff00c:	e1a05000 	mov	r5, r0
  5ff010:	e1a00001 	mov	r0, r1
  5ff014:	e1a04001 	mov	r4, r1
  5ff018:	e1a07002 	mov	r7, r2
  5ff01c:	ebfe03d7 	bl	57ff80 <_ZNK9Character17getPreviousWeaponEv>
  5ff020:	e3700001 	cmn	r0, #1	; 0x1
  5ff024:	e1a06000 	mov	r6, r0
  5ff028:	0a00000a 	beq	5ff058 <_ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri+0x50>
  5ff02c:	e5943000 	ldr	r3, [r4]
  5ff030:	e1a00004 	mov	r0, r4
  5ff034:	e1a0e00f 	mov	lr, pc
  5ff038:	e593f164 	ldr	pc, [r3, #356]
  5ff03c:	ebf92b36 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  5ff040:	e1500007 	cmp	r0, r7
  5ff044:	0a000008 	beq	5ff06c <_ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri+0x64>
  5ff048:	e1a00004 	mov	r0, r4
  5ff04c:	e3e01000 	mvn	r1, #0	; 0x0
  5ff050:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5ff054:	eafe03cb 	b	57ff88 <_ZN9Character17setPreviousWeaponEi>
  5ff058:	e1a00005 	mov	r0, r5
  5ff05c:	e1a01004 	mov	r1, r4
  5ff060:	e3a02001 	mov	r2, #1	; 0x1
  5ff064:	ebffff7a 	bl	5fee54 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri>
  5ff068:	eafffff6 	b	5ff048 <_ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri+0x40>
  5ff06c:	e1a00005 	mov	r0, r5
  5ff070:	e1a02006 	mov	r2, r6
  5ff074:	e1a01004 	mov	r1, r4
  5ff078:	ebffff75 	bl	5fee54 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri>
  5ff07c:	eafffff1 	b	5ff048 <_ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri+0x40>
