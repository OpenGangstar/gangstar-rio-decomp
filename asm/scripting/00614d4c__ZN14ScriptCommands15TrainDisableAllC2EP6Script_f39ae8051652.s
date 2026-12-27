/* _ZN14ScriptCommands15TrainDisableAllC2EP6Script
 * ScriptCommands::TrainDisableAll::TrainDisableAll(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28657
 * Address: 0x00614d4c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28657
 * Status: analysis listing
 */

00614d4c <_ZN14ScriptCommands15TrainDisableAllC2EP6Script>:
  614d4c:	e59fc028 	ldr	ip, [pc, #40]	; 614d7c <_ZN14ScriptCommands15TrainDisableAllC2EP6Script+0x30>
  614d50:	e59f2028 	ldr	r2, [pc, #40]	; 614d80 <_ZN14ScriptCommands15TrainDisableAllC2EP6Script+0x34>
  614d54:	e08fc00c 	add	ip, pc, ip
  614d58:	e5801004 	str	r1, [r0, #4]
  614d5c:	e3a01000 	mov	r1, #0	; 0x0
  614d60:	e580100c 	str	r1, [r0, #12]
  614d64:	e79c2002 	ldr	r2, [ip, r2]
  614d68:	e2821040 	add	r1, r2, #64	; 0x40
  614d6c:	e2822008 	add	r2, r2, #8	; 0x8
  614d70:	e5801008 	str	r1, [r0, #8]
  614d74:	e5802000 	str	r2, [r0]
  614d78:	e12fff1e 	bx	lr
  614d7c:	00870750 	.word	0x00870750
  614d80:	00004abc 	.word	0x00004abc
