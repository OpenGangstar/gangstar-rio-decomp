/* _ZN14ScriptCommands6VarSetC2EP6Script
 * ScriptCommands::VarSet::VarSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25189
 * Address: 0x00615bf4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25189
 * Status: analysis listing
 */

00615bf4 <_ZN14ScriptCommands6VarSetC2EP6Script>:
  615bf4:	e59fc038 	ldr	ip, [pc, #56]	; 615c34 <_ZN14ScriptCommands6VarSetC2EP6Script+0x40>
  615bf8:	e59f2038 	ldr	r2, [pc, #56]	; 615c38 <_ZN14ScriptCommands6VarSetC2EP6Script+0x44>
  615bfc:	e08fc00c 	add	ip, pc, ip
  615c00:	e5801004 	str	r1, [r0, #4]
  615c04:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  615c08:	e79c2002 	ldr	r2, [ip, r2]
  615c0c:	e3a04000 	mov	r4, #0	; 0x0
  615c10:	e5804014 	str	r4, [r0, #20]
  615c14:	e2821040 	add	r1, r2, #64	; 0x40
  615c18:	e580400c 	str	r4, [r0, #12]
  615c1c:	e2822008 	add	r2, r2, #8	; 0x8
  615c20:	e5801008 	str	r1, [r0, #8]
  615c24:	e5804010 	str	r4, [r0, #16]
  615c28:	e5802000 	str	r2, [r0]
  615c2c:	e8bd0010 	pop	{r4}
  615c30:	e12fff1e 	bx	lr
  615c34:	0086f8a8 	.word	0x0086f8a8
  615c38:	00001664 	.word	0x00001664
