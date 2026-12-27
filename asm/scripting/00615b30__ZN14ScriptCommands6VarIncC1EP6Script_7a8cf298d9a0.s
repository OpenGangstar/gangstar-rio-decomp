/* _ZN14ScriptCommands6VarIncC1EP6Script
 * ScriptCommands::VarInc::VarInc(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35313
 * Address: 0x00615b30  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35313
 * Status: analysis listing
 */

00615b30 <_ZN14ScriptCommands6VarIncC1EP6Script>:
  615b30:	e59fc038 	ldr	ip, [pc, #56]	; 615b70 <_ZN14ScriptCommands6VarIncC1EP6Script+0x40>
  615b34:	e59f2038 	ldr	r2, [pc, #56]	; 615b74 <_ZN14ScriptCommands6VarIncC1EP6Script+0x44>
  615b38:	e08fc00c 	add	ip, pc, ip
  615b3c:	e5801004 	str	r1, [r0, #4]
  615b40:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  615b44:	e79c2002 	ldr	r2, [ip, r2]
  615b48:	e3a04000 	mov	r4, #0	; 0x0
  615b4c:	e5804014 	str	r4, [r0, #20]
  615b50:	e2821040 	add	r1, r2, #64	; 0x40
  615b54:	e580400c 	str	r4, [r0, #12]
  615b58:	e2822008 	add	r2, r2, #8	; 0x8
  615b5c:	e5801008 	str	r1, [r0, #8]
  615b60:	e5804010 	str	r4, [r0, #16]
  615b64:	e5802000 	str	r2, [r0]
  615b68:	e8bd0010 	pop	{r4}
  615b6c:	e12fff1e 	bx	lr
  615b70:	0086f96c 	.word	0x0086f96c
  615b74:	00001490 	.word	0x00001490
