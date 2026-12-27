/* _ZN14ScriptCommands13ActorDriveBadC1EP6Script
 * ScriptCommands::ActorDriveBad::ActorDriveBad(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5181
 * Address: 0x005fc774  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5181
 * Status: analysis listing
 */

005fc774 <_ZN14ScriptCommands13ActorDriveBadC1EP6Script>:
  5fc774:	e59fc028 	ldr	ip, [pc, #40]	; 5fc7a4 <_ZN14ScriptCommands13ActorDriveBadC1EP6Script+0x30>
  5fc778:	e59f2028 	ldr	r2, [pc, #40]	; 5fc7a8 <_ZN14ScriptCommands13ActorDriveBadC1EP6Script+0x34>
  5fc77c:	e08fc00c 	add	ip, pc, ip
  5fc780:	e5801004 	str	r1, [r0, #4]
  5fc784:	e3a01000 	mov	r1, #0	; 0x0
  5fc788:	e5801014 	str	r1, [r0, #20]
  5fc78c:	e79c2002 	ldr	r2, [ip, r2]
  5fc790:	e2821048 	add	r1, r2, #72	; 0x48
  5fc794:	e2822008 	add	r2, r2, #8	; 0x8
  5fc798:	e5801008 	str	r1, [r0, #8]
  5fc79c:	e5802000 	str	r2, [r0]
  5fc7a0:	e12fff1e 	bx	lr
  5fc7a4:	00888d28 	.word	0x00888d28
  5fc7a8:	00001298 	.word	0x00001298
