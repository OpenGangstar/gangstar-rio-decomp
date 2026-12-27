/* _ZN14ScriptCommands20WaitForPlayerLandingC2EP6Script
 * ScriptCommands::WaitForPlayerLanding::WaitForPlayerLanding(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3817
 * Address: 0x006115e8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3817
 * Status: analysis listing
 */

006115e8 <_ZN14ScriptCommands20WaitForPlayerLandingC2EP6Script>:
  6115e8:	e59fc028 	ldr	ip, [pc, #40]	; 611618 <_ZN14ScriptCommands20WaitForPlayerLandingC2EP6Script+0x30>
  6115ec:	e59f2028 	ldr	r2, [pc, #40]	; 61161c <_ZN14ScriptCommands20WaitForPlayerLandingC2EP6Script+0x34>
  6115f0:	e08fc00c 	add	ip, pc, ip
  6115f4:	e5801004 	str	r1, [r0, #4]
  6115f8:	e3a01000 	mov	r1, #0	; 0x0
  6115fc:	e580100c 	str	r1, [r0, #12]
  611600:	e79c2002 	ldr	r2, [ip, r2]
  611604:	e2821040 	add	r1, r2, #64	; 0x40
  611608:	e2822008 	add	r2, r2, #8	; 0x8
  61160c:	e5801008 	str	r1, [r0, #8]
  611610:	e5802000 	str	r2, [r0]
  611614:	e12fff1e 	bx	lr
  611618:	00873eb4 	.word	0x00873eb4
  61161c:	00003120 	.word	0x00003120
