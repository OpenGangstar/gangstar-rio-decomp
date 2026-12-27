/* _ZN14ScriptCommands18ActorUnequipWeaponC1EP6Script
 * ScriptCommands::ActorUnequipWeapon::ActorUnequipWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7439
 * Address: 0x00600e78  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7439
 * Status: analysis listing
 */

00600e78 <_ZN14ScriptCommands18ActorUnequipWeaponC1EP6Script>:
  600e78:	e59f2040 	ldr	r2, [pc, #64]	; 600ec0 <_ZN14ScriptCommands18ActorUnequipWeaponC1EP6Script+0x48>
  600e7c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600e80:	e59fc03c 	ldr	ip, [pc, #60]	; 600ec4 <_ZN14ScriptCommands18ActorUnequipWeaponC1EP6Script+0x4c>
  600e84:	e59f403c 	ldr	r4, [pc, #60]	; 600ec8 <_ZN14ScriptCommands18ActorUnequipWeaponC1EP6Script+0x50>
  600e88:	e08f2002 	add	r2, pc, r2
  600e8c:	e5801004 	str	r1, [r0, #4]
  600e90:	e792c00c 	ldr	ip, [r2, ip]
  600e94:	e7924004 	ldr	r4, [r2, r4]
  600e98:	e3a02000 	mov	r2, #0	; 0x0
  600e9c:	e580200c 	str	r2, [r0, #12]
  600ea0:	e28c2040 	add	r2, ip, #64	; 0x40
  600ea4:	e284400c 	add	r4, r4, #12	; 0xc
  600ea8:	e28cc008 	add	ip, ip, #8	; 0x8
  600eac:	e5804010 	str	r4, [r0, #16]
  600eb0:	e5802008 	str	r2, [r0, #8]
  600eb4:	e580c000 	str	ip, [r0]
  600eb8:	e8bd0010 	pop	{r4}
  600ebc:	e12fff1e 	bx	lr
  600ec0:	0088461c 	.word	0x0088461c
  600ec4:	00003cc8 	.word	0x00003cc8
  600ec8:	000041b8 	.word	0x000041b8
