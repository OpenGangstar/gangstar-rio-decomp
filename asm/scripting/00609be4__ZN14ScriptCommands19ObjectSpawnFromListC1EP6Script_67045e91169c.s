/* _ZN14ScriptCommands19ObjectSpawnFromListC1EP6Script
 * ScriptCommands::ObjectSpawnFromList::ObjectSpawnFromList(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12693
 * Address: 0x00609be4  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12693
 * Status: analysis listing
 */

00609be4 <_ZN14ScriptCommands19ObjectSpawnFromListC1EP6Script>:
  609be4:	e59f2048 	ldr	r2, [pc, #72]	; 609c34 <_ZN14ScriptCommands19ObjectSpawnFromListC1EP6Script+0x50>
  609be8:	e92d0030 	push	{r4, r5}
  609bec:	e59fc044 	ldr	ip, [pc, #68]	; 609c38 <_ZN14ScriptCommands19ObjectSpawnFromListC1EP6Script+0x54>
  609bf0:	e59f4044 	ldr	r4, [pc, #68]	; 609c3c <_ZN14ScriptCommands19ObjectSpawnFromListC1EP6Script+0x58>
  609bf4:	e08f2002 	add	r2, pc, r2
  609bf8:	e3a05000 	mov	r5, #0	; 0x0
  609bfc:	e5805020 	str	r5, [r0, #32]
  609c00:	e792c00c 	ldr	ip, [r2, ip]
  609c04:	e7924004 	ldr	r4, [r2, r4]
  609c08:	e5801004 	str	r1, [r0, #4]
  609c0c:	e28c2048 	add	r2, ip, #72	; 0x48
  609c10:	e284400c 	add	r4, r4, #12	; 0xc
  609c14:	e28cc008 	add	ip, ip, #8	; 0x8
  609c18:	e580401c 	str	r4, [r0, #28]
  609c1c:	e5802008 	str	r2, [r0, #8]
  609c20:	e580c000 	str	ip, [r0]
  609c24:	e5804010 	str	r4, [r0, #16]
  609c28:	e5805018 	str	r5, [r0, #24]
  609c2c:	e8bd0030 	pop	{r4, r5}
  609c30:	e12fff1e 	bx	lr
  609c34:	0087b8b0 	.word	0x0087b8b0
  609c38:	00002fc4 	.word	0x00002fc4
  609c3c:	000041b8 	.word	0x000041b8
