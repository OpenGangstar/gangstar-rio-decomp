/* _ZN14ScriptCommands6VarIncC2EP6Script
 * ScriptCommands::VarInc::VarInc(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30569
 * Address: 0x00615ae8  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30569
 * Status: analysis listing
 */

00615ae8 <_ZN14ScriptCommands6VarIncC2EP6Script>:
  615ae8:	e59fc038 	ldr	ip, [pc, #56]	; 615b28 <_ZN14ScriptCommands6VarIncC2EP6Script+0x40>
  615aec:	e59f2038 	ldr	r2, [pc, #56]	; 615b2c <_ZN14ScriptCommands6VarIncC2EP6Script+0x44>
  615af0:	e08fc00c 	add	ip, pc, ip
  615af4:	e5801004 	str	r1, [r0, #4]
  615af8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  615afc:	e79c2002 	ldr	r2, [ip, r2]
  615b00:	e3a04000 	mov	r4, #0	; 0x0
  615b04:	e5804014 	str	r4, [r0, #20]
  615b08:	e2821040 	add	r1, r2, #64	; 0x40
  615b0c:	e580400c 	str	r4, [r0, #12]
  615b10:	e2822008 	add	r2, r2, #8	; 0x8
  615b14:	e5801008 	str	r1, [r0, #8]
  615b18:	e5804010 	str	r4, [r0, #16]
  615b1c:	e5802000 	str	r2, [r0]
  615b20:	e8bd0010 	pop	{r4}
  615b24:	e12fff1e 	bx	lr
  615b28:	0086f9b4 	.word	0x0086f9b4
  615b2c:	00001490 	.word	0x00001490
