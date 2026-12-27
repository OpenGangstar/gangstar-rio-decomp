/* _ZN14ScriptCommands14ActorDriveWellC1EP6Script
 * ScriptCommands::ActorDriveWell::ActorDriveWell(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 609
 * Address: 0x005fd86c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 609
 * Status: analysis listing
 */

005fd86c <_ZN14ScriptCommands14ActorDriveWellC1EP6Script>:
  5fd86c:	e59fc028 	ldr	ip, [pc, #40]	; 5fd89c <_ZN14ScriptCommands14ActorDriveWellC1EP6Script+0x30>
  5fd870:	e59f2028 	ldr	r2, [pc, #40]	; 5fd8a0 <_ZN14ScriptCommands14ActorDriveWellC1EP6Script+0x34>
  5fd874:	e08fc00c 	add	ip, pc, ip
  5fd878:	e5801004 	str	r1, [r0, #4]
  5fd87c:	e3a01000 	mov	r1, #0	; 0x0
  5fd880:	e5801014 	str	r1, [r0, #20]
  5fd884:	e79c2002 	ldr	r2, [ip, r2]
  5fd888:	e2821048 	add	r1, r2, #72	; 0x48
  5fd88c:	e2822008 	add	r2, r2, #8	; 0x8
  5fd890:	e5801008 	str	r1, [r0, #8]
  5fd894:	e5802000 	str	r2, [r0]
  5fd898:	e12fff1e 	bx	lr
  5fd89c:	00887c30 	.word	0x00887c30
  5fd8a0:	00003dd8 	.word	0x00003dd8
