/* _ZN14ScriptCommands7VarWaitC1EP6Script
 * ScriptCommands::VarWait::VarWait(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32727
 * Address: 0x00615d58  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32727
 * Status: analysis listing
 */

00615d58 <_ZN14ScriptCommands7VarWaitC1EP6Script>:
  615d58:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  615d5c:	e59f4038 	ldr	r4, [pc, #56]	; 615d9c <_ZN14ScriptCommands7VarWaitC1EP6Script+0x44>
  615d60:	e59fc038 	ldr	ip, [pc, #56]	; 615da0 <_ZN14ScriptCommands7VarWaitC1EP6Script+0x48>
  615d64:	e3a02000 	mov	r2, #0	; 0x0
  615d68:	e08f4004 	add	r4, pc, r4
  615d6c:	e5801004 	str	r1, [r0, #4]
  615d70:	e5802018 	str	r2, [r0, #24]
  615d74:	e794c00c 	ldr	ip, [r4, ip]
  615d78:	e580200c 	str	r2, [r0, #12]
  615d7c:	e28c1040 	add	r1, ip, #64	; 0x40
  615d80:	e5c02010 	strb	r2, [r0, #16]
  615d84:	e28cc008 	add	ip, ip, #8	; 0x8
  615d88:	e5801008 	str	r1, [r0, #8]
  615d8c:	e580c000 	str	ip, [r0]
  615d90:	e5802014 	str	r2, [r0, #20]
  615d94:	e8bd0010 	pop	{r4}
  615d98:	e12fff1e 	bx	lr
  615d9c:	0086f73c 	.word	0x0086f73c
  615da0:	00004484 	.word	0x00004484
