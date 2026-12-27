/* _ZN14ScriptCommands14ActorSetWeapon5setupEv
 * ScriptCommands::ActorSetWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9055
 * Address: 0x005fed40  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9055
 * Status: analysis listing
 */

005fed40 <_ZN14ScriptCommands14ActorSetWeapon5setupEv>:
  5fed40:	e92d4070 	push	{r4, r5, r6, lr}
  5fed44:	e2801014 	add	r1, r0, #20	; 0x14
  5fed48:	e1a05000 	mov	r5, r0
  5fed4c:	e5900004 	ldr	r0, [r0, #4]
  5fed50:	ebfa0f49 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fed54:	e5903000 	ldr	r3, [r0]
  5fed58:	e1a04000 	mov	r4, r0
  5fed5c:	e1a0e00f 	mov	lr, pc
  5fed60:	e593f164 	ldr	pc, [r3, #356]
  5fed64:	ebf92bec 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  5fed68:	e5952018 	ldr	r2, [r5, #24]
  5fed6c:	e3520000 	cmp	r2, #0	; 0x0
  5fed70:	e585001c 	str	r0, [r5, #28]
  5fed74:	ca00000d 	bgt	5fedb0 <_ZN14ScriptCommands14ActorSetWeapon5setupEv+0x70>
  5fed78:	0a000004 	beq	5fed90 <_ZN14ScriptCommands14ActorSetWeapon5setupEv+0x50>
  5fed7c:	e1a00005 	mov	r0, r5
  5fed80:	e1a01004 	mov	r1, r4
  5fed84:	e2622000 	rsb	r2, r2, #0	; 0x0
  5fed88:	e8bd4070 	pop	{r4, r5, r6, lr}
  5fed8c:	ea000083 	b	5fefa0 <_ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri>
  5fed90:	e1a01004 	mov	r1, r4
  5fed94:	e1a00005 	mov	r0, r5
  5fed98:	e3a02001 	mov	r2, #1	; 0x1
  5fed9c:	eb00002c 	bl	5fee54 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri>
  5feda0:	ebf6481f 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5feda4:	e5941700 	ldr	r1, [r4, #1792]
  5feda8:	e8bd4070 	pop	{r4, r5, r6, lr}
  5fedac:	eaf931a1 	b	44b438 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos>
  5fedb0:	e1a00005 	mov	r0, r5
  5fedb4:	e1a01004 	mov	r1, r4
  5fedb8:	e8bd4070 	pop	{r4, r5, r6, lr}
  5fedbc:	ea000024 	b	5fee54 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characteri>
