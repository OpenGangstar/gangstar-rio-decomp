/* _ZN14ScriptCommands20WaitForPlayerLandingC1EP6Script
 * ScriptCommands::WaitForPlayerLanding::WaitForPlayerLanding(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19247
 * Address: 0x00611620  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19247
 * Status: analysis listing
 */

00611620 <_ZN14ScriptCommands20WaitForPlayerLandingC1EP6Script>:
  611620:	e59fc028 	ldr	ip, [pc, #40]	; 611650 <_ZN14ScriptCommands20WaitForPlayerLandingC1EP6Script+0x30>
  611624:	e59f2028 	ldr	r2, [pc, #40]	; 611654 <_ZN14ScriptCommands20WaitForPlayerLandingC1EP6Script+0x34>
  611628:	e08fc00c 	add	ip, pc, ip
  61162c:	e5801004 	str	r1, [r0, #4]
  611630:	e3a01000 	mov	r1, #0	; 0x0
  611634:	e580100c 	str	r1, [r0, #12]
  611638:	e79c2002 	ldr	r2, [ip, r2]
  61163c:	e2821040 	add	r1, r2, #64	; 0x40
  611640:	e2822008 	add	r2, r2, #8	; 0x8
  611644:	e5801008 	str	r1, [r0, #8]
  611648:	e5802000 	str	r2, [r0]
  61164c:	e12fff1e 	bx	lr
  611650:	00873e7c 	.word	0x00873e7c
  611654:	00003120 	.word	0x00003120
