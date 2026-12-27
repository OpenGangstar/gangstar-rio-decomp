/* _ZN14ScriptCommands11ActorCombatC1EP6Script
 * ScriptCommands::ActorCombat::ActorCombat(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33438
 * Address: 0x00600fdc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33438
 * Status: analysis listing
 */

00600fdc <_ZN14ScriptCommands11ActorCombatC1EP6Script>:
  600fdc:	e59f2040 	ldr	r2, [pc, #64]	; 601024 <_ZN14ScriptCommands11ActorCombatC1EP6Script+0x48>
  600fe0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600fe4:	e59fc03c 	ldr	ip, [pc, #60]	; 601028 <_ZN14ScriptCommands11ActorCombatC1EP6Script+0x4c>
  600fe8:	e59f403c 	ldr	r4, [pc, #60]	; 60102c <_ZN14ScriptCommands11ActorCombatC1EP6Script+0x50>
  600fec:	e08f2002 	add	r2, pc, r2
  600ff0:	e5801004 	str	r1, [r0, #4]
  600ff4:	e792c00c 	ldr	ip, [r2, ip]
  600ff8:	e7924004 	ldr	r4, [r2, r4]
  600ffc:	e3a02000 	mov	r2, #0	; 0x0
  601000:	e580200c 	str	r2, [r0, #12]
  601004:	e28c2040 	add	r2, ip, #64	; 0x40
  601008:	e284400c 	add	r4, r4, #12	; 0xc
  60100c:	e28cc008 	add	ip, ip, #8	; 0x8
  601010:	e5804010 	str	r4, [r0, #16]
  601014:	e5802008 	str	r2, [r0, #8]
  601018:	e580c000 	str	ip, [r0]
  60101c:	e8bd0010 	pop	{r4}
  601020:	e12fff1e 	bx	lr
  601024:	008844b8 	.word	0x008844b8
  601028:	0000415c 	.word	0x0000415c
  60102c:	000041b8 	.word	0x000041b8
