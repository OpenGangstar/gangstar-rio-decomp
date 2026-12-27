/* _ZN14ScriptCommands14ActorSetWeaponC2EP6Script
 * ScriptCommands::ActorSetWeapon::ActorSetWeapon(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34098
 * Address: 0x005fec88  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34098
 * Status: analysis listing
 */

005fec88 <_ZN14ScriptCommands14ActorSetWeaponC2EP6Script>:
  5fec88:	e59f2048 	ldr	r2, [pc, #72]	; 5fecd8 <_ZN14ScriptCommands14ActorSetWeaponC2EP6Script+0x50>
  5fec8c:	e92d0030 	push	{r4, r5}
  5fec90:	e59fc044 	ldr	ip, [pc, #68]	; 5fecdc <_ZN14ScriptCommands14ActorSetWeaponC2EP6Script+0x54>
  5fec94:	e59f5044 	ldr	r5, [pc, #68]	; 5fece0 <_ZN14ScriptCommands14ActorSetWeaponC2EP6Script+0x58>
  5fec98:	e08f2002 	add	r2, pc, r2
  5fec9c:	e3a04000 	mov	r4, #0	; 0x0
  5feca0:	e5801004 	str	r1, [r0, #4]
  5feca4:	e792c00c 	ldr	ip, [r2, ip]
  5feca8:	e7925005 	ldr	r5, [r2, r5]
  5fecac:	e5804018 	str	r4, [r0, #24]
  5fecb0:	e28c2040 	add	r2, ip, #64	; 0x40
  5fecb4:	e285500c 	add	r5, r5, #12	; 0xc
  5fecb8:	e28cc008 	add	ip, ip, #8	; 0x8
  5fecbc:	e5805014 	str	r5, [r0, #20]
  5fecc0:	e5802008 	str	r2, [r0, #8]
  5fecc4:	e580c000 	str	ip, [r0]
  5fecc8:	e580400c 	str	r4, [r0, #12]
  5feccc:	e5804010 	str	r4, [r0, #16]
  5fecd0:	e8bd0030 	pop	{r4, r5}
  5fecd4:	e12fff1e 	bx	lr
  5fecd8:	0088680c 	.word	0x0088680c
  5fecdc:	00002d4c 	.word	0x00002d4c
  5fece0:	000041b8 	.word	0x000041b8
