/* _ZN14ScriptCommands16ActorEquipWeapon5setupEv
 * ScriptCommands::ActorEquipWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3980
 * Address: 0x00600ba0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3980
 * Status: analysis listing
 */

00600ba0 <_ZN14ScriptCommands16ActorEquipWeapon5setupEv>:
  600ba0:	e92d4010 	push	{r4, lr}
  600ba4:	e2801010 	add	r1, r0, #16	; 0x10
  600ba8:	e5900004 	ldr	r0, [r0, #4]
  600bac:	ebfa07b2 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  600bb0:	e1a04000 	mov	r4, r0
  600bb4:	ebfda84c 	bl	56acec <_ZNK9Character8isPlayerEv>
  600bb8:	e3500000 	cmp	r0, #0	; 0x0
  600bbc:	1a00000e 	bne	600bfc <_ZN14ScriptCommands16ActorEquipWeapon5setupEv+0x5c>
  600bc0:	e5941a0c 	ldr	r1, [r4, #2572]
  600bc4:	e1a00004 	mov	r0, r4
  600bc8:	e5943000 	ldr	r3, [r4]
  600bcc:	e1a0e00f 	mov	lr, pc
  600bd0:	e593f120 	ldr	pc, [r3, #288]
  600bd4:	e5943000 	ldr	r3, [r4]
  600bd8:	e1a00004 	mov	r0, r4
  600bdc:	e1a0e00f 	mov	lr, pc
  600be0:	e593f164 	ldr	pc, [r3, #356]
  600be4:	e3a02001 	mov	r2, #1	; 0x1
  600be8:	e1a03002 	mov	r3, r2
  600bec:	e1a01000 	mov	r1, r0
  600bf0:	e1a00004 	mov	r0, r4
  600bf4:	e8bd4010 	pop	{r4, lr}
  600bf8:	eafddfea 	b	578ba8 <_ZN9Character11equipWeaponEP6Weaponbb>
  600bfc:	e1a00004 	mov	r0, r4
  600c00:	e8bd4010 	pop	{r4, lr}
  600c04:	eafad67c 	b	4b65fc <_ZN6Player15equipBestWeaponEv>
