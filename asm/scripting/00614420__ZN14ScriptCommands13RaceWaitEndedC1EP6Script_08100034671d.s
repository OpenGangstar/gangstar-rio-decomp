/* _ZN14ScriptCommands13RaceWaitEndedC1EP6Script
 * ScriptCommands::RaceWaitEnded::RaceWaitEnded(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25306
 * Address: 0x00614420  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25306
 * Status: analysis listing
 */

00614420 <_ZN14ScriptCommands13RaceWaitEndedC1EP6Script>:
  614420:	e59fc028 	ldr	ip, [pc, #40]	; 614450 <_ZN14ScriptCommands13RaceWaitEndedC1EP6Script+0x30>
  614424:	e59f2028 	ldr	r2, [pc, #40]	; 614454 <_ZN14ScriptCommands13RaceWaitEndedC1EP6Script+0x34>
  614428:	e08fc00c 	add	ip, pc, ip
  61442c:	e5801004 	str	r1, [r0, #4]
  614430:	e3a01000 	mov	r1, #0	; 0x0
  614434:	e580100c 	str	r1, [r0, #12]
  614438:	e79c2002 	ldr	r2, [ip, r2]
  61443c:	e2821040 	add	r1, r2, #64	; 0x40
  614440:	e2822008 	add	r2, r2, #8	; 0x8
  614444:	e5801008 	str	r1, [r0, #8]
  614448:	e5802000 	str	r2, [r0]
  61444c:	e12fff1e 	bx	lr
  614450:	0087107c 	.word	0x0087107c
  614454:	00001ea8 	.word	0x00001ea8
