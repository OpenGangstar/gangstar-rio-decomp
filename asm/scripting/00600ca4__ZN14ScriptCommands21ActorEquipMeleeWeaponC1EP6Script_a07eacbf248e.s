/* _ZN14ScriptCommands21ActorEquipMeleeWeaponC1EP6Script
 * ScriptCommands::ActorEquipMeleeWeapon::ActorEquipMeleeWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6131
 * Address: 0x00600ca4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6131
 * Status: analysis listing
 */

00600ca4 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC1EP6Script>:
  600ca4:	e59f2040 	ldr	r2, [pc, #64]	; 600cec <_ZN14ScriptCommands21ActorEquipMeleeWeaponC1EP6Script+0x48>
  600ca8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600cac:	e59fc03c 	ldr	ip, [pc, #60]	; 600cf0 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC1EP6Script+0x4c>
  600cb0:	e59f403c 	ldr	r4, [pc, #60]	; 600cf4 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC1EP6Script+0x50>
  600cb4:	e08f2002 	add	r2, pc, r2
  600cb8:	e5801004 	str	r1, [r0, #4]
  600cbc:	e792c00c 	ldr	ip, [r2, ip]
  600cc0:	e7924004 	ldr	r4, [r2, r4]
  600cc4:	e3a02000 	mov	r2, #0	; 0x0
  600cc8:	e580200c 	str	r2, [r0, #12]
  600ccc:	e28c2040 	add	r2, ip, #64	; 0x40
  600cd0:	e284400c 	add	r4, r4, #12	; 0xc
  600cd4:	e28cc008 	add	ip, ip, #8	; 0x8
  600cd8:	e5804010 	str	r4, [r0, #16]
  600cdc:	e5802008 	str	r2, [r0, #8]
  600ce0:	e580c000 	str	ip, [r0]
  600ce4:	e8bd0010 	pop	{r4}
  600ce8:	e12fff1e 	bx	lr
  600cec:	008847f0 	.word	0x008847f0
  600cf0:	000040e8 	.word	0x000040e8
  600cf4:	000041b8 	.word	0x000041b8
