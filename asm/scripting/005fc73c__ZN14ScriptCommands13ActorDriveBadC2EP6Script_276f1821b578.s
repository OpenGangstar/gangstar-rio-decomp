/* _ZN14ScriptCommands13ActorDriveBadC2EP6Script
 * ScriptCommands::ActorDriveBad::ActorDriveBad(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33821
 * Address: 0x005fc73c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33821
 * Status: analysis listing
 */

005fc73c <_ZN14ScriptCommands13ActorDriveBadC2EP6Script>:
  5fc73c:	e59fc028 	ldr	ip, [pc, #40]	; 5fc76c <_ZN14ScriptCommands13ActorDriveBadC2EP6Script+0x30>
  5fc740:	e59f2028 	ldr	r2, [pc, #40]	; 5fc770 <_ZN14ScriptCommands13ActorDriveBadC2EP6Script+0x34>
  5fc744:	e08fc00c 	add	ip, pc, ip
  5fc748:	e5801004 	str	r1, [r0, #4]
  5fc74c:	e3a01000 	mov	r1, #0	; 0x0
  5fc750:	e5801014 	str	r1, [r0, #20]
  5fc754:	e79c2002 	ldr	r2, [ip, r2]
  5fc758:	e2821048 	add	r1, r2, #72	; 0x48
  5fc75c:	e2822008 	add	r2, r2, #8	; 0x8
  5fc760:	e5801008 	str	r1, [r0, #8]
  5fc764:	e5802000 	str	r2, [r0]
  5fc768:	e12fff1e 	bx	lr
  5fc76c:	00888d60 	.word	0x00888d60
  5fc770:	00001298 	.word	0x00001298
