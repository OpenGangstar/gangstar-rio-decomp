/* _ZN14ScriptCommands12ScriptAssignC1EP6Script
 * ScriptCommands::ScriptAssign::ScriptAssign(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31868
 * Address: 0x0060da0c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31868
 * Status: analysis listing
 */

0060da0c <_ZN14ScriptCommands12ScriptAssignC1EP6Script>:
  60da0c:	e59f2044 	ldr	r2, [pc, #68]	; 60da58 <_ZN14ScriptCommands12ScriptAssignC1EP6Script+0x4c>
  60da10:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60da14:	e59fc040 	ldr	ip, [pc, #64]	; 60da5c <_ZN14ScriptCommands12ScriptAssignC1EP6Script+0x50>
  60da18:	e59f4040 	ldr	r4, [pc, #64]	; 60da60 <_ZN14ScriptCommands12ScriptAssignC1EP6Script+0x54>
  60da1c:	e08f2002 	add	r2, pc, r2
  60da20:	e5801004 	str	r1, [r0, #4]
  60da24:	e792c00c 	ldr	ip, [r2, ip]
  60da28:	e7924004 	ldr	r4, [r2, r4]
  60da2c:	e3a02000 	mov	r2, #0	; 0x0
  60da30:	e580200c 	str	r2, [r0, #12]
  60da34:	e28c2040 	add	r2, ip, #64	; 0x40
  60da38:	e284400c 	add	r4, r4, #12	; 0xc
  60da3c:	e28cc008 	add	ip, ip, #8	; 0x8
  60da40:	e5804014 	str	r4, [r0, #20]
  60da44:	e5802008 	str	r2, [r0, #8]
  60da48:	e580c000 	str	ip, [r0]
  60da4c:	e5804010 	str	r4, [r0, #16]
  60da50:	e8bd0010 	pop	{r4}
  60da54:	e12fff1e 	bx	lr
  60da58:	00877a88 	.word	0x00877a88
  60da5c:	00003abc 	.word	0x00003abc
  60da60:	000041b8 	.word	0x000041b8
