/* _ZN14ScriptCommands18ActorUnequipWeapon5setupEv
 * ScriptCommands::ActorUnequipWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31460
 * Address: 0x00600ecc  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31460
 * Status: analysis listing
 */

00600ecc <_ZN14ScriptCommands18ActorUnequipWeapon5setupEv>:
  600ecc:	e92d4010 	push	{r4, lr}
  600ed0:	e2801010 	add	r1, r0, #16	; 0x10
  600ed4:	e5900004 	ldr	r0, [r0, #4]
  600ed8:	ebfa06e7 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  600edc:	e1a04000 	mov	r4, r0
  600ee0:	ebfda781 	bl	56acec <_ZNK9Character8isPlayerEv>
  600ee4:	e3500000 	cmp	r0, #0	; 0x0
  600ee8:	1a00000e 	bne	600f28 <_ZN14ScriptCommands18ActorUnequipWeapon5setupEv+0x5c>
  600eec:	e1a00004 	mov	r0, r4
  600ef0:	e3a01001 	mov	r1, #1	; 0x1
  600ef4:	e5943000 	ldr	r3, [r4]
  600ef8:	e1a0e00f 	mov	lr, pc
  600efc:	e593f120 	ldr	pc, [r3, #288]
  600f00:	e5943000 	ldr	r3, [r4]
  600f04:	e1a00004 	mov	r0, r4
  600f08:	e1a0e00f 	mov	lr, pc
  600f0c:	e593f164 	ldr	pc, [r3, #356]
  600f10:	e3a02001 	mov	r2, #1	; 0x1
  600f14:	e1a03002 	mov	r3, r2
  600f18:	e1a01000 	mov	r1, r0
  600f1c:	e1a00004 	mov	r0, r4
  600f20:	e8bd4010 	pop	{r4, lr}
  600f24:	eafddf1f 	b	578ba8 <_ZN9Character11equipWeaponEP6Weaponbb>
  600f28:	e1a00004 	mov	r0, r4
  600f2c:	e5943000 	ldr	r3, [r4]
  600f30:	e3a01001 	mov	r1, #1	; 0x1
  600f34:	e1a0e00f 	mov	lr, pc
  600f38:	e593f120 	ldr	pc, [r3, #288]
  600f3c:	e8bd8010 	pop	{r4, pc}
