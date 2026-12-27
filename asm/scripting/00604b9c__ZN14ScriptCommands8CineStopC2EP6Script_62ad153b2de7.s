/* _ZN14ScriptCommands8CineStopC2EP6Script
 * ScriptCommands::CineStop::CineStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11380
 * Address: 0x00604b9c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11380
 * Status: analysis listing
 */

00604b9c <_ZN14ScriptCommands8CineStopC2EP6Script>:
  604b9c:	e59fc028 	ldr	ip, [pc, #40]	; 604bcc <_ZN14ScriptCommands8CineStopC2EP6Script+0x30>
  604ba0:	e59f2028 	ldr	r2, [pc, #40]	; 604bd0 <_ZN14ScriptCommands8CineStopC2EP6Script+0x34>
  604ba4:	e08fc00c 	add	ip, pc, ip
  604ba8:	e5801004 	str	r1, [r0, #4]
  604bac:	e3a01000 	mov	r1, #0	; 0x0
  604bb0:	e580100c 	str	r1, [r0, #12]
  604bb4:	e79c2002 	ldr	r2, [ip, r2]
  604bb8:	e2821040 	add	r1, r2, #64	; 0x40
  604bbc:	e2822008 	add	r2, r2, #8	; 0x8
  604bc0:	e5801008 	str	r1, [r0, #8]
  604bc4:	e5802000 	str	r2, [r0]
  604bc8:	e12fff1e 	bx	lr
  604bcc:	00880900 	.word	0x00880900
  604bd0:	00003ea8 	.word	0x00003ea8
