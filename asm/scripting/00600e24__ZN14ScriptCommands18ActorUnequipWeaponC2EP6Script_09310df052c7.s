/* _ZN14ScriptCommands18ActorUnequipWeaponC2EP6Script
 * ScriptCommands::ActorUnequipWeapon::ActorUnequipWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13236
 * Address: 0x00600e24  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13236
 * Status: analysis listing
 */

00600e24 <_ZN14ScriptCommands18ActorUnequipWeaponC2EP6Script>:
  600e24:	e59f2040 	ldr	r2, [pc, #64]	; 600e6c <_ZN14ScriptCommands18ActorUnequipWeaponC2EP6Script+0x48>
  600e28:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600e2c:	e59fc03c 	ldr	ip, [pc, #60]	; 600e70 <_ZN14ScriptCommands18ActorUnequipWeaponC2EP6Script+0x4c>
  600e30:	e59f403c 	ldr	r4, [pc, #60]	; 600e74 <_ZN14ScriptCommands18ActorUnequipWeaponC2EP6Script+0x50>
  600e34:	e08f2002 	add	r2, pc, r2
  600e38:	e5801004 	str	r1, [r0, #4]
  600e3c:	e792c00c 	ldr	ip, [r2, ip]
  600e40:	e7924004 	ldr	r4, [r2, r4]
  600e44:	e3a02000 	mov	r2, #0	; 0x0
  600e48:	e580200c 	str	r2, [r0, #12]
  600e4c:	e28c2040 	add	r2, ip, #64	; 0x40
  600e50:	e284400c 	add	r4, r4, #12	; 0xc
  600e54:	e28cc008 	add	ip, ip, #8	; 0x8
  600e58:	e5804010 	str	r4, [r0, #16]
  600e5c:	e5802008 	str	r2, [r0, #8]
  600e60:	e580c000 	str	ip, [r0]
  600e64:	e8bd0010 	pop	{r4}
  600e68:	e12fff1e 	bx	lr
  600e6c:	00884670 	.word	0x00884670
  600e70:	00003cc8 	.word	0x00003cc8
  600e74:	000041b8 	.word	0x000041b8
