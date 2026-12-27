/* _ZN14ScriptCommands13TrainSetSpeedC2EP6Script
 * ScriptCommands::TrainSetSpeed::TrainSetSpeed(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28454
 * Address: 0x00614eec  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28454
 * Status: analysis listing
 */

00614eec <_ZN14ScriptCommands13TrainSetSpeedC2EP6Script>:
  614eec:	e59f2044 	ldr	r2, [pc, #68]	; 614f38 <_ZN14ScriptCommands13TrainSetSpeedC2EP6Script+0x4c>
  614ef0:	e92d0030 	push	{r4, r5}
  614ef4:	e59fc040 	ldr	ip, [pc, #64]	; 614f3c <_ZN14ScriptCommands13TrainSetSpeedC2EP6Script+0x50>
  614ef8:	e59f4040 	ldr	r4, [pc, #64]	; 614f40 <_ZN14ScriptCommands13TrainSetSpeedC2EP6Script+0x54>
  614efc:	e08f2002 	add	r2, pc, r2
  614f00:	e3a05000 	mov	r5, #0	; 0x0
  614f04:	e5801004 	str	r1, [r0, #4]
  614f08:	e792c00c 	ldr	ip, [r2, ip]
  614f0c:	e7924004 	ldr	r4, [r2, r4]
  614f10:	e5805010 	str	r5, [r0, #16]
  614f14:	e28c2040 	add	r2, ip, #64	; 0x40
  614f18:	e284400c 	add	r4, r4, #12	; 0xc
  614f1c:	e28cc008 	add	ip, ip, #8	; 0x8
  614f20:	e5804014 	str	r4, [r0, #20]
  614f24:	e5802008 	str	r2, [r0, #8]
  614f28:	e580c000 	str	ip, [r0]
  614f2c:	e580500c 	str	r5, [r0, #12]
  614f30:	e8bd0030 	pop	{r4, r5}
  614f34:	e12fff1e 	bx	lr
  614f38:	008705a8 	.word	0x008705a8
  614f3c:	000041d8 	.word	0x000041d8
  614f40:	000041b8 	.word	0x000041b8
