/* _ZN14ScriptCommands12ObjectEnableC1EP6Script
 * ScriptCommands::ObjectEnable::ObjectEnable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26303
 * Address: 0x00607ccc  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26303
 * Status: analysis listing
 */

00607ccc <_ZN14ScriptCommands12ObjectEnableC1EP6Script>:
  607ccc:	e59f2050 	ldr	r2, [pc, #80]	; 607d24 <_ZN14ScriptCommands12ObjectEnableC1EP6Script+0x58>
  607cd0:	e92d0030 	push	{r4, r5}
  607cd4:	e59fc04c 	ldr	ip, [pc, #76]	; 607d28 <_ZN14ScriptCommands12ObjectEnableC1EP6Script+0x5c>
  607cd8:	e59f504c 	ldr	r5, [pc, #76]	; 607d2c <_ZN14ScriptCommands12ObjectEnableC1EP6Script+0x60>
  607cdc:	e08f2002 	add	r2, pc, r2
  607ce0:	e3a04000 	mov	r4, #0	; 0x0
  607ce4:	e5801004 	str	r1, [r0, #4]
  607ce8:	e792c00c 	ldr	ip, [r2, ip]
  607cec:	e7925005 	ldr	r5, [r2, r5]
  607cf0:	e5c0401d 	strb	r4, [r0, #29]
  607cf4:	e28c2040 	add	r2, ip, #64	; 0x40
  607cf8:	e285500c 	add	r5, r5, #12	; 0xc
  607cfc:	e28cc008 	add	ip, ip, #8	; 0x8
  607d00:	e5805018 	str	r5, [r0, #24]
  607d04:	e5802008 	str	r2, [r0, #8]
  607d08:	e580c000 	str	ip, [r0]
  607d0c:	e580400c 	str	r4, [r0, #12]
  607d10:	e5c0401c 	strb	r4, [r0, #28]
  607d14:	e5805010 	str	r5, [r0, #16]
  607d18:	e5805014 	str	r5, [r0, #20]
  607d1c:	e8bd0030 	pop	{r4, r5}
  607d20:	e12fff1e 	bx	lr
  607d24:	0087d7c8 	.word	0x0087d7c8
  607d28:	00002ac8 	.word	0x00002ac8
  607d2c:	000041b8 	.word	0x000041b8
