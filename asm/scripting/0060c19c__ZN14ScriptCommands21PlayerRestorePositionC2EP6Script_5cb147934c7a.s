/* _ZN14ScriptCommands21PlayerRestorePositionC2EP6Script
 * ScriptCommands::PlayerRestorePosition::PlayerRestorePosition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3524
 * Address: 0x0060c19c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3524
 * Status: analysis listing
 */

0060c19c <_ZN14ScriptCommands21PlayerRestorePositionC2EP6Script>:
  60c19c:	e59fc028 	ldr	ip, [pc, #40]	; 60c1cc <_ZN14ScriptCommands21PlayerRestorePositionC2EP6Script+0x30>
  60c1a0:	e59f2028 	ldr	r2, [pc, #40]	; 60c1d0 <_ZN14ScriptCommands21PlayerRestorePositionC2EP6Script+0x34>
  60c1a4:	e08fc00c 	add	ip, pc, ip
  60c1a8:	e5801004 	str	r1, [r0, #4]
  60c1ac:	e3a01000 	mov	r1, #0	; 0x0
  60c1b0:	e580100c 	str	r1, [r0, #12]
  60c1b4:	e79c2002 	ldr	r2, [ip, r2]
  60c1b8:	e2821040 	add	r1, r2, #64	; 0x40
  60c1bc:	e2822008 	add	r2, r2, #8	; 0x8
  60c1c0:	e5801008 	str	r1, [r0, #8]
  60c1c4:	e5802000 	str	r2, [r0]
  60c1c8:	e12fff1e 	bx	lr
  60c1cc:	00879300 	.word	0x00879300
  60c1d0:	00001614 	.word	0x00001614
