/* _ZN14ScriptCommands12ScriptAssignC2EP6Script
 * ScriptCommands::ScriptAssign::ScriptAssign(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11254
 * Address: 0x0060d9b4  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11254
 * Status: analysis listing
 */

0060d9b4 <_ZN14ScriptCommands12ScriptAssignC2EP6Script>:
  60d9b4:	e59f2044 	ldr	r2, [pc, #68]	; 60da00 <_ZN14ScriptCommands12ScriptAssignC2EP6Script+0x4c>
  60d9b8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60d9bc:	e59fc040 	ldr	ip, [pc, #64]	; 60da04 <_ZN14ScriptCommands12ScriptAssignC2EP6Script+0x50>
  60d9c0:	e59f4040 	ldr	r4, [pc, #64]	; 60da08 <_ZN14ScriptCommands12ScriptAssignC2EP6Script+0x54>
  60d9c4:	e08f2002 	add	r2, pc, r2
  60d9c8:	e5801004 	str	r1, [r0, #4]
  60d9cc:	e792c00c 	ldr	ip, [r2, ip]
  60d9d0:	e7924004 	ldr	r4, [r2, r4]
  60d9d4:	e3a02000 	mov	r2, #0	; 0x0
  60d9d8:	e580200c 	str	r2, [r0, #12]
  60d9dc:	e28c2040 	add	r2, ip, #64	; 0x40
  60d9e0:	e284400c 	add	r4, r4, #12	; 0xc
  60d9e4:	e28cc008 	add	ip, ip, #8	; 0x8
  60d9e8:	e5804014 	str	r4, [r0, #20]
  60d9ec:	e5802008 	str	r2, [r0, #8]
  60d9f0:	e580c000 	str	ip, [r0]
  60d9f4:	e5804010 	str	r4, [r0, #16]
  60d9f8:	e8bd0010 	pop	{r4}
  60d9fc:	e12fff1e 	bx	lr
  60da00:	00877ae0 	.word	0x00877ae0
  60da04:	00003abc 	.word	0x00003abc
  60da08:	000041b8 	.word	0x000041b8
