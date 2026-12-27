/* _ZN14ScriptCommands19ObjectSpawnFromListC2EP6Script
 * ScriptCommands::ObjectSpawnFromList::ObjectSpawnFromList(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33048
 * Address: 0x00609b88  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33048
 * Status: analysis listing
 */

00609b88 <_ZN14ScriptCommands19ObjectSpawnFromListC2EP6Script>:
  609b88:	e59f2048 	ldr	r2, [pc, #72]	; 609bd8 <_ZN14ScriptCommands19ObjectSpawnFromListC2EP6Script+0x50>
  609b8c:	e92d0030 	push	{r4, r5}
  609b90:	e59fc044 	ldr	ip, [pc, #68]	; 609bdc <_ZN14ScriptCommands19ObjectSpawnFromListC2EP6Script+0x54>
  609b94:	e59f4044 	ldr	r4, [pc, #68]	; 609be0 <_ZN14ScriptCommands19ObjectSpawnFromListC2EP6Script+0x58>
  609b98:	e08f2002 	add	r2, pc, r2
  609b9c:	e3a05000 	mov	r5, #0	; 0x0
  609ba0:	e5805020 	str	r5, [r0, #32]
  609ba4:	e792c00c 	ldr	ip, [r2, ip]
  609ba8:	e7924004 	ldr	r4, [r2, r4]
  609bac:	e5801004 	str	r1, [r0, #4]
  609bb0:	e28c2048 	add	r2, ip, #72	; 0x48
  609bb4:	e284400c 	add	r4, r4, #12	; 0xc
  609bb8:	e28cc008 	add	ip, ip, #8	; 0x8
  609bbc:	e580401c 	str	r4, [r0, #28]
  609bc0:	e5802008 	str	r2, [r0, #8]
  609bc4:	e580c000 	str	ip, [r0]
  609bc8:	e5804010 	str	r4, [r0, #16]
  609bcc:	e5805018 	str	r5, [r0, #24]
  609bd0:	e8bd0030 	pop	{r4, r5}
  609bd4:	e12fff1e 	bx	lr
  609bd8:	0087b90c 	.word	0x0087b90c
  609bdc:	00002fc4 	.word	0x00002fc4
  609be0:	000041b8 	.word	0x000041b8
