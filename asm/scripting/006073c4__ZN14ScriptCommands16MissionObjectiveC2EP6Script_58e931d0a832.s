/* _ZN14ScriptCommands16MissionObjectiveC2EP6Script
 * ScriptCommands::MissionObjective::MissionObjective(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2047
 * Address: 0x006073c4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2047
 * Status: analysis listing
 */

006073c4 <_ZN14ScriptCommands16MissionObjectiveC2EP6Script>:
  6073c4:	e59fc034 	ldr	ip, [pc, #52]	; 607400 <_ZN14ScriptCommands16MissionObjectiveC2EP6Script+0x3c>
  6073c8:	e59f2034 	ldr	r2, [pc, #52]	; 607404 <_ZN14ScriptCommands16MissionObjectiveC2EP6Script+0x40>
  6073cc:	e08fc00c 	add	ip, pc, ip
  6073d0:	e5801004 	str	r1, [r0, #4]
  6073d4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6073d8:	e79c2002 	ldr	r2, [ip, r2]
  6073dc:	e3a04000 	mov	r4, #0	; 0x0
  6073e0:	e5804010 	str	r4, [r0, #16]
  6073e4:	e2821040 	add	r1, r2, #64	; 0x40
  6073e8:	e580400c 	str	r4, [r0, #12]
  6073ec:	e2822008 	add	r2, r2, #8	; 0x8
  6073f0:	e5801008 	str	r1, [r0, #8]
  6073f4:	e5802000 	str	r2, [r0]
  6073f8:	e8bd0010 	pop	{r4}
  6073fc:	e12fff1e 	bx	lr
  607400:	0087e0d8 	.word	0x0087e0d8
  607404:	00001570 	.word	0x00001570
