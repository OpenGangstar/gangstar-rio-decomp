/* _ZN14ScriptCommands8GameSaveC1EP6Script
 * ScriptCommands::GameSave::GameSave(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1011
 * Address: 0x00606610  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1011
 * Status: analysis listing
 */

00606610 <_ZN14ScriptCommands8GameSaveC1EP6Script>:
  606610:	e59fc028 	ldr	ip, [pc, #40]	; 606640 <_ZN14ScriptCommands8GameSaveC1EP6Script+0x30>
  606614:	e59f2028 	ldr	r2, [pc, #40]	; 606644 <_ZN14ScriptCommands8GameSaveC1EP6Script+0x34>
  606618:	e08fc00c 	add	ip, pc, ip
  60661c:	e5801004 	str	r1, [r0, #4]
  606620:	e3a01000 	mov	r1, #0	; 0x0
  606624:	e580100c 	str	r1, [r0, #12]
  606628:	e79c2002 	ldr	r2, [ip, r2]
  60662c:	e2821040 	add	r1, r2, #64	; 0x40
  606630:	e2822008 	add	r2, r2, #8	; 0x8
  606634:	e5801008 	str	r1, [r0, #8]
  606638:	e5802000 	str	r2, [r0]
  60663c:	e12fff1e 	bx	lr
  606640:	0087ee8c 	.word	0x0087ee8c
  606644:	00000b6c 	.word	0x00000b6c
