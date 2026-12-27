/* _ZN14ScriptCommands24PlayerRecordFakePositionC1EP6Script
 * ScriptCommands::PlayerRecordFakePosition::PlayerRecordFakePosition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12016
 * Address: 0x0060d3b8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12016
 * Status: analysis listing
 */

0060d3b8 <_ZN14ScriptCommands24PlayerRecordFakePositionC1EP6Script>:
  60d3b8:	e59fc028 	ldr	ip, [pc, #40]	; 60d3e8 <_ZN14ScriptCommands24PlayerRecordFakePositionC1EP6Script+0x30>
  60d3bc:	e59f2028 	ldr	r2, [pc, #40]	; 60d3ec <_ZN14ScriptCommands24PlayerRecordFakePositionC1EP6Script+0x34>
  60d3c0:	e08fc00c 	add	ip, pc, ip
  60d3c4:	e5801004 	str	r1, [r0, #4]
  60d3c8:	e3a01000 	mov	r1, #0	; 0x0
  60d3cc:	e580100c 	str	r1, [r0, #12]
  60d3d0:	e79c2002 	ldr	r2, [ip, r2]
  60d3d4:	e2821040 	add	r1, r2, #64	; 0x40
  60d3d8:	e2822008 	add	r2, r2, #8	; 0x8
  60d3dc:	e5801008 	str	r1, [r0, #8]
  60d3e0:	e5802000 	str	r2, [r0]
  60d3e4:	e12fff1e 	bx	lr
  60d3e8:	008780e4 	.word	0x008780e4
  60d3ec:	00003c9c 	.word	0x00003c9c
