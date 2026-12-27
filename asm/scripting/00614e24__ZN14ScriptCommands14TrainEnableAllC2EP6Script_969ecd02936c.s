/* _ZN14ScriptCommands14TrainEnableAllC2EP6Script
 * ScriptCommands::TrainEnableAll::TrainEnableAll(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8012
 * Address: 0x00614e24  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8012
 * Status: analysis listing
 */

00614e24 <_ZN14ScriptCommands14TrainEnableAllC2EP6Script>:
  614e24:	e59fc028 	ldr	ip, [pc, #40]	; 614e54 <_ZN14ScriptCommands14TrainEnableAllC2EP6Script+0x30>
  614e28:	e59f2028 	ldr	r2, [pc, #40]	; 614e58 <_ZN14ScriptCommands14TrainEnableAllC2EP6Script+0x34>
  614e2c:	e08fc00c 	add	ip, pc, ip
  614e30:	e5801004 	str	r1, [r0, #4]
  614e34:	e3a01000 	mov	r1, #0	; 0x0
  614e38:	e580100c 	str	r1, [r0, #12]
  614e3c:	e79c2002 	ldr	r2, [ip, r2]
  614e40:	e2821040 	add	r1, r2, #64	; 0x40
  614e44:	e2822008 	add	r2, r2, #8	; 0x8
  614e48:	e5801008 	str	r1, [r0, #8]
  614e4c:	e5802000 	str	r2, [r0]
  614e50:	e12fff1e 	bx	lr
  614e54:	00870678 	.word	0x00870678
  614e58:	000040a8 	.word	0x000040a8
