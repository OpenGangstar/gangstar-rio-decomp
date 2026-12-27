/* _ZN14ScriptCommands24PlayerRecordFakePositionC2EP6Script
 * ScriptCommands::PlayerRecordFakePosition::PlayerRecordFakePosition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19814
 * Address: 0x0060d380  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19814
 * Status: analysis listing
 */

0060d380 <_ZN14ScriptCommands24PlayerRecordFakePositionC2EP6Script>:
  60d380:	e59fc028 	ldr	ip, [pc, #40]	; 60d3b0 <_ZN14ScriptCommands24PlayerRecordFakePositionC2EP6Script+0x30>
  60d384:	e59f2028 	ldr	r2, [pc, #40]	; 60d3b4 <_ZN14ScriptCommands24PlayerRecordFakePositionC2EP6Script+0x34>
  60d388:	e08fc00c 	add	ip, pc, ip
  60d38c:	e5801004 	str	r1, [r0, #4]
  60d390:	e3a01000 	mov	r1, #0	; 0x0
  60d394:	e580100c 	str	r1, [r0, #12]
  60d398:	e79c2002 	ldr	r2, [ip, r2]
  60d39c:	e2821040 	add	r1, r2, #64	; 0x40
  60d3a0:	e2822008 	add	r2, r2, #8	; 0x8
  60d3a4:	e5801008 	str	r1, [r0, #8]
  60d3a8:	e5802000 	str	r2, [r0]
  60d3ac:	e12fff1e 	bx	lr
  60d3b0:	0087811c 	.word	0x0087811c
  60d3b4:	00003c9c 	.word	0x00003c9c
