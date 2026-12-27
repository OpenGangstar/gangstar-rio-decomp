/* _ZN14ScriptCommands15TrainDisableAllC1EP6Script
 * ScriptCommands::TrainDisableAll::TrainDisableAll(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29409
 * Address: 0x00614d84  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29409
 * Status: analysis listing
 */

00614d84 <_ZN14ScriptCommands15TrainDisableAllC1EP6Script>:
  614d84:	e59fc028 	ldr	ip, [pc, #40]	; 614db4 <_ZN14ScriptCommands15TrainDisableAllC1EP6Script+0x30>
  614d88:	e59f2028 	ldr	r2, [pc, #40]	; 614db8 <_ZN14ScriptCommands15TrainDisableAllC1EP6Script+0x34>
  614d8c:	e08fc00c 	add	ip, pc, ip
  614d90:	e5801004 	str	r1, [r0, #4]
  614d94:	e3a01000 	mov	r1, #0	; 0x0
  614d98:	e580100c 	str	r1, [r0, #12]
  614d9c:	e79c2002 	ldr	r2, [ip, r2]
  614da0:	e2821040 	add	r1, r2, #64	; 0x40
  614da4:	e2822008 	add	r2, r2, #8	; 0x8
  614da8:	e5801008 	str	r1, [r0, #8]
  614dac:	e5802000 	str	r2, [r0]
  614db0:	e12fff1e 	bx	lr
  614db4:	00870718 	.word	0x00870718
  614db8:	00004abc 	.word	0x00004abc
