/* _ZN14ScriptCommands13TrainSetSpeedC1EP6Script
 * ScriptCommands::TrainSetSpeed::TrainSetSpeed(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6045
 * Address: 0x00614f44  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6045
 * Status: analysis listing
 */

00614f44 <_ZN14ScriptCommands13TrainSetSpeedC1EP6Script>:
  614f44:	e59f2044 	ldr	r2, [pc, #68]	; 614f90 <_ZN14ScriptCommands13TrainSetSpeedC1EP6Script+0x4c>
  614f48:	e92d0030 	push	{r4, r5}
  614f4c:	e59fc040 	ldr	ip, [pc, #64]	; 614f94 <_ZN14ScriptCommands13TrainSetSpeedC1EP6Script+0x50>
  614f50:	e59f4040 	ldr	r4, [pc, #64]	; 614f98 <_ZN14ScriptCommands13TrainSetSpeedC1EP6Script+0x54>
  614f54:	e08f2002 	add	r2, pc, r2
  614f58:	e3a05000 	mov	r5, #0	; 0x0
  614f5c:	e5801004 	str	r1, [r0, #4]
  614f60:	e792c00c 	ldr	ip, [r2, ip]
  614f64:	e7924004 	ldr	r4, [r2, r4]
  614f68:	e5805010 	str	r5, [r0, #16]
  614f6c:	e28c2040 	add	r2, ip, #64	; 0x40
  614f70:	e284400c 	add	r4, r4, #12	; 0xc
  614f74:	e28cc008 	add	ip, ip, #8	; 0x8
  614f78:	e5804014 	str	r4, [r0, #20]
  614f7c:	e5802008 	str	r2, [r0, #8]
  614f80:	e580c000 	str	ip, [r0]
  614f84:	e580500c 	str	r5, [r0, #12]
  614f88:	e8bd0030 	pop	{r4, r5}
  614f8c:	e12fff1e 	bx	lr
  614f90:	00870550 	.word	0x00870550
  614f94:	000041d8 	.word	0x000041d8
  614f98:	000041b8 	.word	0x000041b8
