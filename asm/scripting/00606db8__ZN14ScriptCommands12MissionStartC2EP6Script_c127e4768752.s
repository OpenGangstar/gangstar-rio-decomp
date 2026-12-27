/* _ZN14ScriptCommands12MissionStartC2EP6Script
 * ScriptCommands::MissionStart::MissionStart(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 651
 * Address: 0x00606db8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 651
 * Status: analysis listing
 */

00606db8 <_ZN14ScriptCommands12MissionStartC2EP6Script>:
  606db8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  606dbc:	e59f4038 	ldr	r4, [pc, #56]	; 606dfc <_ZN14ScriptCommands12MissionStartC2EP6Script+0x44>
  606dc0:	e59fc038 	ldr	ip, [pc, #56]	; 606e00 <_ZN14ScriptCommands12MissionStartC2EP6Script+0x48>
  606dc4:	e3a02000 	mov	r2, #0	; 0x0
  606dc8:	e08f4004 	add	r4, pc, r4
  606dcc:	e5801004 	str	r1, [r0, #4]
  606dd0:	e5c02015 	strb	r2, [r0, #21]
  606dd4:	e794c00c 	ldr	ip, [r4, ip]
  606dd8:	e580200c 	str	r2, [r0, #12]
  606ddc:	e28c1040 	add	r1, ip, #64	; 0x40
  606de0:	e5802010 	str	r2, [r0, #16]
  606de4:	e28cc008 	add	ip, ip, #8	; 0x8
  606de8:	e5801008 	str	r1, [r0, #8]
  606dec:	e580c000 	str	ip, [r0]
  606df0:	e5c02014 	strb	r2, [r0, #20]
  606df4:	e8bd0010 	pop	{r4}
  606df8:	e12fff1e 	bx	lr
  606dfc:	0087e6dc 	.word	0x0087e6dc
  606e00:	000006c4 	.word	0x000006c4
