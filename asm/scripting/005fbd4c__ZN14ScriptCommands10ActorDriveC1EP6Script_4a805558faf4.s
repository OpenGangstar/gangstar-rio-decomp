/* _ZN14ScriptCommands10ActorDriveC1EP6Script
 * ScriptCommands::ActorDrive::ActorDrive(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35352
 * Address: 0x005fbd4c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35352
 * Status: analysis listing
 */

005fbd4c <_ZN14ScriptCommands10ActorDriveC1EP6Script>:
  5fbd4c:	e59f2040 	ldr	r2, [pc, #64]	; 5fbd94 <_ZN14ScriptCommands10ActorDriveC1EP6Script+0x48>
  5fbd50:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fbd54:	e59fc03c 	ldr	ip, [pc, #60]	; 5fbd98 <_ZN14ScriptCommands10ActorDriveC1EP6Script+0x4c>
  5fbd58:	e59f403c 	ldr	r4, [pc, #60]	; 5fbd9c <_ZN14ScriptCommands10ActorDriveC1EP6Script+0x50>
  5fbd5c:	e08f2002 	add	r2, pc, r2
  5fbd60:	e5801004 	str	r1, [r0, #4]
  5fbd64:	e792c00c 	ldr	ip, [r2, ip]
  5fbd68:	e7924004 	ldr	r4, [r2, r4]
  5fbd6c:	e3a02000 	mov	r2, #0	; 0x0
  5fbd70:	e580200c 	str	r2, [r0, #12]
  5fbd74:	e28c2040 	add	r2, ip, #64	; 0x40
  5fbd78:	e284400c 	add	r4, r4, #12	; 0xc
  5fbd7c:	e28cc008 	add	ip, ip, #8	; 0x8
  5fbd80:	e5804010 	str	r4, [r0, #16]
  5fbd84:	e5802008 	str	r2, [r0, #8]
  5fbd88:	e580c000 	str	ip, [r0]
  5fbd8c:	e8bd0010 	pop	{r4}
  5fbd90:	e12fff1e 	bx	lr
  5fbd94:	00889748 	.word	0x00889748
  5fbd98:	000034ec 	.word	0x000034ec
  5fbd9c:	000041b8 	.word	0x000041b8
