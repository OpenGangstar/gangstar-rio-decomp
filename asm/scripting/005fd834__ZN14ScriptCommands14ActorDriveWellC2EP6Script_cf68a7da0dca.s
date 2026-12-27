/* _ZN14ScriptCommands14ActorDriveWellC2EP6Script
 * ScriptCommands::ActorDriveWell::ActorDriveWell(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5208
 * Address: 0x005fd834  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5208
 * Status: analysis listing
 */

005fd834 <_ZN14ScriptCommands14ActorDriveWellC2EP6Script>:
  5fd834:	e59fc028 	ldr	ip, [pc, #40]	; 5fd864 <_ZN14ScriptCommands14ActorDriveWellC2EP6Script+0x30>
  5fd838:	e59f2028 	ldr	r2, [pc, #40]	; 5fd868 <_ZN14ScriptCommands14ActorDriveWellC2EP6Script+0x34>
  5fd83c:	e08fc00c 	add	ip, pc, ip
  5fd840:	e5801004 	str	r1, [r0, #4]
  5fd844:	e3a01000 	mov	r1, #0	; 0x0
  5fd848:	e5801014 	str	r1, [r0, #20]
  5fd84c:	e79c2002 	ldr	r2, [ip, r2]
  5fd850:	e2821048 	add	r1, r2, #72	; 0x48
  5fd854:	e2822008 	add	r2, r2, #8	; 0x8
  5fd858:	e5801008 	str	r1, [r0, #8]
  5fd85c:	e5802000 	str	r2, [r0]
  5fd860:	e12fff1e 	bx	lr
  5fd864:	00887c68 	.word	0x00887c68
  5fd868:	00003dd8 	.word	0x00003dd8
