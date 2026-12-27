/* _ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv
 * ScriptCommands::ActorEquipMeleeWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32926
 * Address: 0x00600cf8  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32926
 * Status: analysis listing
 */

00600cf8 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv>:
  600cf8:	e92d4070 	push	{r4, r5, r6, lr}
  600cfc:	e2801010 	add	r1, r0, #16	; 0x10
  600d00:	e5900004 	ldr	r0, [r0, #4]
  600d04:	ebfa075c 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  600d08:	e1a04000 	mov	r4, r0
  600d0c:	ebfda7f6 	bl	56acec <_ZNK9Character8isPlayerEv>
  600d10:	e3500000 	cmp	r0, #0	; 0x0
  600d14:	1a000023 	bne	600da8 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv+0xb0>
  600d18:	e5945a0c 	ldr	r5, [r4, #2572]
  600d1c:	ebf64040 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  600d20:	e5942700 	ldr	r2, [r4, #1792]
  600d24:	e1a01005 	mov	r1, r5
  600d28:	ebf92cce 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  600d2c:	e5d438e3 	ldrb	r3, [r4, #2275]
  600d30:	e3530000 	cmp	r3, #0	; 0x0
  600d34:	e1a06000 	mov	r6, r0
  600d38:	0a00000e 	beq	600d78 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv+0x80>
  600d3c:	e5943000 	ldr	r3, [r4]
  600d40:	e1a00004 	mov	r0, r4
  600d44:	e3a01005 	mov	r1, #5	; 0x5
  600d48:	e1a0e00f 	mov	lr, pc
  600d4c:	e593f120 	ldr	pc, [r3, #288]
  600d50:	e5943000 	ldr	r3, [r4]
  600d54:	e1a00004 	mov	r0, r4
  600d58:	e1a0e00f 	mov	lr, pc
  600d5c:	e593f164 	ldr	pc, [r3, #356]
  600d60:	e3a02001 	mov	r2, #1	; 0x1
  600d64:	e1a03002 	mov	r3, r2
  600d68:	e1a01000 	mov	r1, r0
  600d6c:	e1a00004 	mov	r0, r4
  600d70:	e8bd4070 	pop	{r4, r5, r6, lr}
  600d74:	eafddf8b 	b	578ba8 <_ZN9Character11equipWeaponEP6Weaponbb>
  600d78:	ebf92458 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  600d7c:	e3500000 	cmp	r0, #0	; 0x0
  600d80:	1a00000f 	bne	600dc4 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv+0xcc>
  600d84:	e5d438e2 	ldrb	r3, [r4, #2274]
  600d88:	e3530000 	cmp	r3, #0	; 0x0
  600d8c:	1a000008 	bne	600db4 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv+0xbc>
  600d90:	e5943000 	ldr	r3, [r4]
  600d94:	e1a00004 	mov	r0, r4
  600d98:	e3a01001 	mov	r1, #1	; 0x1
  600d9c:	e1a0e00f 	mov	lr, pc
  600da0:	e593f120 	ldr	pc, [r3, #288]
  600da4:	eaffffe9 	b	600d50 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv+0x58>
  600da8:	e1a00004 	mov	r0, r4
  600dac:	e8bd4070 	pop	{r4, r5, r6, lr}
  600db0:	eafad61c 	b	4b6628 <_ZN6Player20equipBestMeleeWeaponEv>
  600db4:	e1a00006 	mov	r0, r6
  600db8:	ebf92465 	bl	449f54 <_ZNK6Weapon16isUseableInMeleeEv>
  600dbc:	e3500000 	cmp	r0, #0	; 0x0
  600dc0:	0afffff2 	beq	600d90 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv+0x98>
  600dc4:	e1a01005 	mov	r1, r5
  600dc8:	e5943000 	ldr	r3, [r4]
  600dcc:	e1a00004 	mov	r0, r4
  600dd0:	e1a0e00f 	mov	lr, pc
  600dd4:	e593f120 	ldr	pc, [r3, #288]
  600dd8:	eaffffdc 	b	600d50 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv+0x58>
