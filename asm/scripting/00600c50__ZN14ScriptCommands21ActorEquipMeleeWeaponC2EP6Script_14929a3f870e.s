/* _ZN14ScriptCommands21ActorEquipMeleeWeaponC2EP6Script
 * ScriptCommands::ActorEquipMeleeWeapon::ActorEquipMeleeWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1214
 * Address: 0x00600c50  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1214
 * Status: analysis listing
 */

00600c50 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC2EP6Script>:
  600c50:	e59f2040 	ldr	r2, [pc, #64]	; 600c98 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC2EP6Script+0x48>
  600c54:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600c58:	e59fc03c 	ldr	ip, [pc, #60]	; 600c9c <_ZN14ScriptCommands21ActorEquipMeleeWeaponC2EP6Script+0x4c>
  600c5c:	e59f403c 	ldr	r4, [pc, #60]	; 600ca0 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC2EP6Script+0x50>
  600c60:	e08f2002 	add	r2, pc, r2
  600c64:	e5801004 	str	r1, [r0, #4]
  600c68:	e792c00c 	ldr	ip, [r2, ip]
  600c6c:	e7924004 	ldr	r4, [r2, r4]
  600c70:	e3a02000 	mov	r2, #0	; 0x0
  600c74:	e580200c 	str	r2, [r0, #12]
  600c78:	e28c2040 	add	r2, ip, #64	; 0x40
  600c7c:	e284400c 	add	r4, r4, #12	; 0xc
  600c80:	e28cc008 	add	ip, ip, #8	; 0x8
  600c84:	e5804010 	str	r4, [r0, #16]
  600c88:	e5802008 	str	r2, [r0, #8]
  600c8c:	e580c000 	str	ip, [r0]
  600c90:	e8bd0010 	pop	{r4}
  600c94:	e12fff1e 	bx	lr
  600c98:	00884844 	.word	0x00884844
  600c9c:	000040e8 	.word	0x000040e8
  600ca0:	000041b8 	.word	0x000041b8
