/* _ZN14ScriptCommands13RaceWaitEndedC2EP6Script
 * ScriptCommands::RaceWaitEnded::RaceWaitEnded(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14315
 * Address: 0x006143e8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14315
 * Status: analysis listing
 */

006143e8 <_ZN14ScriptCommands13RaceWaitEndedC2EP6Script>:
  6143e8:	e59fc028 	ldr	ip, [pc, #40]	; 614418 <_ZN14ScriptCommands13RaceWaitEndedC2EP6Script+0x30>
  6143ec:	e59f2028 	ldr	r2, [pc, #40]	; 61441c <_ZN14ScriptCommands13RaceWaitEndedC2EP6Script+0x34>
  6143f0:	e08fc00c 	add	ip, pc, ip
  6143f4:	e5801004 	str	r1, [r0, #4]
  6143f8:	e3a01000 	mov	r1, #0	; 0x0
  6143fc:	e580100c 	str	r1, [r0, #12]
  614400:	e79c2002 	ldr	r2, [ip, r2]
  614404:	e2821040 	add	r1, r2, #64	; 0x40
  614408:	e2822008 	add	r2, r2, #8	; 0x8
  61440c:	e5801008 	str	r1, [r0, #8]
  614410:	e5802000 	str	r2, [r0]
  614414:	e12fff1e 	bx	lr
  614418:	008710b4 	.word	0x008710b4
  61441c:	00001ea8 	.word	0x00001ea8
