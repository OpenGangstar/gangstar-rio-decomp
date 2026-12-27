/* _ZN14ScriptCommands14TrainEnableAllC1EP6Script
 * ScriptCommands::TrainEnableAll::TrainEnableAll(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24679
 * Address: 0x00614e5c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24679
 * Status: analysis listing
 */

00614e5c <_ZN14ScriptCommands14TrainEnableAllC1EP6Script>:
  614e5c:	e59fc028 	ldr	ip, [pc, #40]	; 614e8c <_ZN14ScriptCommands14TrainEnableAllC1EP6Script+0x30>
  614e60:	e59f2028 	ldr	r2, [pc, #40]	; 614e90 <_ZN14ScriptCommands14TrainEnableAllC1EP6Script+0x34>
  614e64:	e08fc00c 	add	ip, pc, ip
  614e68:	e5801004 	str	r1, [r0, #4]
  614e6c:	e3a01000 	mov	r1, #0	; 0x0
  614e70:	e580100c 	str	r1, [r0, #12]
  614e74:	e79c2002 	ldr	r2, [ip, r2]
  614e78:	e2821040 	add	r1, r2, #64	; 0x40
  614e7c:	e2822008 	add	r2, r2, #8	; 0x8
  614e80:	e5801008 	str	r1, [r0, #8]
  614e84:	e5802000 	str	r2, [r0]
  614e88:	e12fff1e 	bx	lr
  614e8c:	00870640 	.word	0x00870640
  614e90:	000040a8 	.word	0x000040a8
