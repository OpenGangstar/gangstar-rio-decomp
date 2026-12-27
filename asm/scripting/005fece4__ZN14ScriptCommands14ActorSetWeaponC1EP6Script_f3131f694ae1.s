/* _ZN14ScriptCommands14ActorSetWeaponC1EP6Script
 * ScriptCommands::ActorSetWeapon::ActorSetWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18710
 * Address: 0x005fece4  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18710
 * Status: analysis listing
 */

005fece4 <_ZN14ScriptCommands14ActorSetWeaponC1EP6Script>:
  5fece4:	e59f2048 	ldr	r2, [pc, #72]	; 5fed34 <_ZN14ScriptCommands14ActorSetWeaponC1EP6Script+0x50>
  5fece8:	e92d0030 	push	{r4, r5}
  5fecec:	e59fc044 	ldr	ip, [pc, #68]	; 5fed38 <_ZN14ScriptCommands14ActorSetWeaponC1EP6Script+0x54>
  5fecf0:	e59f5044 	ldr	r5, [pc, #68]	; 5fed3c <_ZN14ScriptCommands14ActorSetWeaponC1EP6Script+0x58>
  5fecf4:	e08f2002 	add	r2, pc, r2
  5fecf8:	e3a04000 	mov	r4, #0	; 0x0
  5fecfc:	e5801004 	str	r1, [r0, #4]
  5fed00:	e792c00c 	ldr	ip, [r2, ip]
  5fed04:	e7925005 	ldr	r5, [r2, r5]
  5fed08:	e5804018 	str	r4, [r0, #24]
  5fed0c:	e28c2040 	add	r2, ip, #64	; 0x40
  5fed10:	e285500c 	add	r5, r5, #12	; 0xc
  5fed14:	e28cc008 	add	ip, ip, #8	; 0x8
  5fed18:	e5805014 	str	r5, [r0, #20]
  5fed1c:	e5802008 	str	r2, [r0, #8]
  5fed20:	e580c000 	str	ip, [r0]
  5fed24:	e580400c 	str	r4, [r0, #12]
  5fed28:	e5804010 	str	r4, [r0, #16]
  5fed2c:	e8bd0030 	pop	{r4, r5}
  5fed30:	e12fff1e 	bx	lr
  5fed34:	008867b0 	.word	0x008867b0
  5fed38:	00002d4c 	.word	0x00002d4c
  5fed3c:	000041b8 	.word	0x000041b8
