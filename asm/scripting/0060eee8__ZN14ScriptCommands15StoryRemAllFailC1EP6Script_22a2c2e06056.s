/* _ZN14ScriptCommands15StoryRemAllFailC1EP6Script
 * ScriptCommands::StoryRemAllFail::StoryRemAllFail(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2369
 * Address: 0x0060eee8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2369
 * Status: analysis listing
 */

0060eee8 <_ZN14ScriptCommands15StoryRemAllFailC1EP6Script>:
  60eee8:	e59fc028 	ldr	ip, [pc, #40]	; 60ef18 <_ZN14ScriptCommands15StoryRemAllFailC1EP6Script+0x30>
  60eeec:	e59f2028 	ldr	r2, [pc, #40]	; 60ef1c <_ZN14ScriptCommands15StoryRemAllFailC1EP6Script+0x34>
  60eef0:	e08fc00c 	add	ip, pc, ip
  60eef4:	e5801004 	str	r1, [r0, #4]
  60eef8:	e3a01000 	mov	r1, #0	; 0x0
  60eefc:	e580100c 	str	r1, [r0, #12]
  60ef00:	e79c2002 	ldr	r2, [ip, r2]
  60ef04:	e2821040 	add	r1, r2, #64	; 0x40
  60ef08:	e2822008 	add	r2, r2, #8	; 0x8
  60ef0c:	e5801008 	str	r1, [r0, #8]
  60ef10:	e5802000 	str	r2, [r0]
  60ef14:	e12fff1e 	bx	lr
  60ef18:	008765b4 	.word	0x008765b4
  60ef1c:	0000461c 	.word	0x0000461c
