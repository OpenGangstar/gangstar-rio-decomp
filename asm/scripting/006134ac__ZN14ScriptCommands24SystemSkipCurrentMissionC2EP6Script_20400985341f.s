/* _ZN14ScriptCommands24SystemSkipCurrentMissionC2EP6Script
 * ScriptCommands::SystemSkipCurrentMission::SystemSkipCurrentMission(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32567
 * Address: 0x006134ac  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32567
 * Status: analysis listing
 */

006134ac <_ZN14ScriptCommands24SystemSkipCurrentMissionC2EP6Script>:
  6134ac:	e59fc028 	ldr	ip, [pc, #40]	; 6134dc <_ZN14ScriptCommands24SystemSkipCurrentMissionC2EP6Script+0x30>
  6134b0:	e59f2028 	ldr	r2, [pc, #40]	; 6134e0 <_ZN14ScriptCommands24SystemSkipCurrentMissionC2EP6Script+0x34>
  6134b4:	e08fc00c 	add	ip, pc, ip
  6134b8:	e5801004 	str	r1, [r0, #4]
  6134bc:	e3a01000 	mov	r1, #0	; 0x0
  6134c0:	e580100c 	str	r1, [r0, #12]
  6134c4:	e79c2002 	ldr	r2, [ip, r2]
  6134c8:	e2821040 	add	r1, r2, #64	; 0x40
  6134cc:	e2822008 	add	r2, r2, #8	; 0x8
  6134d0:	e5801008 	str	r1, [r0, #8]
  6134d4:	e5802000 	str	r2, [r0]
  6134d8:	e12fff1e 	bx	lr
  6134dc:	00871ff0 	.word	0x00871ff0
  6134e0:	0000333c 	.word	0x0000333c
