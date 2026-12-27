/* _ZN14ScriptCommands10ObjectStopC2EP6Script
 * ScriptCommands::ObjectStop::ObjectStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5221
 * Address: 0x00609e5c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5221
 * Status: analysis listing
 */

00609e5c <_ZN14ScriptCommands10ObjectStopC2EP6Script>:
  609e5c:	e59f2040 	ldr	r2, [pc, #64]	; 609ea4 <_ZN14ScriptCommands10ObjectStopC2EP6Script+0x48>
  609e60:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  609e64:	e59fc03c 	ldr	ip, [pc, #60]	; 609ea8 <_ZN14ScriptCommands10ObjectStopC2EP6Script+0x4c>
  609e68:	e59f403c 	ldr	r4, [pc, #60]	; 609eac <_ZN14ScriptCommands10ObjectStopC2EP6Script+0x50>
  609e6c:	e08f2002 	add	r2, pc, r2
  609e70:	e5801004 	str	r1, [r0, #4]
  609e74:	e792c00c 	ldr	ip, [r2, ip]
  609e78:	e7924004 	ldr	r4, [r2, r4]
  609e7c:	e3a02000 	mov	r2, #0	; 0x0
  609e80:	e580200c 	str	r2, [r0, #12]
  609e84:	e28c2040 	add	r2, ip, #64	; 0x40
  609e88:	e284400c 	add	r4, r4, #12	; 0xc
  609e8c:	e28cc008 	add	ip, ip, #8	; 0x8
  609e90:	e5804010 	str	r4, [r0, #16]
  609e94:	e5802008 	str	r2, [r0, #8]
  609e98:	e580c000 	str	ip, [r0]
  609e9c:	e8bd0010 	pop	{r4}
  609ea0:	e12fff1e 	bx	lr
  609ea4:	0087b638 	.word	0x0087b638
  609ea8:	00001408 	.word	0x00001408
  609eac:	000041b8 	.word	0x000041b8
