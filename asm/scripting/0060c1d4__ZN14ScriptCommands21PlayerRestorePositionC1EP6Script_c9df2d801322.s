/* _ZN14ScriptCommands21PlayerRestorePositionC1EP6Script
 * ScriptCommands::PlayerRestorePosition::PlayerRestorePosition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18914
 * Address: 0x0060c1d4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18914
 * Status: analysis listing
 */

0060c1d4 <_ZN14ScriptCommands21PlayerRestorePositionC1EP6Script>:
  60c1d4:	e59fc028 	ldr	ip, [pc, #40]	; 60c204 <_ZN14ScriptCommands21PlayerRestorePositionC1EP6Script+0x30>
  60c1d8:	e59f2028 	ldr	r2, [pc, #40]	; 60c208 <_ZN14ScriptCommands21PlayerRestorePositionC1EP6Script+0x34>
  60c1dc:	e08fc00c 	add	ip, pc, ip
  60c1e0:	e5801004 	str	r1, [r0, #4]
  60c1e4:	e3a01000 	mov	r1, #0	; 0x0
  60c1e8:	e580100c 	str	r1, [r0, #12]
  60c1ec:	e79c2002 	ldr	r2, [ip, r2]
  60c1f0:	e2821040 	add	r1, r2, #64	; 0x40
  60c1f4:	e2822008 	add	r2, r2, #8	; 0x8
  60c1f8:	e5801008 	str	r1, [r0, #8]
  60c1fc:	e5802000 	str	r2, [r0]
  60c200:	e12fff1e 	bx	lr
  60c204:	008792c8 	.word	0x008792c8
  60c208:	00001614 	.word	0x00001614
