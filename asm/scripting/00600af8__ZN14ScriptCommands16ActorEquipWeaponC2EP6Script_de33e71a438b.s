/* _ZN14ScriptCommands16ActorEquipWeaponC2EP6Script
 * ScriptCommands::ActorEquipWeapon::ActorEquipWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6261
 * Address: 0x00600af8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6261
 * Status: analysis listing
 */

00600af8 <_ZN14ScriptCommands16ActorEquipWeaponC2EP6Script>:
  600af8:	e59f2040 	ldr	r2, [pc, #64]	; 600b40 <_ZN14ScriptCommands16ActorEquipWeaponC2EP6Script+0x48>
  600afc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600b00:	e59fc03c 	ldr	ip, [pc, #60]	; 600b44 <_ZN14ScriptCommands16ActorEquipWeaponC2EP6Script+0x4c>
  600b04:	e59f403c 	ldr	r4, [pc, #60]	; 600b48 <_ZN14ScriptCommands16ActorEquipWeaponC2EP6Script+0x50>
  600b08:	e08f2002 	add	r2, pc, r2
  600b0c:	e5801004 	str	r1, [r0, #4]
  600b10:	e792c00c 	ldr	ip, [r2, ip]
  600b14:	e7924004 	ldr	r4, [r2, r4]
  600b18:	e3a02000 	mov	r2, #0	; 0x0
  600b1c:	e580200c 	str	r2, [r0, #12]
  600b20:	e28c2040 	add	r2, ip, #64	; 0x40
  600b24:	e284400c 	add	r4, r4, #12	; 0xc
  600b28:	e28cc008 	add	ip, ip, #8	; 0x8
  600b2c:	e5804010 	str	r4, [r0, #16]
  600b30:	e5802008 	str	r2, [r0, #8]
  600b34:	e580c000 	str	ip, [r0]
  600b38:	e8bd0010 	pop	{r4}
  600b3c:	e12fff1e 	bx	lr
  600b40:	0088499c 	.word	0x0088499c
  600b44:	00003430 	.word	0x00003430
  600b48:	000041b8 	.word	0x000041b8
