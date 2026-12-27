/* _ZN14ScriptCommands11SystemDebugC2EP6Script
 * ScriptCommands::SystemDebug::SystemDebug(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15150
 * Address: 0x006133b8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15150
 * Status: analysis listing
 */

006133b8 <_ZN14ScriptCommands11SystemDebugC2EP6Script>:
  6133b8:	e59f2040 	ldr	r2, [pc, #64]	; 613400 <_ZN14ScriptCommands11SystemDebugC2EP6Script+0x48>
  6133bc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6133c0:	e59fc03c 	ldr	ip, [pc, #60]	; 613404 <_ZN14ScriptCommands11SystemDebugC2EP6Script+0x4c>
  6133c4:	e59f403c 	ldr	r4, [pc, #60]	; 613408 <_ZN14ScriptCommands11SystemDebugC2EP6Script+0x50>
  6133c8:	e08f2002 	add	r2, pc, r2
  6133cc:	e5801004 	str	r1, [r0, #4]
  6133d0:	e792c00c 	ldr	ip, [r2, ip]
  6133d4:	e7924004 	ldr	r4, [r2, r4]
  6133d8:	e3a02000 	mov	r2, #0	; 0x0
  6133dc:	e580200c 	str	r2, [r0, #12]
  6133e0:	e28c2040 	add	r2, ip, #64	; 0x40
  6133e4:	e284400c 	add	r4, r4, #12	; 0xc
  6133e8:	e28cc008 	add	ip, ip, #8	; 0x8
  6133ec:	e5804010 	str	r4, [r0, #16]
  6133f0:	e5802008 	str	r2, [r0, #8]
  6133f4:	e580c000 	str	ip, [r0]
  6133f8:	e8bd0010 	pop	{r4}
  6133fc:	e12fff1e 	bx	lr
  613400:	008720dc 	.word	0x008720dc
  613404:	00003a84 	.word	0x00003a84
  613408:	000041b8 	.word	0x000041b8
