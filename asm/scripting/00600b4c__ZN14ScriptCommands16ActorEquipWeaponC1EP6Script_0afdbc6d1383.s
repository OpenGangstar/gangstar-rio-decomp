/* _ZN14ScriptCommands16ActorEquipWeaponC1EP6Script
 * ScriptCommands::ActorEquipWeapon::ActorEquipWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19593
 * Address: 0x00600b4c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19593
 * Status: analysis listing
 */

00600b4c <_ZN14ScriptCommands16ActorEquipWeaponC1EP6Script>:
  600b4c:	e59f2040 	ldr	r2, [pc, #64]	; 600b94 <_ZN14ScriptCommands16ActorEquipWeaponC1EP6Script+0x48>
  600b50:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600b54:	e59fc03c 	ldr	ip, [pc, #60]	; 600b98 <_ZN14ScriptCommands16ActorEquipWeaponC1EP6Script+0x4c>
  600b58:	e59f403c 	ldr	r4, [pc, #60]	; 600b9c <_ZN14ScriptCommands16ActorEquipWeaponC1EP6Script+0x50>
  600b5c:	e08f2002 	add	r2, pc, r2
  600b60:	e5801004 	str	r1, [r0, #4]
  600b64:	e792c00c 	ldr	ip, [r2, ip]
  600b68:	e7924004 	ldr	r4, [r2, r4]
  600b6c:	e3a02000 	mov	r2, #0	; 0x0
  600b70:	e580200c 	str	r2, [r0, #12]
  600b74:	e28c2040 	add	r2, ip, #64	; 0x40
  600b78:	e284400c 	add	r4, r4, #12	; 0xc
  600b7c:	e28cc008 	add	ip, ip, #8	; 0x8
  600b80:	e5804010 	str	r4, [r0, #16]
  600b84:	e5802008 	str	r2, [r0, #8]
  600b88:	e580c000 	str	ip, [r0]
  600b8c:	e8bd0010 	pop	{r4}
  600b90:	e12fff1e 	bx	lr
  600b94:	00884948 	.word	0x00884948
  600b98:	00003430 	.word	0x00003430
  600b9c:	000041b8 	.word	0x000041b8
