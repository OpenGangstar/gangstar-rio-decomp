/* _ZN14ScriptCommands10ObjectStopC1EP6Script
 * ScriptCommands::ObjectStop::ObjectStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10813
 * Address: 0x00609eb0  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10813
 * Status: analysis listing
 */

00609eb0 <_ZN14ScriptCommands10ObjectStopC1EP6Script>:
  609eb0:	e59f2040 	ldr	r2, [pc, #64]	; 609ef8 <_ZN14ScriptCommands10ObjectStopC1EP6Script+0x48>
  609eb4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  609eb8:	e59fc03c 	ldr	ip, [pc, #60]	; 609efc <_ZN14ScriptCommands10ObjectStopC1EP6Script+0x4c>
  609ebc:	e59f403c 	ldr	r4, [pc, #60]	; 609f00 <_ZN14ScriptCommands10ObjectStopC1EP6Script+0x50>
  609ec0:	e08f2002 	add	r2, pc, r2
  609ec4:	e5801004 	str	r1, [r0, #4]
  609ec8:	e792c00c 	ldr	ip, [r2, ip]
  609ecc:	e7924004 	ldr	r4, [r2, r4]
  609ed0:	e3a02000 	mov	r2, #0	; 0x0
  609ed4:	e580200c 	str	r2, [r0, #12]
  609ed8:	e28c2040 	add	r2, ip, #64	; 0x40
  609edc:	e284400c 	add	r4, r4, #12	; 0xc
  609ee0:	e28cc008 	add	ip, ip, #8	; 0x8
  609ee4:	e5804010 	str	r4, [r0, #16]
  609ee8:	e5802008 	str	r2, [r0, #8]
  609eec:	e580c000 	str	ip, [r0]
  609ef0:	e8bd0010 	pop	{r4}
  609ef4:	e12fff1e 	bx	lr
  609ef8:	0087b5e4 	.word	0x0087b5e4
  609efc:	00001408 	.word	0x00001408
  609f00:	000041b8 	.word	0x000041b8
