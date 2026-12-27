/* _ZN14ScriptCommands19PlayerStorePositionC1EP6Script
 * ScriptCommands::PlayerStorePosition::PlayerStorePosition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11463
 * Address: 0x0060c108  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11463
 * Status: analysis listing
 */

0060c108 <_ZN14ScriptCommands19PlayerStorePositionC1EP6Script>:
  60c108:	e59fc028 	ldr	ip, [pc, #40]	; 60c138 <_ZN14ScriptCommands19PlayerStorePositionC1EP6Script+0x30>
  60c10c:	e59f2028 	ldr	r2, [pc, #40]	; 60c13c <_ZN14ScriptCommands19PlayerStorePositionC1EP6Script+0x34>
  60c110:	e08fc00c 	add	ip, pc, ip
  60c114:	e5801004 	str	r1, [r0, #4]
  60c118:	e3a01000 	mov	r1, #0	; 0x0
  60c11c:	e580100c 	str	r1, [r0, #12]
  60c120:	e79c2002 	ldr	r2, [ip, r2]
  60c124:	e2821040 	add	r1, r2, #64	; 0x40
  60c128:	e2822008 	add	r2, r2, #8	; 0x8
  60c12c:	e5801008 	str	r1, [r0, #8]
  60c130:	e5802000 	str	r2, [r0]
  60c134:	e12fff1e 	bx	lr
  60c138:	00879394 	.word	0x00879394
  60c13c:	00004420 	.word	0x00004420
