/* _ZN14ScriptCommands8GameSaveC2EP6Script
 * ScriptCommands::GameSave::GameSave(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11458
 * Address: 0x006065d8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11458
 * Status: analysis listing
 */

006065d8 <_ZN14ScriptCommands8GameSaveC2EP6Script>:
  6065d8:	e59fc028 	ldr	ip, [pc, #40]	; 606608 <_ZN14ScriptCommands8GameSaveC2EP6Script+0x30>
  6065dc:	e59f2028 	ldr	r2, [pc, #40]	; 60660c <_ZN14ScriptCommands8GameSaveC2EP6Script+0x34>
  6065e0:	e08fc00c 	add	ip, pc, ip
  6065e4:	e5801004 	str	r1, [r0, #4]
  6065e8:	e3a01000 	mov	r1, #0	; 0x0
  6065ec:	e580100c 	str	r1, [r0, #12]
  6065f0:	e79c2002 	ldr	r2, [ip, r2]
  6065f4:	e2821040 	add	r1, r2, #64	; 0x40
  6065f8:	e2822008 	add	r2, r2, #8	; 0x8
  6065fc:	e5801008 	str	r1, [r0, #8]
  606600:	e5802000 	str	r2, [r0]
  606604:	e12fff1e 	bx	lr
  606608:	0087eec4 	.word	0x0087eec4
  60660c:	00000b6c 	.word	0x00000b6c
