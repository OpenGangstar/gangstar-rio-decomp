/* _ZN14ScriptCommands15StoryWaitEscapeC1EP6Script
 * ScriptCommands::StoryWaitEscape::StoryWaitEscape(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34236
 * Address: 0x0060f108  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34236
 * Status: analysis listing
 */

0060f108 <_ZN14ScriptCommands15StoryWaitEscapeC1EP6Script>:
  60f108:	e59fc028 	ldr	ip, [pc, #40]	; 60f138 <_ZN14ScriptCommands15StoryWaitEscapeC1EP6Script+0x30>
  60f10c:	e59f2028 	ldr	r2, [pc, #40]	; 60f13c <_ZN14ScriptCommands15StoryWaitEscapeC1EP6Script+0x34>
  60f110:	e08fc00c 	add	ip, pc, ip
  60f114:	e5801004 	str	r1, [r0, #4]
  60f118:	e3a01000 	mov	r1, #0	; 0x0
  60f11c:	e580100c 	str	r1, [r0, #12]
  60f120:	e79c2002 	ldr	r2, [ip, r2]
  60f124:	e2821040 	add	r1, r2, #64	; 0x40
  60f128:	e2822008 	add	r2, r2, #8	; 0x8
  60f12c:	e5801008 	str	r1, [r0, #8]
  60f130:	e5802000 	str	r2, [r0]
  60f134:	e12fff1e 	bx	lr
  60f138:	00876394 	.word	0x00876394
  60f13c:	00004a2c 	.word	0x00004a2c
