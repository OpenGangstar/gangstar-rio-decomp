/* _ZN14ScriptCommands15StoryRemAllFailC2EP6Script
 * ScriptCommands::StoryRemAllFail::StoryRemAllFail(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23683
 * Address: 0x0060eeb0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23683
 * Status: analysis listing
 */

0060eeb0 <_ZN14ScriptCommands15StoryRemAllFailC2EP6Script>:
  60eeb0:	e59fc028 	ldr	ip, [pc, #40]	; 60eee0 <_ZN14ScriptCommands15StoryRemAllFailC2EP6Script+0x30>
  60eeb4:	e59f2028 	ldr	r2, [pc, #40]	; 60eee4 <_ZN14ScriptCommands15StoryRemAllFailC2EP6Script+0x34>
  60eeb8:	e08fc00c 	add	ip, pc, ip
  60eebc:	e5801004 	str	r1, [r0, #4]
  60eec0:	e3a01000 	mov	r1, #0	; 0x0
  60eec4:	e580100c 	str	r1, [r0, #12]
  60eec8:	e79c2002 	ldr	r2, [ip, r2]
  60eecc:	e2821040 	add	r1, r2, #64	; 0x40
  60eed0:	e2822008 	add	r2, r2, #8	; 0x8
  60eed4:	e5801008 	str	r1, [r0, #8]
  60eed8:	e5802000 	str	r2, [r0]
  60eedc:	e12fff1e 	bx	lr
  60eee0:	008765ec 	.word	0x008765ec
  60eee4:	0000461c 	.word	0x0000461c
