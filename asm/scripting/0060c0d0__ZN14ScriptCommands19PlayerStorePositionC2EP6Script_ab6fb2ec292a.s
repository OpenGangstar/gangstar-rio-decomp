/* _ZN14ScriptCommands19PlayerStorePositionC2EP6Script
 * ScriptCommands::PlayerStorePosition::PlayerStorePosition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9707
 * Address: 0x0060c0d0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 9707
 * Status: analysis listing
 */

0060c0d0 <_ZN14ScriptCommands19PlayerStorePositionC2EP6Script>:
  60c0d0:	e59fc028 	ldr	ip, [pc, #40]	; 60c100 <_ZN14ScriptCommands19PlayerStorePositionC2EP6Script+0x30>
  60c0d4:	e59f2028 	ldr	r2, [pc, #40]	; 60c104 <_ZN14ScriptCommands19PlayerStorePositionC2EP6Script+0x34>
  60c0d8:	e08fc00c 	add	ip, pc, ip
  60c0dc:	e5801004 	str	r1, [r0, #4]
  60c0e0:	e3a01000 	mov	r1, #0	; 0x0
  60c0e4:	e580100c 	str	r1, [r0, #12]
  60c0e8:	e79c2002 	ldr	r2, [ip, r2]
  60c0ec:	e2821040 	add	r1, r2, #64	; 0x40
  60c0f0:	e2822008 	add	r2, r2, #8	; 0x8
  60c0f4:	e5801008 	str	r1, [r0, #8]
  60c0f8:	e5802000 	str	r2, [r0]
  60c0fc:	e12fff1e 	bx	lr
  60c100:	008793cc 	.word	0x008793cc
  60c104:	00004420 	.word	0x00004420
