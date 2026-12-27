/* _ZN14ScriptCommands8CineStopC1EP6Script
 * ScriptCommands::CineStop::CineStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16773
 * Address: 0x00604bd4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16773
 * Status: analysis listing
 */

00604bd4 <_ZN14ScriptCommands8CineStopC1EP6Script>:
  604bd4:	e59fc028 	ldr	ip, [pc, #40]	; 604c04 <_ZN14ScriptCommands8CineStopC1EP6Script+0x30>
  604bd8:	e59f2028 	ldr	r2, [pc, #40]	; 604c08 <_ZN14ScriptCommands8CineStopC1EP6Script+0x34>
  604bdc:	e08fc00c 	add	ip, pc, ip
  604be0:	e5801004 	str	r1, [r0, #4]
  604be4:	e3a01000 	mov	r1, #0	; 0x0
  604be8:	e580100c 	str	r1, [r0, #12]
  604bec:	e79c2002 	ldr	r2, [ip, r2]
  604bf0:	e2821040 	add	r1, r2, #64	; 0x40
  604bf4:	e2822008 	add	r2, r2, #8	; 0x8
  604bf8:	e5801008 	str	r1, [r0, #8]
  604bfc:	e5802000 	str	r2, [r0]
  604c00:	e12fff1e 	bx	lr
  604c04:	008808c8 	.word	0x008808c8
  604c08:	00003ea8 	.word	0x00003ea8
