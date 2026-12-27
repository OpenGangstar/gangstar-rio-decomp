/* _ZN14ScriptCommands15StoryWaitEscapeC2EP6Script
 * ScriptCommands::StoryWaitEscape::StoryWaitEscape(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13923
 * Address: 0x0060f0d0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13923
 * Status: analysis listing
 */

0060f0d0 <_ZN14ScriptCommands15StoryWaitEscapeC2EP6Script>:
  60f0d0:	e59fc028 	ldr	ip, [pc, #40]	; 60f100 <_ZN14ScriptCommands15StoryWaitEscapeC2EP6Script+0x30>
  60f0d4:	e59f2028 	ldr	r2, [pc, #40]	; 60f104 <_ZN14ScriptCommands15StoryWaitEscapeC2EP6Script+0x34>
  60f0d8:	e08fc00c 	add	ip, pc, ip
  60f0dc:	e5801004 	str	r1, [r0, #4]
  60f0e0:	e3a01000 	mov	r1, #0	; 0x0
  60f0e4:	e580100c 	str	r1, [r0, #12]
  60f0e8:	e79c2002 	ldr	r2, [ip, r2]
  60f0ec:	e2821040 	add	r1, r2, #64	; 0x40
  60f0f0:	e2822008 	add	r2, r2, #8	; 0x8
  60f0f4:	e5801008 	str	r1, [r0, #8]
  60f0f8:	e5802000 	str	r2, [r0]
  60f0fc:	e12fff1e 	bx	lr
  60f100:	008763cc 	.word	0x008763cc
  60f104:	00004a2c 	.word	0x00004a2c
