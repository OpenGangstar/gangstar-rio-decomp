/* _ZN14ScriptCommands7VarWaitC2EP6Script
 * ScriptCommands::VarWait::VarWait(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27231
 * Address: 0x00615d0c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27231
 * Status: analysis listing
 */

00615d0c <_ZN14ScriptCommands7VarWaitC2EP6Script>:
  615d0c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  615d10:	e59f4038 	ldr	r4, [pc, #56]	; 615d50 <_ZN14ScriptCommands7VarWaitC2EP6Script+0x44>
  615d14:	e59fc038 	ldr	ip, [pc, #56]	; 615d54 <_ZN14ScriptCommands7VarWaitC2EP6Script+0x48>
  615d18:	e3a02000 	mov	r2, #0	; 0x0
  615d1c:	e08f4004 	add	r4, pc, r4
  615d20:	e5801004 	str	r1, [r0, #4]
  615d24:	e5802018 	str	r2, [r0, #24]
  615d28:	e794c00c 	ldr	ip, [r4, ip]
  615d2c:	e580200c 	str	r2, [r0, #12]
  615d30:	e28c1040 	add	r1, ip, #64	; 0x40
  615d34:	e5c02010 	strb	r2, [r0, #16]
  615d38:	e28cc008 	add	ip, ip, #8	; 0x8
  615d3c:	e5801008 	str	r1, [r0, #8]
  615d40:	e580c000 	str	ip, [r0]
  615d44:	e5802014 	str	r2, [r0, #20]
  615d48:	e8bd0010 	pop	{r4}
  615d4c:	e12fff1e 	bx	lr
  615d50:	0086f788 	.word	0x0086f788
  615d54:	00004484 	.word	0x00004484
