/* _ZN14ScriptCommands17ActorStopShootingC2EP6Script
 * ScriptCommands::ActorStopShooting::ActorStopShooting(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2044
 * Address: 0x00600700  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2044
 * Status: analysis listing
 */

00600700 <_ZN14ScriptCommands17ActorStopShootingC2EP6Script>:
  600700:	e59f2040 	ldr	r2, [pc, #64]	; 600748 <_ZN14ScriptCommands17ActorStopShootingC2EP6Script+0x48>
  600704:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  600708:	e59fc03c 	ldr	ip, [pc, #60]	; 60074c <_ZN14ScriptCommands17ActorStopShootingC2EP6Script+0x4c>
  60070c:	e59f403c 	ldr	r4, [pc, #60]	; 600750 <_ZN14ScriptCommands17ActorStopShootingC2EP6Script+0x50>
  600710:	e08f2002 	add	r2, pc, r2
  600714:	e5801004 	str	r1, [r0, #4]
  600718:	e792c00c 	ldr	ip, [r2, ip]
  60071c:	e7924004 	ldr	r4, [r2, r4]
  600720:	e3a02000 	mov	r2, #0	; 0x0
  600724:	e580200c 	str	r2, [r0, #12]
  600728:	e28c2040 	add	r2, ip, #64	; 0x40
  60072c:	e284400c 	add	r4, r4, #12	; 0xc
  600730:	e28cc008 	add	ip, ip, #8	; 0x8
  600734:	e5804010 	str	r4, [r0, #16]
  600738:	e5802008 	str	r2, [r0, #8]
  60073c:	e580c000 	str	ip, [r0]
  600740:	e8bd0010 	pop	{r4}
  600744:	e12fff1e 	bx	lr
  600748:	00884d94 	.word	0x00884d94
  60074c:	000031b8 	.word	0x000031b8
  600750:	000041b8 	.word	0x000041b8
