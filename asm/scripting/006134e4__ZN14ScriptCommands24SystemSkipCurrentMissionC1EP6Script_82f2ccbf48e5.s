/* _ZN14ScriptCommands24SystemSkipCurrentMissionC1EP6Script
 * ScriptCommands::SystemSkipCurrentMission::SystemSkipCurrentMission(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31581
 * Address: 0x006134e4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31581
 * Status: analysis listing
 */

006134e4 <_ZN14ScriptCommands24SystemSkipCurrentMissionC1EP6Script>:
  6134e4:	e59fc028 	ldr	ip, [pc, #40]	; 613514 <_ZN14ScriptCommands24SystemSkipCurrentMissionC1EP6Script+0x30>
  6134e8:	e59f2028 	ldr	r2, [pc, #40]	; 613518 <_ZN14ScriptCommands24SystemSkipCurrentMissionC1EP6Script+0x34>
  6134ec:	e08fc00c 	add	ip, pc, ip
  6134f0:	e5801004 	str	r1, [r0, #4]
  6134f4:	e3a01000 	mov	r1, #0	; 0x0
  6134f8:	e580100c 	str	r1, [r0, #12]
  6134fc:	e79c2002 	ldr	r2, [ip, r2]
  613500:	e2821040 	add	r1, r2, #64	; 0x40
  613504:	e2822008 	add	r2, r2, #8	; 0x8
  613508:	e5801008 	str	r1, [r0, #8]
  61350c:	e5802000 	str	r2, [r0]
  613510:	e12fff1e 	bx	lr
  613514:	00871fb8 	.word	0x00871fb8
  613518:	0000333c 	.word	0x0000333c
