/* _ZN14ScriptCommands6VarSetC1EP6Script
 * ScriptCommands::VarSet::VarSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18018
 * Address: 0x00615c3c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18018
 * Status: analysis listing
 */

00615c3c <_ZN14ScriptCommands6VarSetC1EP6Script>:
  615c3c:	e59fc038 	ldr	ip, [pc, #56]	; 615c7c <_ZN14ScriptCommands6VarSetC1EP6Script+0x40>
  615c40:	e59f2038 	ldr	r2, [pc, #56]	; 615c80 <_ZN14ScriptCommands6VarSetC1EP6Script+0x44>
  615c44:	e08fc00c 	add	ip, pc, ip
  615c48:	e5801004 	str	r1, [r0, #4]
  615c4c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  615c50:	e79c2002 	ldr	r2, [ip, r2]
  615c54:	e3a04000 	mov	r4, #0	; 0x0
  615c58:	e5804014 	str	r4, [r0, #20]
  615c5c:	e2821040 	add	r1, r2, #64	; 0x40
  615c60:	e580400c 	str	r4, [r0, #12]
  615c64:	e2822008 	add	r2, r2, #8	; 0x8
  615c68:	e5801008 	str	r1, [r0, #8]
  615c6c:	e5804010 	str	r4, [r0, #16]
  615c70:	e5802000 	str	r2, [r0]
  615c74:	e8bd0010 	pop	{r4}
  615c78:	e12fff1e 	bx	lr
  615c7c:	0086f860 	.word	0x0086f860
  615c80:	00001664 	.word	0x00001664
