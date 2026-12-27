/* _ZN14ScriptCommands17ActorStopShootingC1EP6Script
 * ScriptCommands::ActorStopShooting::ActorStopShooting(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28665
 * Address: 0x00600754  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28665
 * Status: analysis listing
 */

00600754 <_ZN14ScriptCommands17ActorStopShootingC1EP6Script>:
  600754:	e59f2040 	ldr	r2, [pc, #64]	; 60079c <_ZN14ScriptCommands17ActorStopShootingC1EP6Script+0x48>
  600758:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60075c:	e59fc03c 	ldr	ip, [pc, #60]	; 6007a0 <_ZN14ScriptCommands17ActorStopShootingC1EP6Script+0x4c>
  600760:	e59f403c 	ldr	r4, [pc, #60]	; 6007a4 <_ZN14ScriptCommands17ActorStopShootingC1EP6Script+0x50>
  600764:	e08f2002 	add	r2, pc, r2
  600768:	e5801004 	str	r1, [r0, #4]
  60076c:	e792c00c 	ldr	ip, [r2, ip]
  600770:	e7924004 	ldr	r4, [r2, r4]
  600774:	e3a02000 	mov	r2, #0	; 0x0
  600778:	e580200c 	str	r2, [r0, #12]
  60077c:	e28c2040 	add	r2, ip, #64	; 0x40
  600780:	e284400c 	add	r4, r4, #12	; 0xc
  600784:	e28cc008 	add	ip, ip, #8	; 0x8
  600788:	e5804010 	str	r4, [r0, #16]
  60078c:	e5802008 	str	r2, [r0, #8]
  600790:	e580c000 	str	ip, [r0]
  600794:	e8bd0010 	pop	{r4}
  600798:	e12fff1e 	bx	lr
  60079c:	00884d40 	.word	0x00884d40
  6007a0:	000031b8 	.word	0x000031b8
  6007a4:	000041b8 	.word	0x000041b8
